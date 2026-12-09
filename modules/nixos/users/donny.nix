{ ... }:
{
  flake.nixosModules.user-donny = { ... }: {
    users.users.donny = {
      isNormalUser = true;
      extraGroups = [
        "audio"
        "docker"
        "input"
        "networkmanager"
        "render"
        "seat"
        "video"
        "wheel"
      ];
      home = "/home/donny";
      initialPassword = "dd";
    };
  };
}
