{ config, ... }:
{
  # ========== CPU 与内核模块 ==========

  # 开机时加载内核模块
  # kvm-amd: AMD CPU 的虚拟化支持
  # tun: 网络隧道/TAP 设备支持 (VPN 和虚拟网络需要)
  #boot.kernelModules = [ "kvm-intel" ];  # Intel CPU
  boot.kernelModules = [ "kvm-amd" "tun" ]; # AMD CPU

  # 配置 KVM 忽略某些 MSR 寄存器读写
  # 解决某些虚拟机 (特别是 Windows) 启动时的报错或性能问题
  environment.etc."modprobe.d/qemu-system-x86.conf".text = ''
    options kvm ignore_msrs=1 report_ignored_msrs=0
  '';

  # 开启 AMD CPU 的嵌套虚拟化
  # 允许在虚拟机里再开虚拟机 (例如: NixOS -> Windows -> Android Studio)
  #boot.extraModprobeConfig = "options kvm-intel nested=1";  # Intel嵌套虚拟化
  boot.extraModprobeConfig = "options kvm-amd nested=1";  # AMD嵌套虚拟化
}
