{ pkgs, ... }:
{
  imports = [ ./common.nix ];

  security.pki.certificateFiles = [
    ../../../certificates/home-root-ca.crt
    ../../../certificates/home-issuer.crt
    ../../../certificates/truenas-intermediate-ca.crt
  ];

  # Run appimages directly
  programs = {
    appimage = {
      enable = true;
      binfmt = true;
    };
  };

  powerManagement.enable = true;

  environment.localBinInPath = true;
  environment.systemPackages = with pkgs; [
    eog # Image viewer
    firefox # Web browser
    ntfs3g # NTFS utilities
    qalculate-gtk # Calculator
    gucharmap # Character map
    playerctl # Media player controller
    dig # DNS lookup
    gpu-screen-recorder-gtk # Screen recorder

    unixtools.net-tools # Network tools
  ];
  environment.sessionVariables = {
    SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
  };

  modules.nixos = {
    archive.enable = true;
    dconf.enable = true;
    qt.enable = true;
    catppuccin.enable = true;
    thunar.enable = true;
    network.enable = true;
    sound.enable = true;
    stylix.enable = true;
    nerdfonts.enable = true;
  };

  i18n.extraLocaleSettings = {
    LC_ALL = "en_US.UTF-8";
    LC_ADDRESS = "pt_PT.UTF-8";
    LC_IDENTIFICATION = "pt_PT.UTF-8";
    LC_MEASUREMENT = "pt_PT.UTF-8";
    LC_MONETARY = "pt_PT.UTF-8";
    LC_NAME = "pt_PT.UTF-8";
    LC_NUMERIC = "pt_PT.UTF-8";
    LC_PAPER = "pt_PT.UTF-8";
    LC_TELEPHONE = "pt_PT.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  security.polkit.enable = true;
  environment.etc.hosts.mode = "0644";
}
