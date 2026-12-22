{
  pkgs,
  config,
  ...
}:
{
  # Neovim
  home.packages = with pkgs; [
    neovim

    # Linter and formatter
    statix
    tree-sitter

    # LSPs
    lua-language-server
    nil
  ];

  xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink ./nvim;

  # Helix
  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings = {
      theme = "material";
      editor = {
        bufferline = "multiple";
        line-number = "relative";
        cursor-shape = {
          insert = "bar";
        };
        inline-diagnostics = {
          cursor-line = "hint";
          other-lines = "hint";
        };
      };
    };
    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;
        }
      ];
    };
    themes = {
      material = {
        "inherits" = "tokyonight";
        "ui.background" = {
          bg = "none";
        };
      };
    };
  };
}
