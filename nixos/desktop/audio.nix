{
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  services.pulseaudio.enable = false;
  services.speechd.enable = false;
}
