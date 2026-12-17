# NixOS daily driver
A Dendritic-esque configuration.
Manages system services, packages, and dotfiles.

# Features
- Ephemeral root ([Disko](https://github.com/nix-community/disko), [Preservation](https://github.com/nix-community/preservation))
- Automatic system theming ([Stylix](https://github.com/nix-community/stylix))
- Local inference with web search ([xe-serve](https://github.com/SergiioB/xe-serve), self-hosted searxng instance)
- Etc.

# Example installation
- Boot into a Live ISO and connect to wifi
- Open a terminal, type

    sudo nix --extra-experimental-features "nix-command flakes" \\
    run 'github:nix-community/disko/latest#disko-install' -- \\
    --flake github:domac77/nixos-driver#desktop \\
    --disk main /dev/nvme0n1

- Reboot
