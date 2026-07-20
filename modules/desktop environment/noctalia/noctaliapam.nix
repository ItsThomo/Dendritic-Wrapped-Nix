{self, inputs, ...}:
{
  flake.nixosModules.noctaliapam = { pkgs, ... }: {
    # Gnome Keyring for Noctalia Lockscreen
    services.gnome.gnome-keyring.enable = true;
    
    # PAM integration
    security.pam.services.login.enableGnomeKeyring = true;
    security.pam.services.quickshell.enableGnomeKeyring = true;

    systemd.user.services.polkit-gnome-authentication-agent-1 = {
      description = "polkit-gnome-authentication-agent-1";
      wantedBy = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
        Restart = "on-failure";
      };
    };
  };
}
