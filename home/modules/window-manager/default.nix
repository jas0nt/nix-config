{
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    inputs.niri.homeModules.niri
    ./waybar.nix
    ./mako.nix
    ./hyprlock.nix
    ./wlogout.nix
  ];

  gtk = {
    enable = true;
  };

  home.packages = with pkgs; [
    xwayland-satellite
    calcure
    wl-clipboard
    wev
  ];

  programs.niri = {
    enable = true;
    package = pkgs.niri;
    config = builtins.readFile ./config/config.kdl;
  };

}
