# Cosmic Desktop Environment
{
  config,
  lib,
  pkgs,
  ...
}:

{
  options = {
    cosmic.enable = lib.mkEnableOption "enables cosmic DE";
  };

  config = lib.mkIf config.cosmic.enable {

    # Enable the COSMIC login manager
    services.displayManager.cosmic-greeter.enable = true;

    # Enable the COSMIC desktop environment
    services.desktopManager.cosmic.enable = true;

    services.system76-scheduler.enable = true;

    environment.systemPackages = with pkgs; [
    ];

  };
}
