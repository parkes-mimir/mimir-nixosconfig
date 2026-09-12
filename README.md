# NixOS 配置文件

> 硬件配置文件（hardware-configuration.nix、boe120.*）已排除，请根据自己的硬件重新生成。

## 特性

- **桌面环境**：KDE Plasma 6 + SDDM
- **内核**：CachyOS BORE LTO Zen4 优化内核
- **输入法**：Fcitx5 + Rime 中文输入
- **游戏**：Steam + Proton GE
- **虚拟化**：KVM/QEMU + Virt-Manager + Waydroid
- **容器**：Docker（rootless 模式）
- **网络**：ZeroTier 组网 + Mihomo 代理
- **音频**：PipeWire 低延迟音频
- **性能**：HugePages + zram 内存压缩 + SSD TRIM

## 使用方法

### 1. 克隆仓库

```bash
git clone https://github.com/YOUR_USERNAME/nixos-config.git
cd nixos-config
```

### 2. 生成硬件配置

```bash
# 备份原有配置
sudo cp /etc/nixos/hardware-configuration.nix ./hardware-configuration.nix

# 或重新生成
sudo nixos-generate-config --show-hardware-config > hardware-configuration.nix
```

### 3. 修改用户配置

编辑 `modules/users.nix`，将 `mimir` 替换为你的用户名：

```nix
users.users.your-username = {
  isNormalUser = true;
  description = "your-username";
  extraGroups = [ "networkmanager" "wheel" "libvirtd" "kvm" "docker" ];
  packages = with pkgs; [ kdePackages.kate ];
};
```

同步修改 `modules/steam-font-fix.nix` 中的用户名。

### 4. 显示器配置（可选）

如果你的显示器需要自定义 EDID（如高刷新率、高分辨率），参考 `modules/boe120.example.nix` 创建配置：

```nix
# modules/your-monitor.nix
{ config, pkgs, ... }:
{
  boot.kernelParams = [
    "drm.edid_firmware=eDP-1:edid/your-monitor.bin"
    "video=eDP-1:2560x1600@120"
  ];

  hardware.firmware = [
    (pkgs.runCommand "your-monitor-edid" {} ''
      mkdir -p $out/lib/firmware/edid
      cp ${./your-monitor.bin} $out/lib/firmware/edid/your-monitor.bin
    '')
  ];
}
```

然后在 `configuration.nix` 的 `imports` 中添加 `./modules/your-monitor.nix`。

### 5. 应用配置

```bash
sudo nixos-rebuild switch --flake .#nixos
```

## 目录结构

```
.
├── configuration.nix          # 主配置入口
├── flake.nix                  # Flake 定义（输入源、内核、外部包）
├── flake.lock                 # 依赖锁定文件
├── hardware-configuration.nix # 硬件配置（需自行生成）
└── modules/
    ├── bluetooth.nix          # 蓝牙配置
    ├── boe120.example.nix     # 显示器 EDID 配置示例
    ├── boot.nix               # 引导加载器（GRUB）
    ├── cpu-tweaks.nix         # CPU 优化（AMD 虚拟化）
    ├── docker.nix             # Docker 容器
    ├── fictx.nix              # Fcitx5 输入法
    ├── fonts.nix              # 字体配置
    ├── graphics.nix           # 图形驱动
    ├── kde.nix                # KDE Plasma 桌面
    ├── kvm.nix                # KVM/QEMU 虚拟化
    ├── locale.nix             # 语言与时区
    ├── mihomo.nix             # Mihomo 代理权限
    ├── network.nix            # 网络与 ZeroTier
    ├── packages.nix           # 系统软件包
    ├── performance.nix        # 性能优化（HugePages、zram）
    ├── pipewire.nix           # PipeWire 音频
    ├── Portal.nix             # XDG Desktop Portal
    ├── printing.nix           # 打印服务
    ├── services.nix           # 系统服务（Steam、Waydroid）
    ├── steam-font-fix.nix     # Steam 字体修复
    ├── users.nix              # 用户配置
    └── vm-network.nix         # 虚拟机网络桥接
```

## 许可证

MIT License
