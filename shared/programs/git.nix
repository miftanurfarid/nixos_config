{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Your Name";
      user.email = "your.email@example.com";
      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };
}
