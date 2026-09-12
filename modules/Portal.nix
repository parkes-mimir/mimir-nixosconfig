# ========== XDG Desktop Portal (桌面门户) ==========
# 作用：提供文件选择、截图、录屏、密码访问等"沙盒跨进程"接口。
# 必需性：这是 Flatpak 应用正常工作的基础设施。
{
  config,
  pkgs,
  ...
}: {
  xdg.portal = {
    enable = true;

    # 配置 Portal 后端（实现层）
    extraPortals = with pkgs; [
      # 1. KDE Plasma 后端 (首选)
      # 确保 Flatpak 应用弹出的对话框是 KDE 风格的，且功能完整。
      kdePackages.xdg-desktop-portal-kde

      # 2. GTK 通用后端 (兜底)
      # 处理一些 KDE 后端不支持的场景，或者为 GTK 原生应用提供兼容性。
      xdg-desktop-portal-gtk
    ];
  };
}
