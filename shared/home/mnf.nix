{ pkgs, ... }:

{
  # Apps specific to the mnf machines (t480 + t480-vm).
  # These are the dev/testing extras NOT needed on the casual padslim3.
  imports = [
    ../../shared/programs/kitty.nix
    ../../shared/programs/hermes-agent.nix
  ];

  # Copy custom kitty theme (referenced by shared/programs/kitty.nix)
  home.file = {
    ".config/kitty/gruvbox-dark.conf".source = ../../shared/programs/gruvbox-dark.conf;
  };
}
