{
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    ghostty
    zed-editor
    nixfmt
    nixd
    nil
    gh
  ];
}
