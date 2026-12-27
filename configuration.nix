{
  pkgs,
  lib,
  ...
}:

{
  imports =
    builtins.filter (lib.hasSuffix ".nix") (lib.filesystem.listFilesRecursive ./modules/system)
    ++ [
      ./hardware-configuration.nix

      ./packages/appimage.nix
      ./packages/docker.nix
      ./packages/krita.nix
      ./packages/logseq.nix
      ./packages/mpv.nix
      ./packages/niri.nix
      ./packages/openrgb.nix
      ./packages/wootility.nix
      ./packages/zsh.nix
    ];

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.displayManager = {
    sddm.enable = true;
    defaultSession = "niri";
  };

  users.users.wiqht = {
    isNormalUser = true;
    description = "wiqht";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
  };

  system.stateVersion = "25.11";
}
