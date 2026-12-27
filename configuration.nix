{
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix

    ./system/audio.nix
    ./system/boot.nix
    ./system/fonts.nix
    ./system/gaming.nix
    ./system/graphics.nix
    ./system/system.nix
    ./system/udev-rules.nix

    ./packages/appimage.nix
    ./packages/docker.nix
    ./packages/krita.nix
    ./packages/logseq.nix
    ./packages/mpv.nix
    ./packages/niri.nix
    ./packages/openrgb.nix
    ./packages/spotify.nix
    ./packages/wootility.nix
    ./packages/zed-editor.nix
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
