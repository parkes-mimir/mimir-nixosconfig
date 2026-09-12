# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running 'nixos-help').
{
  config,
  pkgs,
  ...
}: {
  imports =
    [
      # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./modules/bluetooth.nix
      ./modules/boot.nix
      ./modules/cpu-tweaks.nix
      ./modules/docker.nix
      ./modules/fictx.nix
      ./modules/fonts.nix
      ./modules/graphics.nix
      ./modules/kde.nix
      ./modules/kvm.nix
      ./modules/locale.nix
      ./modules/mihomo.nix
      ./modules/network.nix
      ./modules/packages.nix
      ./modules/performance.nix
      ./modules/pipewire.nix
      ./modules/Portal.nix
      ./modules/printing.nix
      ./modules/services.nix
      ./modules/steam-font-fix.nix
      ./modules/users.nix
      ./modules/vm-network.nix
    ]
    ++ (
      if builtins.pathExists ./local.nix
      then [./local.nix]
      else []
    );

  #boot.kernelPackages = pkgs.linuxPackages_zen;
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-lto-zen4;

  nix.settings.experimental-features = ["nix-command" "flakes"];

  nixpkgs.config.allowUnfree = true;

  # ========== 系统版本 ==========
  system.stateVersion = "25.11";

  # ========== 镜像源 ==========
  nix.settings.substituters = [
    "https://cache.nixos.org" # 官方源
    "https://mirrors.ustc.edu.cn/nix-channels/store" # 中科大源
    "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store" #清华源
    "https://mirror.sjtu.edu.cn/nix-channels/store" # 上海交大源
  ];
}
