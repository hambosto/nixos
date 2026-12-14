{ config, ... }:
{
  programs.clock-rs = {
    enable = false;
    settings = with config.lib.stylix.colors.withHashtag; {
      date = {
        fmt = "%A, %B %d, %Y";
        hide_seconds = false;
        use_12h = false;
        utc = false;
      };
      general = {
        blink = true;
        bold = true;
        color = base0D;
        interval = 250;
      };

      position = {
        horizontal = "center";
        vertical = "center";
      };
    };
  };
}
