# Gnome Desktop Environment
{
  config,
  lib,
  pkgs,
  ...
}:

{
  options = {
    gnome.enable = lib.mkEnableOption "enables Gnome DE";
  };

  config = lib.mkIf config.gnome.enable {
    services.displayManager.gdm.enable = true;

    # Disables the default Gnome packages, we install necessary manually
    services.gnome.core-apps.enable = false;
    services.gnome.core-developer-tools.enable = false;
    services.gnome.games.enable = false;
    services.desktopManager.gnome = {
      enable = true;
    };

    environment.gnome.excludePackages = with pkgs; [
      gnome-tour
    ];

    environment.systemPackages = with pkgs; [
      nautilus
      papers
      loupe

      hunspellDicts.en_US

      ptyxis

      # Themes the app titlebars
      qadwaitadecorations
      qadwaitadecorations-qt6
      # Themes the apps
      qgnomeplatform
      qgnomeplatform-qt6

      gnomeExtensions.appindicator
      gnomeExtensions.caffeine
      gnomeExtensions.tiling-assistant
      gnomeExtensions.vitals
      # gnomeExtensions.dash-to-panel
      gnomeExtensions.dash-to-dock
      gnomeExtensions.blur-my-shell
      # gnomeExtensions.just-perfection
      gnomeExtensions.user-themes
      gnome-tweaks
    ];

    qt = {
      enable = true;
      platformTheme = "gnome";
      style = "adwaita-dark";
    };

    # Security
    security.pam.services = {
      gdm.enableGnomeKeyring = true;
    };

    services.gnome.gnome-keyring.enable = true;
    services.gnome.gcr-ssh-agent.enable = false;

    # Input
    i18n = {
      inputMethod = {
        enable = true;
        type = "ibus";
        ibus.engines = with pkgs.ibus-engines; [
          libpinyin
        ];
      };
    };

  };
}
