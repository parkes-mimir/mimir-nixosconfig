{
  config,
  pkgs,
  ...
}: {
  # ========== 输入法配置 ==========
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-rime
      pkgs.qt6Packages.fcitx5-chinese-addons
    ];
  };

  # 输入法需要的环境变量
  environment.variables = {
    GTK_IM_MODULE = "fcitx";
    QT_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";
  };
}
