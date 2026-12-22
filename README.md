# NixOS daily driver
A Dendritic-esque configuration.
Manages system services, packages, and dotfiles.

# Features
- Ephemeral root ([Disko](https://github.com/nix-community/disko), [Preservation](https://github.com/nix-community/preservation))
- Automatic system theming ([Stylix](https://github.com/nix-community/stylix))
- Noctalia shell + Hyprland
- Local inference with web search ([xe-serve](https://github.com/SergiioB/xe-serve), self-hosted searxng instance)
- Etc.

# Example installation
- Boot into a Live ISO and connect to wifi
- Open a terminal, run the commands

- **IMPORTANT: User has to be in the 'nix.settings.trusted-users' list to use the binary cache** 

```console
$ sudo nix --extra-experimental-features "nix-command flakes" \
    run github:nix-community/disko/latest --\
    --mode disko \
    --flake github:domac77/nixos-driver#desktop-ephemeral

$ sudo nixos-install --flake github:domac77/nixos-driver#desktop
```

- Reboot
