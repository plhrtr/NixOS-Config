{ pkgs, inputs, ... }: {
  programs.vicinae = {
    enable = true;
    systemd = {
      enable = true;
      autoStart = true;
      environment = {
        USE_LAYER_SHELL = 1;
        NIXOS_OZONE_WL = 1;
      };
    };
    settings = {
      pop_to_root_on_close = true;
      search_files_in_root = true;
      favicon_service = "twenty";
      layer_shell = {
        enabled = true;
        keyboard_interactivity = "exclusive";
        layer = "top";
      };
      theme = {
        light = {
          name = "material";
          icon_theme = "Adwaita";
        };
        dark = {
          name = "material";
          icon_theme = "Adwaita";
        };
      };
      extensions = with inputs.vicinae-extensions.packages.${pkgs.stdenv.hostPlatform.system}; [
        pulseaudio
        hyprland-monitors
        nix
        wifi-commander
      ];

      providers = {
        "@marcjulian/store.raycast.obsidian" = {
          preferences = {
            configFileName = ".obsidian";
            vaultPath = "/home/paul/Documents/Notizen\n";
          };
        };
        "clipboard" = {
          preferences = {
            encryption = true;
            eraseOnStartup = true;
            ignorePasswords = true;
            monitoring = true;
          };
        };
      };
    };
  };

}
