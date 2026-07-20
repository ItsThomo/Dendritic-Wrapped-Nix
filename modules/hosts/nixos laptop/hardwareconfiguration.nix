{self, inputs, ... }:
{
  flake.nixosModules.hardwareconfiguration = {config, modulesPath ,pkgs, lib, ... }: { 
    
    imports =
      [ 
      ../../../hardware-configuration.nix
      ];
    };  
}
