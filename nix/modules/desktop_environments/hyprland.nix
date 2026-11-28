# Hyprland with Noctalia
{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./wm.nix
  ];

  options = {
    hyprland.enable = lib.mkEnableOption "enables Hyprland";
  };

  config = lib.mkIf config.hyprland.enable {
    programs.noctalia.enable = true;
    programs.hyprland.portalPackage = pkgs.xdg-desktop-portal-hyprland;
    services.displayManager.noctalia-greeter.enable = true;

    programs.hyprland = {
      enable = true;
    };
  };
}
