let
  username = "jasontao";
in
{
  system = "x86_64-darwin";
  is-linux = false;
  is-darwin = true;
  uid = 501;
  stateVersion = "26.05";
  inherit username;
  home = "/Users/${username}";
  terminal = "kitty";
  font = "Maple Mono NF";
  font-cn = "Maple Mono CN";
  font-code = "Maple Mono NF";
  editor = "vim";
  browser = "firefox";
}
