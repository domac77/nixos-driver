{ inputs, ... }: {
  flake.nixosModules.impermanence = { utils, ... }: {
    imports = [
      inputs.impermanence.nixosModules.impermanence
    ];

    boot.initrd.systemd.services.wipe-root = {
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

    fileSystems."/persistent".neededForBoot = true;
    environment.persistence."/persistent" = {
      enable = true;
      hideMounts = true;

      directories = [
        "/var/lib/bluetooth"
        "/var/lib/flatpak"
        "/var/lib/systemd/coredump"
        "/var/lib/systemd/rfkill"
        "/var/lib/systemd/timers"
        "/var/lib/libvirt"
        "/var/lib/nixos"
        "/var/log"
        "/etc/NetworkManager/system-connections"
      ];

      files = [
        "/etc/machine-id"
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
          "games"
          ".gnupg"
          ".ssh"
          ".steam"
          ".vst"
          ".vst3"
          ".wine"
          ".config/GIMP"
          ".config/mozilla"
          ".config/obsidian"
          ".config/obs-studio"
          ".config/REAPER"
          ".config/syncthing"
          ".config/qBittorrent"
          ".local/share/Anki2"
          ".local/share/applications"
          ".local/share/com.recomplauncher.app"
          ".local/share/direnv"
          ".local/share/discord-phoenix"
          ".local/share/flatpak"
          ".local/share/keyrings"
          ".local/share/nix"
          ".local/share/xe-serve"
          ".local/share/qBittorrent"
          ".local/share/sunbird"
          ".local/share/Steam"
          ".local/state/discord-phoenix"
          ".local/state/noctalia"
          ".local/state/nvim"
          ".local/state/syncthing"
          ".var/app"
        ];

        files = [
          ".bash_history"
          ".zsh_history"
        ];
      };
    };
  };
}
