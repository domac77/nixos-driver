{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  level-zero,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "xe-serve";
  version = "0.11.0";

  src = fetchFromGitHub {
    owner = "SergiioB";
    repo = "xe-serve";
    rev = "v${finalAttrs.version}";
    hash = "sha256-4+tgpoh0cwNLmdPD0x9//9EPisGZbZkVysuwxMUG60w=";
  };

  nativeBuildInputs = [ cmake ];
  buildInputs = [ level-zero ];

  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

  installPhase = ''
    runHook preInstall
    install -Dm755 xe-serve -t $out/bin
    runHook postInstall
  '';

  passthru.tests.version = stdenv.mkDerivation {
    name = "${finalAttrs.pname}-version-test";
    nativeBuildInputs = [ finalAttrs.finalPackage ];
    dontUnpack = true;
    installPhase = ''
      runHook preInstall
      xe-serve --version &> $out || true
      runHook postInstall
    '';
  };

  meta = with lib; {
    description = "Standalone C++20 Level-Zero inference engine for Intel Arc (Xe2/Battlemage) GPUs";
    longDescription = ''
      xe-serve is a standalone C++20 inference engine written directly on Intel
      Level-Zero and custom Xe2 (Battlemage) kernels for Intel Arc B570, B580,
      and Arc Pro B50, B60, B65, and B70 GPUs. Provides an OpenAI-compatible
      HTTP/SSE server (/v1/chat/completions, /v1/messages, /v1/responses) with
      speculative decoding, MoE offload, KV-cache quantization, tensor
      parallelism, and vision support. No Python, PyTorch, or Docker required.
    '';
    homepage = "https://github.com/SergiioB/xe-serve";
    changelog = "https://github.com/SergiioB/xe-serve/blob/v${finalAttrs.version}/CHANGELOG.md";
    license = licenses.asl20;
    mainProgram = "xe-serve";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.fromSource ];
  };
})
