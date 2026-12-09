# PLECS Standalone (Plexim). Proprietary and downloaded manually, so Nix does
# not install it: extract the tarball to ~/.local/opt/plecs and this module
# only provides an FHS environment to run it in.
{ config, pkgs, ... }:

let
  dir = "${config.home.homeDirectory}/.local/opt/plecs";

  # `plecs-fhs` alone gives a shell inside the FHS env (handy for debugging).
  fhs = pkgs.buildFHSEnv {
    name = "plecs-fhs";
    targetPkgs =
      pkgs: with pkgs; [
        stdenv.cc.cc.lib
        zlib
        glib
        dbus
        fontconfig
        freetype
        krb5
        libGL
        libglvnd
        libdrm
        libxkbcommon
        libx11
        libxcb
        libxext
        libxrender
        libxi
        libxcursor
        libxrandr
        libxfixes
        libxcb-util
        libxcb-image
        libxcb-keysyms
        libxcb-render-util
        libxcb-wm
        libxcb-cursor
        ncurses5 # PLECS needs libncurses5
        pcre2
        wayland
      ];
    runScript = "bash";
  };
in
{
  home.packages = [
    fhs
    (pkgs.writeShellApplication {
      name = "plecs";
      runtimeInputs = [ fhs ];
      text = ''
        if [ ! -x "${dir}/PLECS" ]; then
          echo "PLECS not found in ${dir}" >&2
          exit 1
        fi
        # The bundled Qt doesn't have the Adwaita Qt theme/style from theme.nix.
        unset QT_QPA_PLATFORMTHEME QT_STYLE_OVERRIDE
        exec plecs-fhs -c 'exec "${dir}/PLECS"'
      '';
    })
  ];

  xdg.desktopEntries.plecs = {
    name = "PLECS";
    genericName = "Circuit Simulator";
    exec = "plecs";
    categories = [
      "Education"
      "Science"
      "Engineering"
    ];
    terminal = false;
  };
}
