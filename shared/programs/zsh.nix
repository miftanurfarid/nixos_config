{ config, pkgs, ... }:

{
  # Zsh configuration for home-manager
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    
    shellAliases = {
      ll = "ls -la";
      update = "sudo nixos-rebuild switch --flake .";
    };
    
    oh-my-zsh = {
      enable = true;
      # Spaceship prompt (github.com/spaceship-prompt/spaceship-prompt) shows
      # the git branch and much more out of the box. It is provided by
      # pkgs.spaceship-prompt, exposed to oh-my-zsh via customPkgs.
      theme = "spaceship";
      custom = "${pkgs.spaceship-prompt}/share/zsh";
      plugins = [ "git" "sudo" "colored-man-pages" ];
    };

    # Spaceship manages the whole prompt (including the git branch) itself,
    # so we must NOT override PROMPT/RPROMPT here.
    initContent = ''
      # Tune a couple of spaceship sections to taste (optional).
      SPACESHIP_PROMPT_ADD_NEWLINE="true"
      SPACESHIP_GIT_BRANCH_SHOW="true"
    '';
  };
}

