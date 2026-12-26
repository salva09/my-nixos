{
  pkgs,
  ...
}:

{
  services.displayManager.cosmic-greeter.enable = true;
  services.desktopManager.cosmic.enable = true;

  services.power-profiles-daemon.enable = true;

  environment.sessionVariables.COSMIC_DATA_CONTROL_ENABLED = 1;

  environment.systemPackages = with pkgs; [
    adw-gtk3
    baobab
    nautilus
  ];

  fonts.packages = [ pkgs.nerd-fonts.fira-mono ];

  services.gnome.gcr-ssh-agent.enable = false;
  programs.gnome-disks.enable = true;
}
