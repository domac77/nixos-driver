{ inputs, ... }: {
  flake.nixosModules.audio-prod = { pkgs, ... }: {
    imports = [
      inputs.musnix.nixosModules.musnix
    ];

    musnix.enable = true;

    environment.systemPackages = with pkgs; [
      audacity
      lmms
      reaper
      vital
      yabridge
      yabridgectl
      zenity
    ];
  };
}
