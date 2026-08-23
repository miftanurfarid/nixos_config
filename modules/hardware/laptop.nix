{ config, pkgs, ... }:

{
  # Laptop-specific settings
  services.thermald.enable = true;
  
  # TLP for power management
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      
      START_CHARGE_THRESH_BAT0 = 20;
      STOP_CHARGE_THRESH_BAT0 = 80;
    };
  };
  
  # Disable power-profiles-daemon (conflicts with TLP)
  services.power-profiles-daemon.enable = false;
  
  # Touchpad support
  services.libinput.enable = true;

  # fastfetch: system-info fetch tool (logo + specs) on every laptop.
  # Sits here so both laptop hosts (t480, padslim3) get it without duplication;
  # the t480-vm host does not import this module, so it stays VM-only-free.
  environment.systemPackages = with pkgs; [
    fastfetch
  ];
}
