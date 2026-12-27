{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wootility
  ];
}
