{
  flake.homeModules.rofi = { pkgs, ... }: {
    home.packages = [ pkgs.rofimoji ];

    programs.rofi = {
      enable = true;
      settings = {
        terminal = "${pkgs.alacritty}/bin/alacritty";
        display-drun = "󰀻 ";
        display-run = " ";
        drun-display-format = "{icon} {name}";
        show-icons = true;
      };
    };
  };
}
