{ lib, pkgs, ... }: {
  home = {
    packages = with pkgs; [
      matugen
      pywalfox-native
      pywal
    ];

    file = {
      ".config/matugen" = {
        source = ./matugen;
        recursive = true;
        force = true;
      };
      ".config/qt5ct" = {
        source = ./qt5ct;
        recursive = true;
        force = true;
      };
      ".config/qt6ct" = {
        source = ./qt6ct;
        recursive = true;
        force = true;
      };
      ".config/gtk-3.0" = {
        source = ./gtk-3.0;
        recursive = true;
        force = true;
      };
      ".config/gtk-4.0" = {
        source = ./gtk-4.0;
        recursive = true;
        force = true;
      };
    };
  };

  home.activation.generateTheme = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    ${pkgs.matugen}/bin/matugen image ${toString ../default-wallpaper.jpg} --source-color-index 0
  '';

}
