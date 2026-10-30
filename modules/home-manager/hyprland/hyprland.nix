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
    ];
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk";
  };

  xdg.configFile."uwsm/env".text = ''
    # System / Desktop Integration
    XDG_CURRENT_DESKTOP=Hyprland
    XDG_SESSION_TYPE=wayland
    XDG_SESSION_DESKTOP=Hyprland

    # Toolkits
    QT_QPA_PLATFORM="wayland;xcb"
    QT_QPA_PLATFORMTHEME=qt6ct
    QT_WAYLAND_DISABLE_WINDOWDECORATION=1
    QT_AUTO_SCREEN_SCALE_FACTOR=1

    GDK_BACKEND="wayland,x11,*"
    CLUTTER_BACKEND=wayland
    SDL_VIDEODRIVER=wayland

    # Applications (Firefox & Electron)
    MOZ_ENABLE_WAYLAND=1
    NIXOS_OZONE_WL=1

    # Scaling
    GDK_SCALE=1
  '';
}
