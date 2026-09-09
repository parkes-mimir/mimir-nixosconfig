{ config, ... }:
{
  # ========== 虚拟机网络桥接 ==========

  # 定义一个名为 br0 的网桥 (相当于一个虚拟交换机)
  networking.bridges.br0 = {
    interfaces = [ ]; # 暂时不绑定任何物理网卡 (NAT 模式或独立使用)
  };

  # 配置 br0 接口自动获取 IP
  networking.interfaces.br0 = {
    useDHCP = true; # 开机自动通过 DHCP 获取 IP 地址
  };
}
