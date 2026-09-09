{ config, ... }:
let
  username = "mimir";
  homeDir = "/home/${username}";
in
{
  # ========== Steam 字体修复 ==========
  # 1. 创建用户目录结构
  systemd.tmpfiles.rules = [
    "d ${homeDir}/.local/share/fonts 0755 ${username} users -"
  ];

  # 2. 将系统字体 Bind 挂载到 Steam 期望的用户字体目录
  fileSystems."${homeDir}/.local/share/fonts" = {
    device = "/run/current-system/sw/share/X11/fonts";
    fsType = "none";
    options = [ "bind" ];
  };
}
