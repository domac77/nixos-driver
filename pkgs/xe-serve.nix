# {
#   lib,
#   stdenv,
#   fetchFromGitHub,
#   cmake,
#   level-zero,
# }:
#
# stdenv.mkDerivation (finalAttrs: {
#   pname = "xe-serve";
#   version = "0.19.0";
#
#   src = fetchFromGitHub {
#     owner = "SergiioB";
#     repo = "xe-serve";
#     rev = "v${finalAttrs.version}";
#     hash = "sha256-eOW2QAGIpJJ2CPWDgNgaYilbeM01u3HTR4d7MDLInXY=";
#   };
#
#   nativeBuildInputs = [ cmake ];
#   buildInputs = [ level-zero ];
#
#   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
#
#   installPhase = ''
#     runHook preInstall
#     install -Dm755 xe-serve -t $out/bin
#     runHook postInstall
#   '';
#
#   passthru.tests.version = stdenv.mkDerivation {
#     name = "${finalAttrs.pname}-version-test";
#     nativeBuildInputs = [ finalAttrs.finalPackage ];
#     dontUnpack = true;
#     installPhase = ''
#       runHook preInstall
#       xe-serve --version &> $out || true
#       runHook postInstall
#     '';
#   };
#
#   meta = with lib; {
#     description = "Standalone C++20 Level-Zero inference engine for Intel Arc (Xe2/Battlemage) GPUs";
#     longDescription = ''
#       xe-serve is a standalone C++20 inference engine written directly on Intel
#       Level-Zero and custom Xe2 (Battlemage) kernels for Intel Arc B570, B580,
#       and Arc Pro B50, B60, B65, and B70 GPUs. Provides an OpenAI-compatible
#       HTTP/SSE server (/v1/chat/completions, /v1/messages, /v1/responses) with
#       speculative decoding, MoE offload, KV-cache quantization, tensor
#       parallelism, and vision support. No Python, PyTorch, or Docker required.
#     '';
#     homepage = "https://github.com/SergiioB/xe-serve";
#     changelog = "https://github.com/SergiioB/xe-serve/blob/v${finalAttrs.version}/CHANGELOG.md";
#     license = licenses.asl20;
#     mainProgram = "xe-serve";
#     platforms = [ "x86_64-linux" ];
#     sourceProvenance = [ lib.sourceTypes.fromSource ];
#   };
# })
#
#
{
  lib,
  stdenv,
  fetchFromGitHub,
  fetchurl,
  cmake,
  pkg-config,
  level-zero,
  python3,
  zstd,
}:

let
  version = "0.19.0";

  kernels = fetchurl {
    name = "xe-serve-kernels-v${version}.tar.gz";
    url = "https://github.com/SergiioB/xe-serve/releases/download/v${version}/xe-serve-kernels-v${version}.tar.gz";
    hash = "sha256-ss7Zjcc2WCrseg4HUo1kvqhCotpWs+7Ah+ck+4/2rzk=";
  };
in
stdenv.mkDerivation {
  pname = "xe-serve";
  inherit version;

  src = fetchFromGitHub {
    owner = "SergiioB";
    repo = "xe-serve";
    rev = "v${version}";
    hash = "sha256-Pf4Q/wU8Fuu2RiVbCmTtqiNC00WrYTfxcE6qmVj1X00=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    python3
  ];

  buildInputs = [
    level-zero
    zstd
  ];

  postPatch = ''
    mkdir -p kernels
    tar -xzf ${kernels} -C kernels
  '';

  configurePhase = ''
    runHook preConfigure
    cmake -S . -B build \
      -DCMAKE_BUILD_TYPE=Release
    runHook postConfigure
  '';

  buildPhase = ''
    runHook preBuild
    cmake --build build --parallel $NIX_BUILD_CORES
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    mkdir -p $out/share/xe-serve

    install -Dm755 build/xe-serve $out/bin/xe-serve

    cp -r kernels $out/share/xe-serve/kernels

    runHook postInstall
  '';

  meta = with lib; {
    description = "Native Intel Xe2 LLM inference server";
    homepage = "https://github.com/SergiioB/xe-serve";
    license = licenses.asl20;
    platforms = [ "x86_64-linux" ];
    mainProgram = "xe-serve";
  };
}
