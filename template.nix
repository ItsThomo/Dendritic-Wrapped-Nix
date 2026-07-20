{self, inputs, ... }:
{
  flake.nixosModules.something = {pkgs, lib, ... }: {
  
  };

  perSystem = {pkgs, lib, self', ... }: {

  };
}
