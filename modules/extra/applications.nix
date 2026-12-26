{
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    mission-center
    ghostty
    zed-editor
    nixfmt
    nixd
    nil
    gh
  ];
}
