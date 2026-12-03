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
  ];

  # Enable desktop environment that you want
  # Best to just keep one to avoid conflicting config, themes, etc
  gnome.enable = false;
  kde.enable = false;
  hyprland.enable = true;
  sway.enable = false;
  umbriel.enable = false;
  cosmic.enable = false;
}
