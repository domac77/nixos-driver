{
  flake.nixosModules.intel-graphics = { pkgs, lib, ... }: {
    boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest; # Low priority in case cachyos kernel is enabled
    hardware.enableRedistributableFirmware = true; # NOTE: DESKTOP GRAPHICS FAIL IF THIS IS DISABLED

    hardware.graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        intel-media-driver
        intel-compute-runtime
        vpl-gpu-rt
      ];
    };

    environment.sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
    };
  };
}
