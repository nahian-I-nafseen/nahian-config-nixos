{ config, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nahian"; # Define your hostname.
  
  networking.networkmanager.enable = true; #network manager

  # Set your time zone.
  time.timeZone = "Asia/Dhaka";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "bn_BD";
    LC_IDENTIFICATION = "bn_BD";
    LC_MEASUREMENT = "bn_BD";
    LC_MONETARY = "bn_BD";
    LC_NAME = "bn_BD";
    LC_NUMERIC = "bn_BD";
    LC_PAPER = "bn_BD";
    LC_TELEPHONE = "bn_BD";
    LC_TIME = "bn_BD";
  };

  services.xserver.windowManager.dwm = {
    enable = true;
    package = pkgs.dwm.overrideAttrs {
      src = ./config/dwm;
  };
  };


  #X11
   services.xserver = {
       enable = true;
       autoRepeatDelay = 200;
       autoRepeatInterval = 35;
       libinput = {
         enable = true;
	 };
       displayManager = {
       startx.enable = true;
       };
    };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.nahian = {
    isNormalUser = true;
    description = "nahian";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # Enable automatic login for the user.
  services.getty.autologinUser = "nahian";

  #  unfree
  nixpkgs.config.allowUnfree = true;

  #install software here
  environment.systemPackages = with pkgs; [
    git
    neovim 
    wget
    curl
    fastfetch
    google-chrome
    st
    dmenu
    vscode






  ];

   fonts.packages = with pkgs; [
     nerd-fonts.jetbrains-mono
  ];





  # zram
  zramSwap.enable = true;

  # swapfile
  swapDevices = [
    {
      device = "/swapfile";  # <-- use `device` instead of `file`
      size = 9415;            # size in MB
    }
  ];




nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "25.05"; 

}
