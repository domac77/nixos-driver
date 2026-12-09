{
  flake.homeModules.alacritty = { pkgs, ... }: {
    programs.alacritty = {
      enable = true;
      settings = {
        terminal.shell.program = "${pkgs.zsh}/bin/zsh";
        env.TERM = "xterm-256color";
        window.decorations = "none";
      };
    };
  };
}
