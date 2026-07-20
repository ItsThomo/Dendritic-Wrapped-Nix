{self, inputs, lib, ... }:
{

  flake.nixosConfigurations.nixoslaptop = inputs.nixpkgs.lib.nixosSystem {
    
    modules = with self.nixosModules; [
     nixoslaptopconfiguration
    ];

  };

}
