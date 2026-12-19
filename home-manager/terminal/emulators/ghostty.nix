{ config, lib, ... }:
{
  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;
    installBatSyntax = false;
    systemd.enable = true;
    settings = {
      adjust-box-thickness = 1;
      adjust-cursor-thickness = 1;
      background-blur = true;
      background-opacity = lib.mkForce config.stylix.opacity.terminal;
      confirm-close-surface = false;
      copy-on-select = true;
      cursor-style = "bar";
      cursor-style-blink = true;
      custom-shader = "${../../../assets/cursor_lightning.glsl}";
      font-family = lib.mkForce config.stylix.fonts.monospace.name;
      font-size = lib.mkForce config.stylix.fonts.sizes.terminal;
      font-synthetic-style = true;
      font-thicken = false;
      gtk-single-instance = true;
      mouse-hide-while-typing = true;
      window-height = 500;
      window-padding-balance = true;
      window-padding-x = 1;
      window-padding-y = 1;
      window-width = 950;
    };
  };
}
