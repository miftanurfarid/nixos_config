{ config, pkgs, ... }:

{
  # Neovim program configuration
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };
}
