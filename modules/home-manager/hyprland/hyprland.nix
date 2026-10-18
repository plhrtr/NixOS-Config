{
  pkgs,
  ...
}:
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "hyprlang";
  };

  home = {
    file = {
      ".config/hypr" = {
        source = ./hypr;
        recursive = true;
        force = true;
      };
    };

    packages = with pkgs; [
      playerctl
      brightnessctl
      power-profiles-daemon
    ];
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct";
  };

  xdg.configFile."uwsm/env".text = ''
    QT_QPA_PLATFORM="wayland;xcb"
    QT_QPA_PLATFORMTHEME="qt6ct"
    QT_WAYLAND_DISABLE_WINDOWDECORATION=1
    QT_AUTO_SCREEN_SCALE_FACTOR=1
    MOZ_ENABLE_WAYLAND=1
    GDK_SCALE=1
  '';

}
