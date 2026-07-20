{ lib, self, inputs, ... }:
{

  flake.nixosModules.nixoslaptopconfiguration = { pkgs, lib, ... }: {
    
    networking.hostName = "nixoslaptop";
    networking.networkmanager.enable = true;
    time.timeZone = "Asia/Kolkata";

    imports = with self.nixosModules; [
      hardwareconfiguration
      nirishell
      terminalinterface
    ];

      
    nix.settings.experimental-features = [ "nix-command" "flakes" ];

      
    environment.systemPackages = with pkgs; [
      fastfetch
      firefox
      git
      polkit_gnome
      yazi
    ];

    environment.variables = {
      TERMINAL = "ghostty";
      EDITOR   = "nvim";
    };

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    services.printing.enable = true;

    users.users.gjohn = {
      isNormalUser = true;
      extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
    };

    services.getty.autologinUser = "gjohn";

    system.stateVersion = "26.05";

  };
}
