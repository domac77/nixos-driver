{
  flake.homeModules.swayosd = {
    services.swayosd = {
      enable = true;
      stylePath = ./style.css;
    };

    xdg.configFile."swayosd/config.toml".text = ''
      [server]
      show_percentage = true
      top_margin = 1.0
      playerctl_format = ""
    '';
  };
}
