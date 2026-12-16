{
  flake.nixosModules.searx = {
    services.searx = {
      enable = true;
      redisCreateLocally = true;
      settings.server = {
        bind_address = "127.0.0.1";
        port = 8080;
        secret_key = "secret key";
        formats = [
          "html"
          "json"
          "rss"
        ];
      };
      settings.engines = [
        # Links don't work
        {
          name = "brave";
          disabled = true;
        }
      ];
    };
  };
}
