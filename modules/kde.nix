{
  config,
  pkgs,
  ...
}: {
  # ========== 桌面环境 (KDE Plasma) ==========

  # 启用图形界面基础服务
  services.xserver.enable = true;

  # 启用 SDDM 登录管理器
  services.displayManager.sddm.enable = true;

  # 启用 Plasma 6 桌面环境
  services.desktopManager.plasma6.enable = true;

  # 键盘布局 (通常跟随桌面环境配置)
  services.xserver.xkb = {
    layout = "cn";
    variant = "";
  };

  # 启用 KDE 分区管理器 (需要 Plasma 环境支持)
  programs.partition-manager.enable = true;
}
