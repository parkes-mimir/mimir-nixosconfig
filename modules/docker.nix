{
  config,
  pkgs,
  ...
}: {
  # ========== Docker 服务配置 ==========
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;
    rootless.enable = true;
    daemon.settings = {
      dns = ["8.8.8.8" "8.8.4.4" "223.5.5.5"];
    };
  };
}
