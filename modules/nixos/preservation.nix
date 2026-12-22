{ inputs, ... }: {
  flake.nixosModules.preservation = { utils, ... }: {
    imports = [
      inputs.preservation.nixosModules.default
    ];

    boot.initrd.systemd = {
      enable = true;
      services.wipe-root = {
        unitConfig.DefaultDependencies = false;
        serviceConfig.Type = "oneshot";
        wantedBy = [ "initrd.target" ];
        before = [ "sysroot.mount" ];

        requires = [ "${utils.escapeSystemdPath "/dev/root_vg/root"}.device" ];
        after = [
          "${utils.escapeSystemdPath "/dev/root_vg/root"}.device"
          "local-fs-pre.target"
        ];

        script = ''
          mkdir /btrfs_tmp
          mount /dev/root_vg/root /btrfs_tmp
          trap 'umount /btrfs_tmp' EXIT
          if [[ -e /btrfs_tmp/root ]]; then
              mkdir -p /btrfs_tmp/old_roots
              timestamp=$(date --date="@$(stat -c %Y /btrfs_tmp/root)" "+%Y-%m-%-d_%H:%M:%S")
              mv /btrfs_tmp/root "/btrfs_tmp/old_roots/$timestamp"
          fi

          for i in $(find /btrfs_tmp/old_roots/ -maxdepth 1 -mtime +30); do
              btrfs subvolume delete --recursive "$i"
          done

          btrfs subvolume create /btrfs_tmp/root
        '';
      };
    };

    preservation = {
      enable = true;

      preserveAt."/persistent" = {
        directories = [
          "/var/lib/bluetooth"
          "/var/lib/flatpak"
          "/var/lib/systemd/coredump"
          "/var/lib/systemd/rfkill"
          "/var/lib/systemd/timers"
          "/var/lib/libvirt"
          {
            directory = "/var/lib/nixos";
            inInitrd = true;
          }
          "/var/log"
        ];

        files = [
          {
            file = "/etc/machine-id";
            inInitrd = true;
          }
        ];

        users.donny = {
          directories = [
            "desktop"
            "documents"
            "downloads" # contemplating on not persisting this...
            "music"
            "pictures"
            "projects"
            "public"
            "templates"
            "videos"
            "models"
            ".gnupg"
            ".ssh"
            ".steam"
            ".vst"
            ".wine"
            ".config/mozilla"
            ".config/obsidian"
            ".config/obs-studio"
            ".config/syncthing"
            ".local/share/com.recomplauncher.app"
            ".local/share/direnv"
            ".local/share/flatpak"
            ".local/share/nix"
            ".local/share/xe-serve"
            ".local/share/Steam"
            ".local/state/nvim"
            ".var/app"
          ];

          files = [
            ".bash_history"
            ".zsh_history"
          ];
        };
      };
    };
  };
}
