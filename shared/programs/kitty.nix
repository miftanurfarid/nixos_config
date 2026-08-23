{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    
    # Font configuration (size 10 to match the Konsole profile)
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 10;
    };
    
    # Theme file path (kitty loads .conf files from share/kitty/themes/)
    themeFile = "gruvbox-dark";
    
    settings = {
      # Window
      window_padding_width = 10;
      window_padding_height = 10;
      
      # Background
      background_opacity = "0.95";
      
      # Cursor
      cursor_shape = "beam";
      cursor_beam_thickness = "1.5";
      
      # Scrollback
      scrollback_lines = 10000;
      
      # Performance
      repaint_delay = 10;
      input_delay = 3;
      sync_to_monitor = "yes";
      
      # Tab bar
      tab_bar_edge = "top";
      tab_bar_style = "powerline";
      tab_powerline_style = "slanted";
      
      # Advanced
      shell = "${pkgs.zsh}/bin/zsh";
      editor = "nvim";
      # Use login shell to source zsh configuration
      shell_integration = "yes";
      
      # Disable confirmation on close
      confirm_os_window_close = 0;
      
      # URLs
      url_style = "curly";
      open_url_with = "default";
      
      # Bell
      enable_audio_bell = "no";
      visual_bell_duration = "0.0";
      
      # Clipboard
      copy_on_select = "yes";
    };
    
    # Keybindings
    keybindings = {
      # Tabs
      "ctrl+shift+t" = "new_tab";
      "ctrl+shift+q" = "close_tab";
      "ctrl+shift+right" = "next_tab";
      "ctrl+shift+left" = "previous_tab";
      
      # Windows/Splits
      "ctrl+shift+enter" = "new_window";
      "ctrl+shift+w" = "close_window";
      "ctrl+shift+]" = "next_window";
      "ctrl+shift+[" = "previous_window";
      
      # Font size
      "ctrl+shift+equal" = "change_font_size all +1.0";
      "ctrl+shift+minus" = "change_font_size all -1.0";
      "ctrl+shift+backspace" = "change_font_size all 0";
      
      # Layouts
      "ctrl+shift+l" = "next_layout";
      
      # Scrolling
      "ctrl+shift+up" = "scroll_line_up";
      "ctrl+shift+down" = "scroll_line_down";
      "ctrl+shift+page_up" = "scroll_page_up";
      "ctrl+shift+page_down" = "scroll_page_down";
      "ctrl+shift+home" = "scroll_home";
      "ctrl+shift+end" = "scroll_end";
    };
  };
}
