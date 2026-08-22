{ pkgs, ... }:

{
  home.packages = with pkgs; [
    google-chrome
    libreoffice-qt
  ];
}
