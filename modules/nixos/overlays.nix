{ inputs, ... }: {
  flake.nixosModules.overlays = {
    nixpkgs.overlays = [
      inputs.nur.overlays.default
      # nixpkgs defines removed plugins as `throw ...`, which breaks lazyvim-nix's
      # plugin resolution (it probes `pkgs.vimPlugins.<name> or null`, and `or`
      # cannot catch a throw). Drop the removed aliases lazily.
      (_final: prev: {
        vimPlugins = builtins.removeAttrs prev.vimPlugins [
          "todo-nvim"
          "typescript-nvim"
          "vim-csharp"
        ];
      })
    ];
  };
}
