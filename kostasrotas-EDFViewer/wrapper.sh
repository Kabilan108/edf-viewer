#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"

exec nix run --impure --expr '(import <nixpkgs> {}).buildFHSEnv {
  name = "edfviewer-fhs";
  targetPkgs = pkgs: with pkgs; [
    glib libGL
    xorg.libX11 xorg.libxcb xorg.libXi xorg.libXrender xorg.libXfixes
    xorg.libXext xorg.libXcursor xorg.libXrandr xorg.libXinerama
    xorg.libSM xorg.libICE xorg.libXt
    xorg.xcbutil xorg.xcbutilimage xorg.xcbutilkeysyms
    xorg.xcbutilrenderutil xorg.xcbutilwm
    xkeyboard_config harfbuzz freetype fontconfig
    dbus libxkbcommon zlib libgpg-error
  ];
  runScript = "env QT_QPA_PLATFORM=xcb QT_XKB_CONFIG_ROOT=/usr/share/X11/xkb '"$HERE"'/EDFViewer";
}' -- "$@"
