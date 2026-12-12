{
  flake.nixosModules.system-packages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      curl
      gcc
      git
      gnupg
      htop
      libnotify
      neovim
      nix-prefetch-git
      python3
      tree
      wget
    ];
  };
}
