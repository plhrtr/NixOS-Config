{
  pkgs,
  inputs,
  ...
}:
{
  nixpkgs.overlays = [ inputs.antigravity-nix.overlays.default ];
  home.packages = with pkgs; [
    opencode
    google-antigravity
    google-antigravity-cli
  ];
}
