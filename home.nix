{ config, pkgs, lib, ... }:

{
  home.username = "nahian";
  home.homeDirectory = "/home/nahian";
  home.stateVersion = "25.05";

  programs.git.enable = true;

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo I use nixos, btw";
    };
  };

  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
  };

  # =====================
  # AstroNvim Setup
  # =====================
  home.activation.createAstroNvim = lib.hm.dag.entryAfter ["writeBoundary"] ''
    rm -rf $HOME/.config/nvim
    export PATH=${pkgs.git}/bin:$PATH
    git clone https://github.com/AstroNvim/template.git -b main $HOME/.config/nvim || exit 1
  '';

  # =====================
  # Useful Packages
  # =====================
  home.packages = with pkgs; [
    git
    ripgrep
    fd
    nodejs
    yarn
    python310
    lazygit
    bottom
  ];
}

