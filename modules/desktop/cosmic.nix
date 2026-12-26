{
  pkgs,
  ...
}:

{
  services.displayManager.cosmic-greeter.enable = true;
  services.desktopManager.cosmic.enable = true;

  services.system76-scheduler.enable = true;
  hardware.system76.power-daemon.enable = true;

  environment.sessionVariables.COSMIC_DATA_CONTROL_ENABLED = 1;

  services.power-profiles-daemon.enable = false;

  environment.systemPackages = with pkgs; [
    adw-gtk3
    loupe
    baobab
    nautilus
  ];

  services.gnome.gcr-ssh-agent.enable = false;
  programs.gnome-disks.enable = true;

  fonts.packages = with pkgs; [
    rubik
    nerd-fonts.noto
  ];
}
