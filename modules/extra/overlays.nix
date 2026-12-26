{
  config,
  lib,
  ...
}:

let
  cosmicCfg = config.overlays.cosmic;
in
{
  options.overlays = {
    cosmic = {
      enable = lib.mkEnableOption "the latest COSMIC packages overlay";
    };
  };

  config = lib.mkMerge [
    (lib.mkIf cosmicCfg.enable {
      nixpkgs.overlays = [
        (
          final: prev:
          let
            src = prev.fetchFromGitHub {
              owner = "thefossguy";
              repo = "nixpkgs";
              rev = "3aaa60d7ee8dfdf219b7ea93077b17af119868bb";
              hash = "sha256-6kEj+YQCtWEXsX5cffxTjWiqm/DRfTVCkGUqiEd6Mwk=";
            };

            byName = name: "${src}/pkgs/by-name/${builtins.substring 0 2 name}/${name}/package.nix";

            pkgNames = [
              "cosmic-applets"
              "cosmic-app-library"
              "cosmic-bg"
              "cosmic-comp"
              "cosmic-edit"
              "cosmic-files"
              "cosmic-greeter"
              "cosmic-icons"
              "cosmic-idle"
              "cosmic-initial-setup"
              "cosmic-launcher"
              "cosmic-notifications"
              "cosmic-osd"
              "cosmic-panel"
              "cosmic-player"
              "cosmic-randr"
              "cosmic-screenshot"
              "cosmic-session"
              "cosmic-settings"
              "cosmic-settings-daemon"
              "cosmic-store"
              "cosmic-term"
              "cosmic-wallpapers"
              "cosmic-workspaces-epoch"
              "xdg-desktop-portal-cosmic"
              "cosmic-protocols"
              "cosmic-monitor"
            ];
          in
          prev.lib.genAttrs pkgNames (
            name:
            (final.callPackage (byName name) { }).overrideAttrs (_: {
              doCheck = false;
            })
          )
        )
      ];
    })
  ];
}
