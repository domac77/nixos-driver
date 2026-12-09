{
  flake.homeModules.zsh = {
    programs.zsh = {
      enable = true;
      shellAliases = {
        daudio = "yt-dlp --extract-audio --audio-format mp3";
        dvideo = "yt-dlp -f 'bv*[height=1080]+ba'";
        lg = "lazygit";
        se = "sudoedit";
        snip = "grim -g (slurp)";
        strcam = "mpv av://v4l2:/dev/video0";
        zh = "zathura";
      };
      sessionVariables = {
        EDITOR = "nvim";
      };
      oh-my-zsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = [
          "vi-mode"
        ];
      };
    };
  };
}
