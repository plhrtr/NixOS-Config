{ ... }:
{
  nixpkgs.config.allowUnfree = true;

  imports = [
    # Misc
    ../../modules/home-manager/misc/electron-wayland.nix
    ../../modules/home-manager/misc/gtk.nix
    ../../modules/home-manager/misc/qt.nix

    # Shell
    ../../modules/home-manager/shell/default.nix

    # Programs
    ../../modules/home-manager/programs/common-programs.nix
    ../../modules/home-manager/programs/browser.nix
    ../../modules/home-manager/programs/terminal.nix
    ../../modules/home-manager/programs/git.nix
    ../../modules/home-manager/programs/tmux.nix
    ../../modules/home-manager/programs/code/code.nix
    ../../modules/home-manager/programs/anki.nix
    ../../modules/home-manager/programs/zathura.nix
    ../../modules/home-manager/programs/text_editor/text_editor.nix
    ../../modules/home-manager/programs/ai-tooling.nix

    # Desktop Environment
    ../../modules/home-manager/hyprland/hyprland.nix
    ../../modules/home-manager/matugen/matugen.nix
    ../../modules/home-manager/vicinae.nix
    ../../modules/home-manager/noctalia/noctalia.nix

  ];

  home = {
    username = "paul";
    homeDirectory = "/home/paul";
    stateVersion = "25.11";
  };

  programs.home-manager.enable = true;
}
