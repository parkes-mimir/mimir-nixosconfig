# ================= Mihomo 代理软件权限提升 =================
# 作用：允许 mihomo 进程在不以 root 身份运行的情况下，
# 拥有修改网络路由和绑定 1024 以下端口的能力。
{
  config,
  pkgs,
  ...
}: {
  security.wrappers.mihomo = {
    owner = "root"; # 生成的 wrapper 文件属于 root 用户
    group = "root"; # 生成的 wrapper 文件属于 root 组

    # 关键配置：分配 Linux Capabilities (能力机制)
    # cap_net_admin+ep: 允许修改路由表、配置防火墙规则 (TUN 模式必需)
    # cap_net_bind_service+ep: 允许绑定特权端口 (如 80, 443)
    capabilities = "cap_net_admin+ep cap_net_bind_service+ep";

    # 指向原始的二进制文件路径
    source = "${pkgs.mihomo}/bin/mihomo";
  };
}
