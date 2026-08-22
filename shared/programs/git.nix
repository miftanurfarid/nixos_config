{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user.name = "miftanurfarid";
      user.email = "miftanurfarid@gmail.com";
      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };
}
