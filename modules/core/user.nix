{
  pkgs,
  ...
}:

let
  username = "salva";
in
{
  programs.fish.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    description = "Salva";
    hashedPassword = "$y$j9T$6OkXEdC.0DHcfOHn7gouE1$8xxgexZ8DsZaQyT6knFQhPZXWH654ltVEIq.dKIo8W7";
    extraGroups = [
      "networkmanager"
      "wheel"
      "gamemode"
      "i2c"
    ];
    shell = pkgs.fish;
  };

  environment.systemPackages = with pkgs; [
    fishPlugins.tide
  ];
}
