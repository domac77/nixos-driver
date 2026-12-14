{ inputs, ... }: {
  flake.nixosModules.theme = { pkgs, ... }: {
    imports = [
      inputs.stylix.nixosModules.stylix
    ];

    stylix = {
      enable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";
      polarity = "dark";

      image = builtins.fetchurl {
        url = "https://raw.githubusercontent.com/domac77/wallpaper-collection/refs/heads/main/forest-2.jpg";
        sha256 = "0lihk9kc1givn4fl3bhrjwizssplfpqnh826xha9jvzqg45c5b26";
      };

      cursor = {
        name = "Bibata-Modern-Classic";
        package = pkgs.bibata-cursors;
        size = 9;
      };

      fonts = {
        serif = {
          package = pkgs.noto-fonts;
          name = "Noto Serif";
        };

        sansSerif = {
          package = pkgs.noto-fonts;
          name = "Noto Sans";
        };

        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font";
        };

        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };

        sizes = {
          applications = 11;
          terminal = 9;
          desktop = 10;
          popups = 10;
        };
      };
    };

    home-manager.users.donny = {
      stylix = {
        enable = true;
        # autoEnable = false;
        targets.firefox = {
          # enable = true;
          profileNames = [ "donny" ];
          # `enable` alone only themes fonts + reader mode. The actual UI color
          # theme is gated behind these sub-options (both default to false), so
          # one of them must be turned on for Firefox to be themed.
          colorTheme.enable = true;
        };
      };
    };
  };
}
