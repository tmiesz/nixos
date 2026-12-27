{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.netflix
  ];
}
