{ config, pkgs, ... }:

{
  # Graphics drivers
  hardware.graphics.enable = true;
  
  # Intel
  # hardware.graphics.extraPackages = with pkgs; [ intel-media-driver ];
  
  # NVIDIA
  # services.xserver.videoDrivers = [ "nvidia" ];
  # hardware.nvidia.modesetting.enable = true;
  
  # AMD
  # services.xserver.videoDrivers = [ "amdgpu" ];
}
