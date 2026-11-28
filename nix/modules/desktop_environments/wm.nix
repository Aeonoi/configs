# Hyprland with Noctalia
{
  config,
  lib,
  pkgs,
  ...
}:
{
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    BROWSER = "firefox";
    XCURSOR_SIZE = "48";
    GDK_BACKEND = "wayland,x11";
    QT_AUTO_SCREEN_SCALE_FACTOR = "1";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    XWAYLAND_DPI = "192";
  };

  environment.systemPackages = with pkgs; [
    ranger
    alacritty
    zathura
    imv
    poppler-utils
    wl-clipboard-rs
    gnome-keyring
  ];

  services.gnome.gnome-keyring.enable = true;

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
  };

  security.polkit.enable = true;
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
}
