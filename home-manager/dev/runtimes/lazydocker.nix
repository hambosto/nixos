{ config, ... }:
{
  programs.lazydocker = {
    enable = false;
    settings.gui.theme = with config.lib.stylix.colors.withHashtag; {
      activeBorderColor = [ base0A ];
      inactiveBorderColor = [ base03 ];
      optionsTextColor = [ base0D ];
      selectedLineBgColor = [ base02 ];
    };
  };
}
