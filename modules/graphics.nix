{ config, ... }:
{
  # ========== 图形驱动基础 ==========
  # 使用新的 hardware.graphics 选项（适用于 NixOS 24.11+）
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # 为 32 位应用（如 Wine、Steam）提供支持
  };
}
