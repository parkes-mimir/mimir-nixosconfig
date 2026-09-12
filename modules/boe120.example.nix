# 显示器 EDID 配置示例
# 复制此文件并重命名为 your-monitor.nix，然后修改参数
#
# 获取 EDID 固件方法：
# 1. 从 Windows 系统提取：使用 CRU (Custom Resolution Utility)
# 2. 从 Linux 系统提取：cat /sys/class/drm/card*-edid > your-monitor.bin
# 3. 在线生成：https://www.monitortests.com/edid.php
{
  config,
  pkgs,
  ...
}: {
  boot.kernelParams = [
    # AMD GPU 用户可添加：
    # "amdgpu.dc=1"

    # 指定 EDID 固件路径（格式：接口:edid/文件名）
    "drm.edid_firmware=eDP-1:edid/your-monitor.bin"

    # 指定分辨率和刷新率
    "video=eDP-1:2560x1600@120"
  ];

  hardware.firmware = [
    (pkgs.runCommand "your-monitor-edid" {} ''
      mkdir -p $out/lib/firmware/edid
      # 将你的 EDID .bin 文件放在 modules/ 目录下
      cp ${./your-monitor.bin} $out/lib/firmware/edid/your-monitor.bin
    '')
  ];
}
