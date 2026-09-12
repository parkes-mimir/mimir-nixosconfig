{
  config,
  pkgs,
  ...
}: {
  # ========== 字体配置 ==========
  # 注意：noto-fonts-cjk 和 source-han-fonts 是同一套字体的不同分发版
  # 只保留 noto-fonts-cjk 即可，避免重复安装
  fonts = {
    fontDir.enable = true;
    packages = with pkgs; [
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      wqy_zenhei
    ];
  };
}
