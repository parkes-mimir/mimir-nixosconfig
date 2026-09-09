{ config, ... }:
{
  # ========== 系统性能优化 ==========

  # 启用大页内存 (Huge Pages)
  # 能显著提升虚拟机的内存访问性能
  # 注意：1024 个 2MB 大页 = 2GB 内存被预留
  # 如果内存不足 16GB，建议减少此值（如 512）
  boot.kernel.sysctl."vm.nr_hugepages" = 1024;

  # 启用 SSD 自动 TRIM
  # 定时清理 SSD 上的无效数据，保持写入速度和延长寿命
  services.fstrim.enable = true;

  # 启用内存压缩 Swap (zram)
  # 用 CPU 压缩内存当 Swap 用，比硬盘 Swap 快得多，防止内存爆满卡死
  # 注意：如果同时启用 HugePages，需确保预留内存 + zram 不超过物理内存
  zramSwap = {
    enable = true;       # 开启 zram
    memoryPercent = 50;  # 使用 50% 的内存作为压缩交换空间
  };
}
