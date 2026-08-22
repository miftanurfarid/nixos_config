{ config, pkgs, ... }:

{
  # Set neovim as default editor system-wide
  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    SUDO_EDITOR = "nvim";
  };
}
