{
  imports = [
    ./home/direnv.nix
    ./home/foot.nix
    ./home/git.nix
    ./home/neovim.nix
    ./home/niri.nix
    ./home/nix-your-shell.nix
    ./home/ssh.nix
    ./home/starship.nix
    ./home/tmux.nix
    ./home/zed-editor.nix
    ./home/zoxide.nix
    ./home/zsh.nix
  ];

  home.username = "wiqht";
  home.homeDirectory = "/home/wiqht";

  home.stateVersion = "25.11";

  services.home-manager.autoUpgrade = {
    enable = true;
    useFlake = true;
    flakeDir = "/home/wiqht/nixos";

    frequency = "weekly";

    preSwitchCommands = [
      "nix flake update"
    ];
  };
}
