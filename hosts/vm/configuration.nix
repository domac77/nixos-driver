{ self, ... }: {
  imports = [
    self.nixosModules.audio
    self.nixosModules.experimental-features
    self.nixosModules.hyprland
    self.nixosModules.keyd
    self.nixosModules.locale
    self.nixosModules.mimetypes
    self.nixosModules.overlays
    self.nixosModules.searx
    self.nixosModules.system-packages
    self.nixosModules.systemd-boot
    self.nixosModules.user-donny

    self.nixosModules.gruvbox

    ./hardware-configuration.nix
  ];

  networking.hostName = "nixos";
  nixpkgs.config.allowUnfree = true;
  services.udisks2.enable = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.donny.imports = [
      self.homeModules.alacritty
      self.homeModules.firefox
      self.homeModules.git
      self.homeModules.lazygit
      self.homeModules.lazyvim
      self.homeModules.mako
      self.homeModules.mpv
      self.homeModules.nushell
      self.homeModules.rofi
      self.homeModules.swayosd
      self.homeModules.tmux
      self.homeModules.user
      self.homeModules.waybar
      self.homeModules.yazi
      self.homeModules.zathura
      self.homeModules.zsh
    ];
  };

  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 8000;
      cores = 4;
      qemu = {
        forceAccel = true;
        options = [ "-cpu host" ];
      };
    };
  };

  system.stateVersion = "27.05";
}
