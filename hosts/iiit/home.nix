{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  imports = [
    # Shell
    ../../modules/home-manager/shell/default.nix

    # Programs
    ../../modules/home-manager/programs/git.nix
    ../../modules/home-manager/programs/tmux.nix
    ../../modules/home-manager/programs/text_editor/text_editor.nix
  ];

  home = {
    username = "bm7533";
    homeDirectory = "/home/bm7533";
    stateVersion = "25.11";
  };

  home.packages = with pkgs; [
    ripgrep
  ];

  programs.antigravity-cli = {
    enable = true;
  };

  programs.home-manager.enable = true;

  # Direnv
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
}
