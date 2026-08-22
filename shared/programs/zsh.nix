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
      theme = "robbyrussell";
      plugins = [ "git" "sudo" ];
    };
    
    # Multi-line prompt: directory on top, prompt below, git branch on right.
    # initExtra is appended to .zshrc (after oh-my-zsh is sourced), so the
    # git_prompt_info function from the git plugin is available here.
    initExtra = ''
      # Custom prompt with directory above
      setopt PROMPT_SUBST

      # Function to show current directory on its own line
      precmd() {
        print -P "%F{cyan}%~%f"
      }

      # Simple prompt on the next line
      PROMPT='%F{green}➜%f  '

      # Right prompt shows the active git branch (oh-my-zsh git plugin)
      RPROMPT='%F{yellow}$(git_prompt_info)%f'

      # Git prompt styling (oh-my-zsh git plugin)
      ZSH_THEME_GIT_PROMPT_PREFIX="%F{yellow}("
      ZSH_THEME_GIT_PROMPT_SUFFIX=")%f"
      ZSH_THEME_GIT_PROMPT_CLEAN=""
      ZSH_THEME_GIT_PROMPT_DIRTY="%F{red}*%f"
    '';
  };
}

