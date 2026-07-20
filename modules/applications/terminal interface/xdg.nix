{ self, ... }: {
  flake.nixosModules.xdgterm = { pkgs, ... }: {
    xdg.mime.enable = true;
    xdg.mime.defaultApplications = {
      "inode/directory" = "yazi.desktop";
      "x-scheme-handler/terminal" = "com.mitchellh.ghostty.desktop";
    };
    
    xdg.terminal-exec.enable = true;
    xdg.terminal-exec.settings = {
      default = [ "com.mitchellh.ghostty.desktop" ];
    };
  };
}
