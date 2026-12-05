{ config, pkgs, ... }:

let
  unstable = import <unstable> { };
in
{
  home.packages = [
    pkgs.vlc
    pkgs.yt-dlp
    pkgs.simplescreenrecorder
    pkgs.gromit-mpx
    pkgs.feh
    pkgs.unrar
    pkgs.unzip
    pkgs.zip
    pkgs.ghostscript
    pkgs.poppler-utils
    pkgs.evince
    pkgs.xdotool
    unstable.handy
  ];

  programs.mpv = {
    enable = true;
    config = {
      keep-open = "yes";
      force-window = "yes";
      volume-max = 300;
      screenshot-dir = "~/scratch";
    };
  };
}
