{ inputs, lib, ... }:
{
  imports = [ inputs.nvf.nixosModules.default ];

  environment.shellAliases = {
    sv = "sudo nvim";
    v = "nvim";
  };

  environment.sessionVariables = {
    EDITOR = "nvim";
  };

  programs.nvf = {
    enable = true;

    settings.vim = {
      vimAlias = true;
      viAlias = true;
      lineNumberMode = "relNumber";
      enableLuaLoader = true;

      theme = {
        enable = true;
        default = "catppuccin";
        themes.catppuccin = {
          enable = true;
          setupOpts = {
            style = "mocha";
            transparent = true;
          };
        };
        catppuccin.integrations =
          lib.genAttrs
            [
              "alpha"
              "bufferline"
              "fidget"
              "gitsigns"
              "hop"
              "leap"
              "lsp_saga"
              "navic"
              "noice"
              "notify"
              "nvimtree"
              "telescope"
              "treesitter_context"
              "which_key"
            ]
            (_: {
              enable = true;
            });
      };

      options = {
        tabstop = 2;
        shiftwidth = 2;
      };

      spellcheck = {
        enable = true;
        languages = [ "en" ];
      };

      languages = {
        enableFormat = true;
        enableTreesitter = true;
        enableExtraDiagnostics = true;
      };

      telescope.enable = true;

      visuals = {
        highlight-undo.enable = true;
        nvim-cursorline.enable = true;
        nvim-web-devicons.enable = true;
        cinnamon-nvim.enable = true;
        indent-blankline.enable = true;
        rainbow-delimiters.enable = true;
      };
    };
  };
}
