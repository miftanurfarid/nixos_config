# Aggregate local packages. Each entry is built with callPackage against the
# *same pinned nixpkgs* as the rest of the system (callers pass the legacy
# package set). Example: localPkgs."9router" is the 9Router prebuilt-server
# wrapper.
{ pkgs }:

{
  "9router" = pkgs.callPackage ./9router { nodejs = pkgs.nodejs_24; };
}
