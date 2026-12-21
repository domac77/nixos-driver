{ pkgs, self, ... }: {
  imports = [
    self.nixosModules.user-donny
    self.nixosModules.audio
    self.nixosModules.audio-prod
    self.nixosModules.bluetooth
    self.nixosModules.cachyos-kernel
    self.nixosModules.experimental-features
    self.nixosModules.fhs
    self.nixosModules.hyprland
    self.nixosModules.intel-graphics
    self.nixosModules.keyd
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

    # self.nixosModules.gruvbox
    self.nixosModules.catppuccin
  ];

  networking.hostName = "nixos";
  nixpkgs.config.allowUnfree = true;
  services.udisks2.enable = true;
  services.flatpak.enable = true;
  services.syncthing.enable = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.donny.imports = [
      self.homeModules.alacritty
      self.homeModules.firefox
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

      {
        home.packages = with pkgs; [
          (writeShellScriptBin "servelocalqwencoder" ''
            # missing=
            # check() {
            #   [ -e "$1" ] && return 0
            #   echo "Missing: $1"
            #   echo "  Install it with:"
            #   echo "    $2"
            #   missing=1
            # }
            # check ~/models/Qwen4-35B-A3B-XeBit4.3 \
            #   'hf download SergiioB/Qwen4-35B-A3B-XeBit4.3 --local-dir ~/models/Qwen4-35B-A3B-XeBit4.3'
            # check ~/models/Qwen4-35B-A3B-PLE/ngram_lm4_row128.bin \
            #   'hf download SergiioB/Qwen4-35B-A3B-PLE --include ngram_lm4_row128.bin --local-dir ~/models/Qwen4-35B-A3B-PLE'
            # check ~/.local/share/xe-serve/addons/Qwen4-35B-A3B-Dflash2 \
            #   'xe-serve addon install dflash (requires the Hugging Face CLI: pip install -U "huggingface_hub[cli]")'
            # if [ -n "$missing" ]; then
            #   echo
            #   echo "Fix the missing files above, then run servelocalqwencoder again."
            #   exit 1
            # fi
            exec xe-serve serve --model ~/models/Qwen4-35B-A3B-exl3-3.65 \
                --ngram-table ~/models/Qwen4-35B-A3B-PLE/ngram_lm4_row128.bin \
                --dflash ~/.local/share/xe-serve/addons/Qwen4-35B-A3B-Dflash2 \
                --dflash-k 7 \
                --moe-cache-slots auto \
                --kv-quant int8 \
                --no-mtp \
                --max-seq 80000 \
                --port 8000
          '')
        ];
      }
    ];
  };

  system.stateVersion = "27.05";
}
