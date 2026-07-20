{self, inputs, ... }:
{

  flake.nixosModules.niri = { pkgs, lib, ... }: {
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.myNiri;
    };
  };


  perSystem = {pkgs, lib, self', ... }: {
    
    packages.myNiri = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;
       settings = {
        spawn-at-startup = [
          # Start Noctalia Shell
        (lib.getExe self'.packages.myNoctalia)
        ];
       
        xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

        input = {
          keyboard.xkb.layout = "us";
          touchpad.natural-scroll = _: { };
        };
        
        layout = {
          gaps = 5;
        };
        
        binds = {
          "Mod+Return".spawn-sh = lib.getExe self'.packages.myGhostty;
          "Mod+Q".close-window = _: { };
          "Mod+R".spawn-sh = "${lib.getExe self'.packages.myNoctalia} ipc call launcher toggle";
        };
      };
    };
  };
}
