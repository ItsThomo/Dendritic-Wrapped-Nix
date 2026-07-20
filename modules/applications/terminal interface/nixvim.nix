{self, inputs, ... }:
{
  flake.nixosModules.nixvim = { pkgs, ... }: {

    imports = [ inputs.nixvim.nixosModules.nixvim ];

    programs.nixvim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      
      globals = {
        clipboard = {
          name = "wl-clipboard";
          copy = {
            "+" = "${pkgs.wl-clipboard}/bin/wl-copy";
            "*" = "${pkgs.wl-clipboard}/bin/wl-copy";
          };
          paste = {
            "+" = "${pkgs.wl-clipboard}/bin/wl-paste --no-newline";
            "*" = "${pkgs.wl-clipboard}/bin/wl-paste --no-newline";
          };
          cache_enabled = 1;
        };
        loaded_netrw = 1;
        loaded_netrwPlugin = 1;
      };

      opts = {
        clipboard = "unnamedplus";
        number = true;
        relativenumber = true;
        shiftwidth = 2;
        tabstop = 2;
        expandtab = true;
        termguicolors = true;
      };

      plugins.yazi = {
        enable = true;
        settings = {
          open_for_directories = true;
        };
      };

      userCommands = {
        E = { command = "Yazi"; };
        Ex = { command = "Yazi"; };
        Explore = { command = "Yazi"; };
      };
    };
  };
}
