{
  config,
  pkgs,
  inputs,
  ...
}:
{
  programs.neovim = {
    enable = true;

    # New 26.05 defaults, set explicitly: no Ruby or Python providers.
    withRuby = false;
    withPython3 = false;

    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;

    extraPackages = with pkgs; [
      lua-language-server

      xclip
      wl-clipboard

      vimwiki-markdown
    ];

    plugins = with pkgs.vimPlugins; [

      #{
      #  plugin = nvim-lspconfig;
      #  type = "lua";
      #  config = builtins.readFile ./nvim/plugin/lsp.lua;
      #}

      {
        plugin = comment-nvim;
        type = "lua";
        config = "require(\"Comment\").setup()";
      }

      {
        plugin = gruvbox-nvim;
        type = "lua";
        config = "vim.cmd.colorscheme(\"gruvbox\")";
      }

      vimwiki
    ];
    initLua = ''
      ${builtins.readFile ./neovim/options.lua}
      ${builtins.readFile ./neovim/vimwiki.lua}
    '';
  };
}
