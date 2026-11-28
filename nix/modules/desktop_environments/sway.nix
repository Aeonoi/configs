# Sway with Noctalia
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
    sway.enable = lib.mkEnableOption "enables sway";
  };

  config = lib.mkIf config.sway.enable {
    programs.noctalia.enable = true;
    services.displayManager.noctalia-greeter.enable = true;

    programs.sway = {
      enable = true;
      extraOptions = [
        "--unsupported-gpu"
      ];
    };

    environment.systemPackages = with pkgs; [
      j4-dmenu-desktop
    ];

    # Screen sharing
    xdg.portal = {
      enable = true;
      config = {
        common = {
          default = "wlr";
        };
      };
      wlr.enable = true;
      wlr.settings.screencast = {
        chooser_type = "simple";
        chooser_cmd = "${pkgs.slurp}/bin/slurp -f 'Monitor: %o' -or";
      };
    };

  };
}
