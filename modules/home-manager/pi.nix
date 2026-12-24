{ inputs, ... }:
{
  flake.homeModules.pi = { pkgs, ... }: {
    imports = [ inputs.pi.homeModules.default ];

    home.packages = [ pkgs.nodejs ];

    programs.pi.coding-agent = {
      enable = true;
      # Model served by the `servelocalqwencoder` script (xe-serve on
      # 127.0.0.1:8000, OpenAI-compatible; model id is the checkpoint
      # directory name).
      models = (pkgs.formats.json { }).generate "xe-serve-models.json" {
        providers = {
          xe-serve = {
            baseUrl = "http://127.0.0.1:8000/v1";
            api = "openai-completions";
            apiKey = "xe-serve";
            models = [ { id = "Qwen4-35B-A3B-XeBit4.3"; } ];
          };
        };
      };
      mcp.mcpServers = {
        searxng = {
          command = "npx";
          args = [
            "-y"
            "mcp-searxng"
          ];
          env.SEARXNG_URL = "http://localhost:8080";
        };
      };
    };
  };
}
