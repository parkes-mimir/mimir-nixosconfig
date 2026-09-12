{
  config,
  pkgs,
  ...
}: {
  # ========== 虚拟化核心服务 (KVM/QEMU) ==========

  # 启用 libvirtd 服务 (管理虚拟机的后台守护进程)
  virtualisation.libvirtd = {
    enable = true; # 开启服务

    # QEMU 配置 (虚拟机模拟器)
    qemu = {
      # 指定使用 KVM 加速版的 QEMU 包
      package = pkgs.qemu_kvm;

      # 安装 vhost-user 后端程序 (用于提升虚拟机 IO 性能)
      vhostUserPackages = with pkgs; [
        virtiofsd # 共享文件系统支持 (让虚拟机读写宿主机文件更快)
        spice # 远程显示协议支持 (让虚拟机画面更流畅)
      ];
    };
  };

  # 设置 libvirtd 的默认连接地址为系统模式
  virtualisation.libvirtd.extraConfig = "uri_default = \"qemu:///system\"";

  # 启用 SPICE USB 重定向 (支持在虚拟机里直接使用宿主机的 USB 设备)
  virtualisation.spiceUSBRedirection.enable = true;

  # 安装 virt-manager (图形化的虚拟机管理软件)
  programs.virt-manager.enable = true;
}
