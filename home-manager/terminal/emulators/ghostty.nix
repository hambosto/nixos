{ config, lib, ... }:
{
  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      background-opacity = lib.mkForce config.stylix.opacity.terminal;
      background-blur = true;
      custom-shader = "${../../../assets/cursor_lightning.glsl}";
      font-family = lib.mkForce config.stylix.fonts.monospace.name;
      font-size = lib.mkForce config.stylix.fonts.sizes.terminal;
      window-width = 950;
      window-height = 500;
      cursor-style-blink = true;
      copy-on-select = true;
      confirm-close-surface = false;
      font-synthetic-style = true;
      font-thicken = false;
      adjust-box-thickness = 1;
      cursor-style = "bar";
      adjust-cursor-thickness = 1;
      mouse-hide-while-typing = true;
      window-padding-x = 1;
      window-padding-y = 1;
      window-padding-balance = true;
      gtk-single-instance = true;
    };
  };
}
