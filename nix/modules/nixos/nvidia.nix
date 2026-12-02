{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.nixos.nvidia;
in
{
  options = {
    modules.nixos.nvidia = {
      enable = mkEnableOption "nvidia";
    };
  };

  config = mkIf cfg.enable {
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    services.xserver.videoDrivers = [ "nvidia" ];

    nixpkgs.config.cudaSupport = true;
    nix.settings = {
      substituters = [
        "https://cache.nixos-cuda.org"
      ];
      trusted-public-keys = [
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
      ];
    };

    programs.nix-ld = {
      enable = true;
      libraries = [
        config.boot.kernelPackages.nvidia_x11
      ]
      ++ (with pkgs.cudaPackages_12; [
        cuda_cudart
        libcublas
        libcufft
        libcurand
        libcusolver
        libcusparse
        libnvjitlink
        cudnn
        cuda_nvrtc
        cuda_nvcc
        cuda_cupti # optional
        nccl # optional
      ])
      ++ (with pkgs.cudaPackages; [
        cuda_cudart
        libcublas
        libcufft
        libcurand
        libcusolver
        libcusparse
        libnvjitlink
        cudnn
        cuda_nvrtc
        cuda_nvcc
        cuda_cupti # optional
        nccl # optional
      ]);
    };

    hardware.nvidia = {
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      open = true;
      nvidiaSettings = true;
      modesetting.enable = true;
      powerManagement = {
        enable = true;
        finegrained = false;
      };
    };

    home-manager.sharedModules = [
      {
        wayland.windowManager.hyprland.settings.env = mkIf config.programs.hyprland.enable [
          {
            _args = [
              "ELECTRON_OZONE_PLATFORM_HINT"
              "auto"
            ];
          }
          {
            _args = [
              "LIBVA_DRIVER_NAME"
              "nvidia"
            ];
          }
          {
            _args = [
              "GBM_BACKEND"
              "nvidia-drm"
            ];
          }
          {
            _args = [
              "__GLX_VENDOR_LIBRARY_NAME"
              "nvidia"
            ];
          }
          {
            _args = [
              "NVD_BACKEND"
              "direct"
            ];
          }
          {
            _args = [
              "__GL_VRR_ALLOWED"
              "0"
            ];
          }
        ];
      }
    ];
  };
}
