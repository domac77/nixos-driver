{ inputs, ... }:
{
  imports = [ inputs.devshell.flakeModule ];

  perSystem =
    { config, ... }:
    {
      devshells.default = {
        devshell.startup.pre-commit.text = config.pre-commit.installationScript;

        commands = [
          {
            name = "build";
            help = "build the configuration";
            command = "nixos-rebuild build --flake .#$1 --sudo";
          }
          {
            name = "testconf";
            help = "test out the configuration without creating a new generation";
            command = "nixos-rebuild test --flake .#$1 --sudo";
          }
          {
            name = "switch";
            help = "create a new generation with the configuration";
            command = "nixos-rebuild switch --flake .#$1 --sudo";
          }
          {
            name = "boot";
            help = "build and set the configuration as the boot default without switching";
            command = "nixos-rebuild boot --flake .#$1 --sudo";
          }
          {
            name = "updatein";
            help = "update the flake inputs";
            command = "nix flake update";
          }
          {
            name = "upgrade";
            help = "update inputs -> switch";
            command = "nix flake update --commit-lock-file && git push && nixos-rebuild switch --flake .#$1 --sudo";
          }
          {
            name = "check";
            help = "run checks";
            command = "nix flake check --show-trace";
          }
          {
            name = "debugconf";
            help = "drop into a nix repl with the flake preloaded";
            command = ''nix --extra-experimental-features repl-flake ".#$1"'';
          }
          {
            name = "formatconf";
            help = "format the configuration files";
            command = "nix fmt";
          }
          {
            name = "generate-hardware-config";
            help = "generate a hardware configuration file for the current system";
            command = "nixos-generate-config --no-filesystems --show-hardware-config > $1";
          }
          {
            name = "runvm";
            help = "build and run 'vm' host in a virtual machine";
            command = "nix build .#nixosConfigurations.vm.config.system.build.vm && ./result/bin/run-nixos-vm";
          }
        ];
      };
    };
}
