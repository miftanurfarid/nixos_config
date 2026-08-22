{ config, pkgs, ... }:

{
  # Enable Zsh system-wide (required when setting user shell to zsh)
  programs.zsh.enable = true;
  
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
    
    # Multi-line prompt: directory on top, prompt below
    initExtra = ''
      # Custom prompt with directory above
      setopt PROMPT_SUBST
      
      # Function to show current directory
      precmd() {
        print -P "%F{cyan}%~%f"
      }
      
      # Simple prompt on next line
      PROMPT='%F{green}➜%f  '
      
      # Right prompt (optional - can show git branch)
      # RPROMPT='%F{yellow}$(git_prompt_info)%f'
    '';
  };
}

