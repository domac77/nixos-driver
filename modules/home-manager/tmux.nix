{
  flake.homeModules.tmux = { pkgs, ... }: {
    programs.tmux = {
      enable = true;
      prefix = "C-a";
      keyMode = "vi";
      baseIndex = 1;
      escapeTime = 10;
      plugins = with pkgs; [
        tmuxPlugins.sensible
        tmuxPlugins.pain-control
      ];

      shell = "${pkgs.zsh}/bin/zsh";

      extraConfig = ''
        set -g default-terminal "tmux-256color"
        set -g terminal-overrides ',xterm-256color:Tc'
        set -g set-clipboard external
        # set -g extended-keys on
        # set -g extended-keys-format csi-u

        bind-key Q kill-session
      '';
    };
  };
}
