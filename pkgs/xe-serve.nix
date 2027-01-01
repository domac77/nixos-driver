{
  lib,
  stdenv,
  fetchurl,
  makeWrapper,
  patchelf,
  level-zero,
}:

# Packages the prebuilt linux-x86_64 release tarball (bin/xe-serve plus the
# SHA-256-verified AOT kernel pack) instead of compiling from source.
stdenv.mkDerivation (finalAttrs: {
  pname = "xe-serve";
  version = "0.20.1";

  src = fetchurl {
    url = "https://github.com/SergiioB/xe-serve/releases/download/v${finalAttrs.version}/xe-serve-v${finalAttrs.version}-linux-x86_64.tar.gz";
    hash = "sha256-IGm/NQ6c3o2w2SlE0YshBifw2EUTid7P5STrLdvIij4=";
  };

  sourceRoot = "xe-serve-v${finalAttrs.version}-linux-x86_64";

  nativeBuildInputs = [
    makeWrapper
    patchelf
  ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 bin/xe-serve $out/bin/.xe-serve-unwrapped

    # The server resolves its kernel pack relative to the executable
    # ($out/bin/../kernels) and looks for the SHA256SUMS manifest next to it.
    cp -r kernels $out/kernels
    cp SHA256SUMS $out/SHA256SUMS

    install -Dm644 LICENSE $out/share/licenses/${finalAttrs.pname}/LICENSE
    install -Dm644 NOTICE $out/share/licenses/${finalAttrs.pname}/NOTICE

    # The tarball targets the FHS layout, so retarget the ELF interpreter at
    # the Nix glibc loader and expose libze_loader / libstdc++ at runtime.
    # autoPatchelfHook is deliberately avoided here: the kernel pack ships
    # ELF files too, and the hook would rewrite every ELF under $out.
    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/.xe-serve-unwrapped

    makeWrapper $out/bin/.xe-serve-unwrapped $out/bin/xe-serve \
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          level-zero
          stdenv.cc.cc.lib
        ]
      }

    runHook postInstall
  '';

  meta = {
    description = "Standalone C++20 LLM inference server with prebuilt AOT kernels for Intel Arc Battlemage GPUs";
    homepage = "https://github.com/SergiioB/xe-serve";
    downloadPage = "https://github.com/SergiioB/xe-serve/releases";
    changelog = "https://github.com/SergiioB/xe-serve/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.asl20;
    platforms = [ "x86_64-linux" ];
    mainProgram = "xe-serve";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
