{ ... }:
{
  flake.nixosModules.user-donny = { ... }: {
    users.users.donny = {
      isNormalUser = true;
      extraGroups = [
        "audio"
        "docker"
        "input"
        "kvm"
        "networkmanager"
        "render"
        "seat"
        "video"
        "wheel"
      ];
      home = "/home/donny";
      initialPassword = "dd";
    };

    nix.settings.trusted-users = [ "donny" ];
  };
}
