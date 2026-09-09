{ config, ... }:
{
  # ========== 引导配置 (systemd-boot 备选) ==========
  # boot.loader.systemd-boot.enable = true;
  # boot.loader.efi.canTouchEfiVariables = true;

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
}
