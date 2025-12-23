{ config, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  # Bootloader.
#  boot.loader.systemd-boot.enable = true;
 # boot.loader.efi.canTouchEfiVariables = true;
   boot.loader = {
       efi = {
           canTouchEfiVariables = true;
        };
        grub = {
          enable = true;
            efiSupport = true;
            device = "nodev";
         };
       };

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nahian"; 
   
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Dhaka";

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

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

   services.displayManager.ly.enable = true;

  users.users.nahian = {
    isNormalUser = true;
    description = "nahian";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [  



];
  };

  nixpkgs.config.allowUnfree = true;


  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  hardware.pulseaudio.enable = false;


powerManagement.enable = true;     # enables basic suspend/hibernate
services.thermald.enable = true;   # Intel thermal & power control


  # Optionally enforce low governor at early boot
  powerManagement.cpuFreqGovernor = "powersave";


 services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
      CPU_MIN_PERF_ON_AC = 0;
      CPU_MAX_PERF_ON_AC = 100;
      CPU_MIN_PERF_ON_BAT = 0;
      CPU_MAX_PERF_ON_BAT = 20;
      # Optional battery health thresholds:
      START_CHARGE_THRESH_BAT0 = 40;
      STOP_CHARGE_THRESH_BAT0 = 80;
    };
  };

 powerManagement.powertop.enable = true;

boot.kernelParams = [
  "intel_pstate=no_turbo"       # Disable Intel Turbo
  "pcie_aspm=force"             # Force PCIe Active State Power Management
  "processor.max_cstate=5"      # Allow deep CPU idle states (can be higher)
];



  environment.systemPackages = with pkgs; [
    neovim
    wget
    curl
    git
    fastfetch
    foot
    vlc
    fuzzel
    google-chrome    
    wireplumber
    powertop
    tlp
    brightnessctl    
    usbutils
    android-tools










  ];


   programs.niri.enable = true;





  system.stateVersion = "25.11"; 

}
