{ self, ... }: {
  flake.nixosModules.bashterm = { pkgs, ... }: {
    programs.bash.enable = true;
    
    programs.bash.interactiveShellInit = ''
      # nr: shortcut for common nixos-rebuild / nix-env operations
      nr() {
        case "$1" in
          -s)
            git -C /etc/nixos add -A
            sudo nixos-rebuild switch --flake /etc/nixos
            ;;
          -b)
            git -C /etc/nixos add -A
            sudo nixos-rebuild boot --flake /etc/nixos
            ;;
          -bld)
            git -C /etc/nixos add -A
            sudo nixos-rebuild dry-build --flake /etc/nixos
            ;;
          -l)
            sudo nix-env -p /nix/var/nix/profiles/system --list-generations
            ;;
          -d)
            shift
            sudo nix-env -p /nix/var/nix/profiles/system --delete-generations "$@"
            ;;
          -dall)
            sudo nix-collect-garbage -d
            ;;
          -gc)
            sudo nix-collect-garbage
            ;;
          -update)
            sudo nix flake update --flake /etc/nixos
            git -C /etc/nixos add -A
            ;;
          -upgrade)
            sudo nix flake update --flake /etc/nixos
            git -C /etc/nixos add -A
            sudo nixos-rebuild switch --flake /etc/nixos
            ;;
          -optimise)
            nix-store --optimise
            ;;
          -rb)
            shift
            sudo nix-env -p /nix/var/nix/profiles/system --switch-generation "$1"
            sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch
            ;;
          *)
            printf "Usage: nr -s |  -b | -bld |  -l  | -d <gen...> |\n"
            printf "             | -gc | -dall| -update | -upgrade |\n"
            printf "             |  -optimise |     -rb <gen..>    | \n"
            ;;
        esac
      }
      
      yy() {
        local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
        yazi "$@" --cwd-file="$tmp"
        if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
          cd -- "$cwd"
        fi
        rm -f -- "$tmp"
      }
    '';

    # Autostart Niri on tty1
    programs.bash.loginShellInit = ''
      if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
        export NIXOS_OZONE_WL=1
        # Start gnome-keyring daemon (locked, will be unlocked by Noctalia PAM later)
        eval $(gnome-keyring-daemon --start --components=pkcs11,secrets)
        exec niri-session
      fi
    '';
  };
}
