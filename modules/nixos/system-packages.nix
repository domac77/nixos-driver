{
  flake.nixosModules.system-packages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      curl
      fd
      gcc
      git
      gnupg
      htop
      libnotify
      neovim
      nix-prefetch-git
      python3
      ripgrep
      tree
      unzip
      wget
      zip
    ];
  };
}
