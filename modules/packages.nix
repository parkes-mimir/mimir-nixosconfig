{
  config,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    # ========== 开发工具 ==========
    vim
    git
    opencode
    opencode-desktop

    # ========== 虚拟化相关 ==========
    libvirt-glib
    dnsmasq
    vde2
    bridge-utils
    virtiofsd
    virtio-win
    spice
    spice-gtk
    win-spice

    # ========== 网络与安全 ==========
    netcat-openbsd
    tor-browser
    zerotierone
    keepassxc

    # ========== 办公与文档 ==========
    libreoffice-qt
    hunspell
    hunspellDicts.uk_UA
    hunspellDicts.th_TH

    # ========== 压缩工具 ==========
    p7zip
    unrar
    lzop
    lhasa

    # ========== 游戏相关 ==========
    prismlauncher
    protonplus
    steamcmd
    steam-run-free

    # ========== 多媒体 ==========
    haruna

    # ========== 系统工具 ==========
    sparkle
    pcsclite
    pcsc-tools
    rustdesk-flutter
    kdePackages.kmousetool
  ];
}
