{
  config,
  pkgs,
  ...
}: {
  # ========== 密钥 ==========
  services.pcscd.enable = true;

  # ========== Flatpak ==========
  services.flatpak.enable = true;

  # ========== Steam ==========
  programs.steam = {
    enable = true;
    # 可选：如果玩 Windows 游戏，可以开启 Proton
    extraCompatPackages = with pkgs; [proton-ge-bin];
  };

  # ========== 虚拟化 ==========
  virtualisation.waydroid.enable = true;
  virtualisation.waydroid.package = pkgs.waydroid-nftables;

  # ========== 程序启用 ==========
  programs.firefox.enable = true;
  programs.kdeconnect.enable = true;
}
