# /etc/nixos/configuration.nix

{ config, pkgs, lib, ... }:

let
  # Import Luciole from unstable
  unstable = import <nixos-unstable> {
    inherit (pkgs) system;
  };
in
{
  # --------------------------------------------------
  # Imports
  # --------------------------------------------------

  imports = [
    ./hardware-configuration.nix
  ];


  # --------------------------------------------------
  # Bootloader
  # --------------------------------------------------

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;


  # --------------------------------------------------
  # System
  # --------------------------------------------------


  networking.hostName = "Minerva";
  networking.networkmanager.enable = true;
  networking.firewall.enable = true;

  services.gvfs.enable = true;

  services.flatpak.enable = true;

  time.timeZone = "Africa/Casablanca";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };


  programs.wireshark = {
  enable = true;
  package = pkgs.wireshark;
  };


  # --------------------------------------------------
  # Fonts
  # --------------------------------------------------

  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      inter
      noto-fonts
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [ "JetBrainsMono Nerd Font" "Noto Sans Mono" ];
        sansSerif = [ "Inter" "Noto Sans" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };

  # --------------------------------------------------
  # Virtualisation
  # --------------------------------------------------

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;


  # --------------------------------------------------
  # User
  # --------------------------------------------------

  users.users.aymane = {
    isNormalUser = true;
    description = "aymane";

    extraGroups = [
      "wheel"
      "networkmanager"
      "libvirtd"
      "wireshark"
    ];

    shell = pkgs.zsh;
  };

  # --------------------------------------------------
  # Git
  # --------------------------------------------------

  programs.git = {
  enable = true;
  config = {
    user.name = "aymane";
    user.email = "aaymane@proton.me";
    init.defaultBranch = "main";
    url."git@github.com:".pushInsteadOf = "https://github.com/";
  };
};

  programs.ssh.startAgent = true;


  # --------------------------------------------------
  # Hyprland
  # --------------------------------------------------

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };


  # --------------------------------------------------
  # Display Manager: Noctalia Greeter (Stable)
  # --------------------------------------------------

  services.displayManager.noctalia-greeter = {
    enable = true;

    settings = {
      keyboard.layout = "us";
      cursor.size = 24;
    };

    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };
  };


  # --------------------------------------------------
  # Wayland Portals
  # --------------------------------------------------

  xdg.portal = {
    enable = true;

    extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
      pkgs.xdg-desktop-portal-gtk
    ];
  };


  # --------------------------------------------------
  # Desktop Integration
  # --------------------------------------------------

  programs.dconf.enable = true;
  security.polkit.enable = true;

  xdg.sounds.enable = true;


  # --------------------------------------------------
  # Applications and Packages
  # --------------------------------------------------

  environment.systemPackages = with pkgs; [

    # Noctalia
    noctalia

    # Terminal and editor
    zsh
    foot
    helix

    # Qt configuration
    qt6Packages.qt6ct

    # Hyprland utilities
    hyprlock
    hypridle
    hyprpicker
    hyprpolkitagent

    # Clipboard
    wl-clipboard
    cliphist

    # Screenshots
    grim
    slurp
    satty

    # Audio and media
    pavucontrol
    playerctl

    # Brightness
    brightnessctl

    # General utilities
    git
    wget
    curl
    unzip
    file
    jq
    fastfetch
    bibata-cursors

    # Applications
    spotify
    eog
    evince
    obs-studio
    apktool
    jadx
    zapzap
    gnome-system-monitor
    localsend
    mpv
    zoom-us
    android-tools
    xwayland-satellite
    gnome-calculator
    qbittorrent
    vesktop
    obsidian
    gnome-text-editor
    veracrypt
    postman
    android-studio
    yazi
    cava
    lazygit
    glow
    onlyoffice-desktopeditors
    keepassxc
    btop
    brave-origin
    mullvad-browser
    godot
    tldr
    (fortune.override { withOffensive = true; })
    proton-vpn
    cowsay
    python3
    tetris
    eza
    uv
    burpsuite
    tree
    stow
    frida-tools
    pipes-rs
    (cutter.withPlugins ( plugins: [plugins.rz-ghidra] ))
    blender

    # Luciole (Unstable)
    unstable.luciole

    # Icons
    adwaita-icon-theme
    hicolor-icon-theme

    # Theming
    adw-gtk3
    nwg-look
  ];


  # --------------------------------------------------
  # Graphics
  # --------------------------------------------------

  hardware.graphics.enable = true;


  # --------------------------------------------------
  # GTK / GNOME Appearance
  # --------------------------------------------------

  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
        gtk-theme = "adw-gtk3-dark";
        cursor-theme = "Bibata-Modern-Ice";
        cursor-size = lib.gvariant.mkInt32 24;
      };
    }
  ];


  # --------------------------------------------------
  # Session Variables
  # --------------------------------------------------

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";

    QT_QPA_PLATFORMTHEME = "qt6ct";
    QT_QPA_PLATFORM = "wayland;xcb";

    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "24";

    HYPRCURSOR_THEME = "Bibata-Modern-Ice";
    HYPRCURSOR_SIZE = "24";
  };


  # --------------------------------------------------
  # Audio
  # --------------------------------------------------

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };


  # --------------------------------------------------
  # Hardware Services
  # --------------------------------------------------

  hardware.bluetooth.enable = true;

  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;


  # --------------------------------------------------
  # SSH
  # --------------------------------------------------

  services.openssh.enable = false;


  # --------------------------------------------------
  # Zsh + Oh My Zsh
  # --------------------------------------------------

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;
    autosuggestions.enable = true;

    ohMyZsh = {
      enable = true;
      theme = "bira";

      plugins = [
        "git"
        "sudo"
        "command-not-found"
        "colored-man-pages"
        "z"
      ];
    };
  };


  # --------------------------------------------------
  # Nix Configuration
  # --------------------------------------------------

  nixpkgs.config.allowUnfree = true;

  # --------------------------------------------------
  # NixOS Version
  # --------------------------------------------------

  system.stateVersion = "26.11";


  # --------------------------------------------------
  # Nix Garbage Collection & Optimisation & Swap
  # --------------------------------------------------

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };


  swapDevices = [{
  device = "/var/lib/swapfile";
  size = 16 * 1024; # size in MiB (16 GiB here)
  }];
}
