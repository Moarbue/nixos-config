# Call of Duty 4 (2007) without Steam, on a pinned 1.7 install.
# Runs through umu-launcher + Proton-GE from nixpkgs. Steam can't touch this copy.
# The install location is per host: my.cod4.gameDir.
{
  config,
  lib,
  pkgs,
  ...
}:

let
  prefix = "${config.xdg.dataHome}/wineprefixes/cod4";
in
{
  home.packages = [
    pkgs.umu-launcher
    (pkgs.writeShellApplication {
      name = "cod4";
      runtimeInputs = [ pkgs.umu-launcher ];
      text = ''
        export WINEPREFIX="${prefix}"
        export GAMEID="umu-7940"
        export STORE="none"
        export PROTONPATH="${pkgs.proton-ge-bin.steamcompattool}"

        mkdir -p "$WINEPREFIX"
        cd ${lib.escapeShellArg config.my.cod4.gameDir}
        exec umu-run iw3mp.exe "$@"
      '';
    })
  ];

  xdg.desktopEntries.cod4 = {
    name = "Call of Duty 4: Multiplayer";
    genericName = "Game";
    exec = "cod4";
    icon = "${./../assets/cod4.png}";
    categories = [ "Game" ];
    terminal = false;
  };
}
