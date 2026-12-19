# Desktop-specific configuration (stationary machines)
{ config, pkgs, ... }:

{
  imports = [
    ./gnome.nix
    ./kde.nix
    ./hyprland.nix
    ./sway.nix
    ./umbriel.nix
    ./cosmic.nix
    # ./wm.nix
  ];

  # Enable desktop environment that you want
  # Best to just keep one to avoid conflicting config, themes, etc
  # If using a tiling window manager, import wm.nix
  gnome.enable = true;
  kde.enable = false;

  hyprland.enable = false;
  sway.enable = false;
  umbriel.enable = false;

  cosmic.enable = false;
}
