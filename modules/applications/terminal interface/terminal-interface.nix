{self, inputs, ... }:
{
  flake.nixosModules.terminalinterface = { pkgs, lib, ... }: {
    imports = with self.nixosModules; [
     bashterm
     ghostty
     nixvim
     xdgterm
    ];

  };
}
