# Sway with Noctalia
{
  config,
  lib,
  pkgs,
  ...
}:

{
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
      ranger
      alacritty
      zathura
      imv
      poppler-utils
    ];

    security.polkit.enable = true;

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

    xdg.mime = {
      enable = true;
      defaultApplications = {
        "application/pdf" = [ "org.pwmt.zathura.desktop" ];
        "application/xps" = [ "org.pwmt.zathura.desktop" ];
        "application/vnd.ms-xpsdocument" = [ "org.pwmt.zathura.desktop" ];
        "image/gif" = [ "imv.desktop" ];
        "image/jpeg" = [ "imv.desktop" ];
        "image/jpg" = [ "imv.desktop" ];
        "image/png" = [ "imv.desktop" ];
        "x-scheme-handler/http" = [ "firefox.desktop" ];
        "x-scheme-handler/https" = [ "firefox.desktop" ];
        "text/html" = [ "firefox.desktop" ];
        "text/plain" = [ "nvim.desktop" ];
      };
    };

    home-manager.users."flover" =
      { config, pkgs, ... }:
      {
        programs.noctalia = {
          enable = true;
          settings = {
            shell = {
              # font = "JetBrains Nerd Font Mono";
              polkit_agent = true;
            };
            location = {
              auto_locate = false;
              custom_schedule = true;
              sunset = "18:00";
              sunrise = "08:00";
            };
            nightlight = {
              enabled = true;
              temperature_day = 6500;
              temperature_night = 3500;
            };
            bar.default = {
              position = "bottom";
              start = [
                "launcher"
                "wallpaper"
                "workspaces"
              ];
              center = [
                "control-center"
                "clock"
                "media"
              ];
              end = [
                "tray"
                "notifications"
                "network"
                "bluetooth"
                "volume"
                "brightness"
                "battery"
                "session"
              ];
            };
          };
        };

        home.stateVersion = "26.05";
      };

  };
}
