{ pkgs, ... }:

{
  home.packages = with pkgs; [
    firefox
    google-chrome
    libreoffice-qt
  ];
}
