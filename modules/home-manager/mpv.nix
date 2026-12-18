{
  flake.homeModules.mpv = { pkgs, ... }: {
    home.packages = [ pkgs.yt-dlp ];

    programs.mpv = {
      enable = true;

      package =
        with pkgs;
        (mpv.override {
          youtubeSupport = true;
          scripts = [ mpvScripts.mpris ];
        });

      config = {
        hwdec = "auto";
        ytdl-format = "ytdl";
        term-playing-msg = "Now playing: \${media-title}";
      };
    };
  };
}
