 # Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running 'nixos-help').

{ config, pkgs, ... }:

{

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

    #boot.kernelPackages = pkgs.linuxPackages_zen;
    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-lto-zen4;

    nix.settings.experimental-features = ["nix-command" "flakes" ];
  # ========== 引导配置 ==========
  #boot.loader.systemd-boot.enable = true;
  #boot.loader.efi.canTouchEfiVariables = true;

  # ========== 引导配置 (GRUB) ==========
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";           # UEFI 系统必须用 "nodev"
      efiSupport = true;          # 启用 EFI 支持
      enableCryptodisk = true;    # 如果根分区加密了，需要这个
      useOSProber = true;         # 开启自动探测
    };
  efi.canTouchEfiVariables = true;
  };

  # ========== 虚拟化 (KVM) ==========
  virtualisation.libvirtd={
    enable = true;

    qemu = {
      package = pkgs.qemu_kvm;

      vhostUserPackages = with pkgs;[
        virtiofsd
        spice
      ];
    };
  };
  #安装docker容器
  virtualisation.docker = {
  enable = true;
  enableOnBoot = true;   # 添加这一行，确保开机自启
  };
  virtualisation.docker.rootless.enable = true;
  virtualisation.libvirtd.extraConfig = "uri_default = \"qemu:///system\"";
  virtualisation.spiceUSBRedirection.enable = true;

  # ========== 图形化管理工具 ==========
  programs.virt-manager.enable = true;

  # 启用网络桥接
  networking.bridges.br0 = {
    interfaces = [ ];
  };

  networking.interfaces.br0 = {
    useDHCP = true;
  };

  # 启用大页内存
  boot.kernel.sysctl."vm.nr_hugepages" = 1024;

  # 配置缓存模式
  environment.etc."modprobe.d/qemu-system-x86.conf".text = ''
    options kvm ignore_msrs=1 report_ignored_msrs=0
  '';

  # 启用嵌套虚拟化（CPU）
  #boot.kernelModules = [ "kvm-intel" ];  # Intel CPU
  boot.kernelModules = [ "kvm-amd" "tun" ];   # AMD CPU
  #boot.extraModprobeConfig = "options kvm-intel nested=1";  # Intel嵌套虚拟化
  boot.extraModprobeConfig = "options kvm-amd nested=1";   # AMD嵌套虚拟化

  #定时清理
  nix.gc = {
  automatic = true;
  dates = "weekly";
  options = "--delete-older-than 7d";
  };

  nix.optimise.automatic = true;
  nix.settings.auto-optimise-store = true;

  #SSD自动TRIM优化
  services.fstrim.enable = true;

  #内存压缩swap
  zramSwap = {
  enable = true;
  memoryPercent = 50;
  };


  boot.kernelParams = [
    "amdgpu.dc=1"
    "drm.edid_firmware=eDP-1:edid/boe120.bin"
    "video=eDP-1:2560x1600@120"
  ];

  hardware.firmware = [
    (pkgs.runCommand "boe120-edid" {} ''
      mkdir -p $out/lib/firmware/edid
      cp ${./boe120.bin} $out/lib/firmware/edid/boe120.bin
    '')
  ];

  # ========== 密钥 ==========
  services.pcscd.enable = true;

  # ========== 网络配置 ==========
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # ========== 时间与时区 ==========
  time.timeZone = "Asia/Shanghai";

  # ========== 国际化与输入法 ==========
  i18n.defaultLocale = "zh_CN.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "zh_CN.UTF-8";
    LC_IDENTIFICATION = "zh_CN.UTF-8";
    LC_MEASUREMENT = "zh_CN.UTF-8";
    LC_MONETARY = "zh_CN.UTF-8";
    LC_NAME = "zh_CN.UTF-8";
    LC_NUMERIC = "zh_CN.UTF-8";
    LC_PAPER = "zh_CN.UTF-8";
    LC_TELEPHONE = "zh_CN.UTF-8";
    LC_TIME = "zh_CN.UTF-8";
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-rime
      pkgs.qt6Packages.fcitx5-chinese-addons
    ];
  };

  environment.variables = {
    GTK_IM_MODULE = "fcitx";
    QT_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";
  };

  # ========== 桌面环境 (KDE Plasma) ==========
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  services.xserver.xkb = {
    layout = "cn";
    variant = "";
  };
  programs.partition-manager.enable = true;

  # ========== 打印服务 ==========
  services.printing.enable = true;

  # ========== 音频 (PipeWire) ==========
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };


  # ========== 图形驱动 (Steam 需要) ==========
  # 使用新的 hardware.graphics 选项（适用于 NixOS 24.11+）
  hardware.graphics = {
    enable = true;
    enable32Bit = true;  # 为 Steam 等 32 位应用提供支持
  };

  # Steam 优化配置
  programs.steam = {
  enable = true;
  # 可选：如果玩 Windows 游戏，可以开启 Proton
  extraCompatPackages = with pkgs; [ proton-ge-bin ];
};

  # ========== 用户配置 ==========
  users.users.mimir = {
    isNormalUser = true;
    description = "mimir";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" "kvm" "docker" ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # ========== 字体配置 ==========
  fonts = {
    fontDir.enable = true;
    packages = with pkgs; [
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    source-han-sans
    source-han-serif
    wqy_zenhei
  ];
  };

  systemd.tmpfiles.rules = [
    "d /home/mimir/.local/share/fonts 0755 mimir users -"
  ];

  fileSystems."/home/mimir/.local/share/fonts" = {
    device = "/run/current-system/sw/share/X11/fonts";
    fsType = "none";

    options = [
      "bind"
    ];
  };

  # 允许加载虚拟网卡模块

# 给 mihomo 添加 CAP_NET_ADMIN
  security.wrappers.mihomo = {
    owner = "root";
    group = "root";

    capabilities = "cap_net_admin+ep cap_net_bind_service+ep";

    source = "${pkgs.mihomo}/bin/mihomo";
  };

    # ========== 软件包 ==========
  programs.firefox.enable = true;

  programs.kdeconnect.enable = true;

  services.zerotierone.enable = true;

  virtualisation.waydroid.enable = true;
  virtualisation.waydroid.package = pkgs.waydroid-nftables;

    # ========== Flatpak ==========
    services.flatpak.enable = true;

  # ========== Portal ==========
  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      kdePackages.xdg-desktop-portal-kde
      xdg-desktop-portal-gtk
    ];
  };


  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    vim
    sparkle
    libvirt-glib
    dnsmasq
    vde2
    bridge-utils
    netcat-openbsd
    tor-browser
    libreoffice-qt
    hunspell
    hunspellDicts.uk_UA
    hunspellDicts.th_TH
    # === Ark 格式支持插件 ===
    p7zip           # 支持 7z, xz, bzip2, gzip, zip 等格式 (推荐)
    unrar           # 支持 RAR 格式解压 (非自由软件)
    # unrar-free    # RAR 解压的开源替代方案，但兼容性稍差
    lzop            # 支持 lzop 压缩格式
    lhasa           # 支持 LHA/LZH 古老格式
    # =======================
    zerotierone
    keepassxc
    #物理密钥所需的PCSC
    pcsclite
    pcsc-tools
    #========================
    prismlauncher
    protonplus
    git
    virtiofsd
    virtio-win
    spice
    spice-gtk
    win-spice
    rustdesk-flutter #远控软件替代nomachine
    steamcmd
    steam-run-free
    bottles-unwrapped
    haruna
    kdePackages.kmousetool
  ];

  # ========== 系统版本 ==========
  system.stateVersion = "25.11";

  # ========== 镜像源 ==========
  nix.settings.substituters = [
  "https://cache.nixos.org"                          # 官方源
  "https://mirrors.ustc.edu.cn/nix-channels/store"   # 中科大源
  "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"   #清华源
  "https://mirror.sjtu.edu.cn/nix-channels/store"   # 上海交大源
  ];
}
