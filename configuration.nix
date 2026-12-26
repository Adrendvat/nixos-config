# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 0;

  networking.hostName = "nacht"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Los_Angeles";

  #enable hardware acceleration
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
    extraPackages32 = with pkgs.pkgsi686Linux; [
      intel-media-driver
    ];
  };
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  };

  # Enable the X11 windowing system.
  services.xserver = {
  enable = true;
  windowManager.i3.enable = true;
  displayManager.sessionCommands = ''
    xwallpaper --zoom ~/Downloads/nixosGruvboxWallpaper.jpg
  '';
  excludePackages = [ pkgs.xterm ];
  };
  programs.i3lock.enable = true;
  services.picom.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Allow poweralertd to get battery info
  services.upower.enable = true;
  # Enable battery optimization
  services.power-profiles-daemon.enable = false;
  powerManagement.enable = true;
  services.tlp = {
    enable = true;
    pd.enable = true;
  };

  # Enable pipewire for sound
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  hardware.bluetooth = {
   enable = true;
   powerOnBoot = true;
  };
  services.blueman.enable = true;


  users.groups.keyboard = {};
  users.users.ausr = {
    shell = pkgs.zsh;
    isNormalUser = true;
    extraGroups = [ "wheel" "keyboard" ];
    packages = with pkgs; [
      tree
    ];
  };

  # Allow keyboards to be configured through a web browser
  services.udev.extraRules = ''
    
    # Allow tk75 keyboard web configuration 
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="504e", GROUP="keyboard" 
    
    # Allow ace75 keyboard web configuration
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3837", ATTRS{idProduct}=="303c", GROUP="keyboard"

    # Allow agar keyboard web configuration
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="9d5b", ATTRS{idProduct}=="2502", GROUP="keyboard"
   '';

  # Allow machine to show up in localsend for other people
  networking.firewall.allowedTCPPorts = [ 53317 ];
  networking.firewall.allowedUDPPorts = [ 53317 ];

  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    vim
    wget
    tmux
    neovim
    ghostty
    pwvucontrol
    wireplumber
    xss-lock
    git
    lazygit
    brightnessctl
    xwallpaper
    vagrant
    xclip
    rofi
    fzf
    fastfetch
    bat
    bottom
    flameshot
    nsxiv
    autotiling-rs
    imagemagick
    polybar
    _7zz
    ripgrep
    file-roller
    pamixer
    chromium
    obsidian
    prismlauncher
    papirus-icon-theme
    lutris
    mangohud
    wineWow64Packages.stable
    winetricks
    mpv
    localsend
    qalculate-qt
    python3
    (retroarch.withCores (cores: with cores; [
      melonds
      gambatte
      mgba
      dolphin
      mesen
      parallel-n64
      snes9x
      flycast
      genesis-plus-gx
      pcsx_rearmed
      ppsspp
      fbneo
    ]))
    shattered-pixel-dungeon
    heroic
    anki
  ];

  #programs.obs-studio.enable = true;
  programs.obs-studio.enable = false;

  services.tailscale.enable = true;

  #enables notification daemon
  services.dunst.enable = true;

  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "ausr" ];

  programs = {
    steam.enable = true;
    firefox.enable = true;
    zsh.enable = true;

    # Enable thunar file browser
    thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
      ];
    };
    xfconf.enable = true;
    dconf.enable = true;
  };

  services = {
    gvfs.enable = true;
    tumbler.enable = true; #enables thumbnails in thunar
  };

  fonts.packages = with pkgs; [
    nerd-fonts.hack
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.05";
}
