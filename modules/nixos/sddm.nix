{
  flake.nixosModules.sddm =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      colors = config.lib.stylix.colors;
      font = config.stylix.fonts.sansSerif.name;
      hex = name: "#${colors.${name}}";
    in
    {
      environment.systemPackages = [ pkgs.sddm-astronaut ];

      services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;
        theme = "sddm-astronaut-theme";
        package = pkgs.kdePackages.sddm;
        extraPackages = with pkgs.kdePackages; [
          qtsvg
          qtmultimedia
          qtvirtualkeyboard
        ];
        settings.Theme = lib.mkIf (config.stylix.cursor != null) {
          CursorTheme = config.stylix.cursor.name;
          CursorSize = config.stylix.cursor.size;
        };
      };

      nixpkgs.overlays = [
        (_final: prev: {
          sddm-astronaut = prev.sddm-astronaut.override {
            themeConfig = {
              Font = font;

              HeaderTextColor = hex "base05";
              DateTextColor = hex "base05";
              TimeTextColor = hex "base05";

              FormBackgroundColor = hex "base00";
              BackgroundColor = hex "base00";
              DimBackgroundColor = hex "base00";

              LoginFieldBackgroundColor = hex "base01";
              PasswordFieldBackgroundColor = hex "base01";
              LoginFieldTextColor = hex "base05";
              PasswordFieldTextColor = hex "base05";

              PlaceholderTextColor = hex "base03";
              WarningColor = hex "base08";

              LoginButtonTextColor = hex "base00";
              LoginButtonBackgroundColor = hex "base0A";

              DropdownTextColor = hex "base05";
              DropdownBackgroundColor = hex "base00";
              DropdownSelectedBackgroundColor = hex "base01";

              HighlightTextColor = hex "base05";
              HighlightBackgroundColor = hex "base01";
              HighlightBorderColor = hex "base02";

              HoverUserIconColor = hex "base0A";
              HoverPasswordIconColor = hex "base0A";
              HoverSystemButtonsIconsColor = hex "base0A";
              HoverSessionButtonTextColor = hex "base0A";
              HoverVirtualKeyboardButtonTextColor = hex "base0A";
            };
          };
        })
      ];
    };
}
