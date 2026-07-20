{self, inputs, ... }:
{
  flake.nixosModules.nirishell = { pkgs, lib, ... }: {
    imports = with self.nixosModules; [
     niri
     noctaliapam
    ];

  };
}
