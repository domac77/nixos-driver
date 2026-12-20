{ inputs, ... }: {
  flake.homeModules.nixcord = {
    imports = [
      inputs.nixcord.homeModules.nixcord
    ];

    programs.nixcord = {
      enable = true;
      discord.phoenix = {
        enable = true;
        clientMod = "sunbird";
      };
      config.plugins.sunbird = {
        ctrl-enter-send.enable = true;
        no-ads.enable = true;
      };
    };
  };
}
