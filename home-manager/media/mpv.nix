{
  programs.mpv = {
    enable = true;
    config = {
      cache-on-disk = "no";
      gpu-api = "vulkan";
      gpu-shader-cache = "no";
      hwdec = "auto-safe";
      icc-cache = "no";
      profile = "high-quality";
      resume-playback = "no";
      save-position-on-quit = "no";
      target-colorspace-hint = "no";
      vo = "gpu-next";
    };
  };
}
