{ pkgs, ... }:
{

  home.packages = with pkgs; [
    # Gnome suite
    gnome-clocks
    nautilus
    loupe
    papers
    gnome-music
    showtime
    sushi
    file-roller
    warp

    # Misc
    steam-run # Run apps in the steam FHS environment

    # Apps
    spotify
    nextcloud-client
    inkscape
    gimp
    darktable
    obsidian
    chromium
    thunderbird
    discord
    valent
    zotero
    remmina
  ];
}
