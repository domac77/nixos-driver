{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage {
  pname = "keyresolve";
  version = "0.1.1";

  src = fetchFromGitHub {
    owner = "Antosser";
    repo = "KeyResolve";
    rev = "v0.1.1";
    hash = "sha256-Xtjm6u7rklxQwxNrFIUx4YmJf7nSp/52TB6MDQ5zNa0=";
  };

  cargoHash = "sha256-ugoZszJsHDH4yJ2Mm8Ji08N1re3Oa6zN91eRaM/0gH0=";

  meta = {
    description = "Snap Tap / SOCD-style keyboard input handling for Linux";
    homepage = "https://github.com/Antosser/KeyResolve";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    mainProgram = "KeyResolve";
  };
}
