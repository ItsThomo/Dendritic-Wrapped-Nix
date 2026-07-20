{ self, inputs, ... }: {
  flake.nixosModules.ghostty = { pkgs, ... }: {
    environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.myGhostty ];
  };

  perSystem = { pkgs, ... }: {
    packages.myGhostty = let
      configDir = pkgs.writeTextDir "ghostty/config" ''
        font-family = "JetBrainsMono Nerd Font"
        font-size = 12
        background = 1e1e2e
        foreground = cdd6f4

        gtk-titlebar = false
      '';
    in
    pkgs.symlinkJoin {
      name = "ghostty-wrapped";
      paths = [ pkgs.ghostty ];
      buildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/ghostty \
          --set XDG_CONFIG_HOME ${configDir}

        # The symlinked .desktop file still points at the original binary -
        # patch it so launcher/xdg.mime clicks go through the wrapper too.
        desktopFile="$out/share/applications/com.mitchellh.ghostty.desktop"
        if [ -f "$desktopFile" ]; then
          content="$(sed "s#${pkgs.ghostty}/bin/ghostty#$out/bin/ghostty#g" "$desktopFile")"
          rm "$desktopFile"
          echo "$content" > "$desktopFile"
        fi
      '';

      meta.mainProgram = "ghostty";
    };
  };
}
