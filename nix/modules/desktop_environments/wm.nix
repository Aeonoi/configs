# Configurations that is great for tiling window managers
{
  config,
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    nautilus
    kitty
    imv
    vlc
    zathura
    poppler-utils
    wl-clipboard-rs
    gnome-keyring

    brightnessctl
    playerctl
    dhcpcd
    iw
    wl-mirror
    libinput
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
