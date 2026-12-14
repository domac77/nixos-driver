# nix_config

Personal NixOS flake for two hosts — a **desktop** (Intel Arc / Hyprland daily driver) and a **VM** — managed declaratively with flakes, [flake-parts](https://github.com/hercules-ci/flake-parts), and [import-tree](https://github.com/denful/import-tree).

## Layout

```
.
├── flake.nix              # flake entrypoint: inputs, hosts, per-system settings
├── flake.lock
├── treefmt.toml           # formatting: nixfmt + deadnix
├── hosts/
│   ├── desktop/           # physical desktop host (configuration.nix + hardware-configuration.nix)
│   └── vm/                # VM host (also has a virtualisation.vmVariant for testing)
├── modules/
│   ├── nixos/             # NixOS modules exposed as flake.nixosModules.* (auto-imported)
│   └── home-manager/      # home-manager modules exposed as flake.homeModules.* (auto-imported)
├── pkgs/                  # custom package derivations, used via pkgs.callPackage
└── disko/                 # disko disk layouts for provisioning new machines
```

Modules under `modules/` are picked up automatically by import-tree: a file defining `flake.nixosModules.foo` becomes `self.nixosModules.foo`, and `flake.homeModules.foo` becomes `self.homeModules.foo`. Host configurations then import the ones they need.

## Flake inputs

- `nixpkgs` (nixos-unstable) and a pinned `home-manager` fork
- `flake-parts`, `import-tree` — flake structure
- `nur` — extra packages via overlay
- `stylix` — theming (gruvbox-dark-hard base16 scheme, configured in `modules/nixos/theme.nix`)
- `lazyvim-nix` — declarative LazyVim
- `nix-flatpak` — flatpak management
- `recomp-launcher` — game decompilation launcher

## Hosts

### desktop

Full hardware config: systemd-boot, NetworkManager, audio (with bluetooth), printing, SDDM, Hyprland (with remapped keys via keyd), Steam, Dolphin, Intel graphics (media driver, compute runtime / Level Zero, VPL), and the user `donny` (in `wheel`, `render`, `video`, and other hardware groups). `nixpkgs.config.allowUnfree` is enabled.

### vm

A trimmed version of the desktop (no GPU/Bluetooth/printing/Steam), with a `virtualisation.vmVariant` (4 cores, 8 GB) so it can be tested with `nixos-rebuild build-vm`. `allowUnfree` is enabled here as well.

Both hosts share the same home-manager setup for `donny` (`useGlobalPkgs` / `useUserPackages`): zsh, nushell, tmux, git, lazygit, neovim via lazyvim-nix, Alacritty, Firefox, Yazi, mpv, Zathura, Waybar, Mako, rofi, swayosd, and more.

## Custom packages

- `pkgs/xe-serve.nix` — [xe-serve](https://github.com/SergiioB/xe-serve), a standalone C++20 Level-Zero inference engine for Intel Arc (Xe2/Battlemage) GPUs. Exposed to the desktop via `modules/nixos/xe-serve.nix` (installed system-wide; requires the Intel Level Zero ICD, which is part of the intel-graphics module).

## Overlays

`modules/nixos/overlays.nix` applies the NUR overlay and strips nixpkgs's `throw`-based vim plugin aliases (`todo-nvim`, `typescript-nvim`, `vim-csharp`), which otherwise break lazyvim-nix's plugin resolution.

## Formatting

`treefmt` (configured in `treefmt.toml`) runs `nixfmt` for formatting and `deadnix --edit` for dead code removal.

## Installation guide

### Prerequisites

- UEFI with an internet-connected machine
- Nix installed with flakes enabled (or use the graphical installer and enable them afterwards)

### 1. Get this configuration

```bash
git clone <this-repo-url> /tmp/nix_config
cd /tmp/nix_config
```

(Or copy the directory over with `nix copy`, a USB stick, etc.)

### 2. Partition and format the disk

Disk layouts live in `disko/`:

```bash
# desktop (targets /dev/nvme0n1)
nix --extra-experimental-features "nix-command flakes" run github:nix-community/disko -- \
  --mode disko ./disko/desktop.nix

# vm (targets /dev/sda)
nix --extra-experimental-features "nix-command flakes" run github:nix-community/disko -- \
  --mode disko ./disko/vm.nix
```

Both create a GPT layout: a 1G EFI system partition (vfat, mounted at `/boot`) and an ext4 root on `/`.

### 3. Generate hardware configuration

```bash
nixos-generate-config --root /mnt --no-filesystems
cp /mnt/etc/nixos/hardware-configuration.nix hosts/desktop/   # or hosts/vm/
```

Then check the generated file: keep the correct `fileSystems` mount points (or remove them if disko already handles mounting) and make sure `boot.loader.systemd-boot.enable = true` and `boot.loader.efi.canTouchEfiVariables = true` are set (the systemd-boot module provides the loader itself).

### 4. Install

```bash
# desktop
nixos-rebuild switch --flake .#desktop --target-host root@<host-ip> --build-host root@<host-ip>

# vm
nixos-rebuild switch --flake .#vm
```

For a fresh install instead of a switch, use `nixos-install --flake .#desktop` (or `.#vm`) from a live environment after steps 2–3.

### 5. First boot

- Log in as `donny` (initial password `dd` — change it afterwards with `passwd`)
- Apply the theme: stylix is enabled via the theme module (gruvbox-dark-hard scheme); it regenerates on every rebuild
- For GPU compute (xe-serve), verify detection with `xe-serve --list-devices` and make sure the user is in the `render` and `video` groups (already configured for `donny`)

### Useful commands

```bash
nixos-rebuild switch --flake .#desktop          # rebuild the desktop
nixos-rebuild build-vm --flake .#vm             # build & run the VM variant
nix fmt                                         # format the whole flake
nix build .#nixosConfigurations.vm.config.system.build.toplevel   # evaluate/build without applying
```
