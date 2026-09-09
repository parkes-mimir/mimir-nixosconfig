{ config, ... }:
{
  # ========== 音频服务 ==========
  # 禁用旧版 PulseAudio 服务（与 PipeWire 冲突）
  services.pulseaudio.enable = false;

  # 启用 RealtimeKit（PipeWire 需要它来处理音频优先级）
  security.rtkit.enable = true;

  # 启用 PipeWire 及其音视频后端
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
