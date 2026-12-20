{
  flake.nixosModules.nulls = { pkgs, ... }: {
    environment.systemPackages = [
      (pkgs.callPackage ../../pkgs/keyresolve.nix { })
    ];

    hardware.uinput.enable = true;

    boot.kernelModules = [ "uinput" ];

    services.udev.extraRules = ''
      # KeyResolve: keyboard input access
      KERNEL=="event*", SUBSYSTEM=="input", MODE="0660", TAG+="uaccess"

      # KeyResolve: virtual keyboard access
      KERNEL=="uinput", SUBSYSTEM=="misc", MODE="0660", TAG+="uaccess"
    '';
  };
}
