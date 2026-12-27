{ pkgs, ... }:

{
  programs = {
    appimage = {
      enable = true;
      binfmt = true;
    };
  };

  environment.systemPackages = [
    pkgs.python3
  ];
}
