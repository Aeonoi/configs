# umbriel with Noctalia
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
    umbriel.enable = lib.mkEnableOption "enables umbriel";
  };

  config = lib.mkIf config.umbriel.enable {
    programs.noctalia.enable = true;
    programs.umbriel.portalPackage = pkgs.xdg-desktop-portal-umbriel;
    services.displayManager.noctalia-greeter.enable = true;

    programs.umbriel = {
      enable = true;
    };

  };
}
