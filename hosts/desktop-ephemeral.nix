{ pkgs, self, ... }: {
  imports = [
    self.nixosModules.user-donny
    self.nixosModules.audio
    self.nixosModules.audio-prod
    self.nixosModules.bluetooth
    self.nixosModules.cachyos-kernel
    self.nixosModules.experimental-features
    self.nixosModules.fhs
    self.nixosModules.flatpak
    self.nixosModules.hyprland
    self.nixosModules.intel-graphics
    self.nixosModules.impermanence
    self.nixosModules.keyd
    # self.nixosModules.llama
    self.nixosModules.locale
    self.nixosModules.mimetypes
    self.nixosModules.networking
    self.nixosModules.noctalia
    self.nixosModules.nulls
    self.nixosModules.overlays
    self.nixosModules.printing
    self.nixosModules.recomp-launcher
    self.nixosModules.searx
    self.nixosModules.steam
    self.nixosModules.system-packages
    self.nixosModules.systemd-boot
    self.nixosModules.umbriel
    self.nixosModules.xe-serve
    self.nixosModules.wine

    # self.nixosModules.gruvbox
    self.nixosModules.catppuccin
  ];

  networking.hostName = "nixos";
  nixpkgs.config.allowUnfree = true;
  hardware.graphics.extraPackages = [ pkgs.level-zero ];
  security.sudo.extraConfig = "Defaults lecture=never";
  services = {
    udisks2.enable = true;
    gnome.gnome-keyring.enable = true;
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.donny = {
      imports = [
        self.homeModules.alacritty
        self.homeModules.direnv
        self.homeModules.firefox
        self.homeModules.gimp
        self.homeModules.git
        self.homeModules.lazygit
        self.homeModules.lazyvim
        self.homeModules.luciole
        # self.homeModules.mako
        self.homeModules.mpv
        self.homeModules.nixcord
        self.homeModules.nushell
        self.homeModules.pi
        # self.homeModules.rofi
        self.homeModules.swayosd
        self.homeModules.tmux
        self.homeModules.user
        # self.homeModules.waybar
        self.homeModules.yazi
        self.homeModules.zathura
        self.homeModules.zsh
      ];

      home.packages = with pkgs; [
        keepassxc
        qbittorrent
        syncthing
      ];
    };
  };

  system.stateVersion = "27.05";
}
