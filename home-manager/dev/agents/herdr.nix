{ config, ... }: {
  programs.herdr = {
    enable = false;
    settings = {
      onboarding = false;
      theme.custom = with config.lib.stylix.colors.withHashtag; {
        accent = base0D;
        blue = base0D;
        green = base0B;
        mauve = base0E;
        overlay0 = base03;
        overlay1 = base04;
        panel_bg = base00;
        peach = base09;
        red = base08;
        subtext0 = base04;
        surface0 = base02;
        surface1 = base03;
        surface_dim = base01;
        teal = base0C;
        text = base05;
        yellow = base0A;
      };
      ui = {
        sound.enabled = true;
        status_indicators = "symbols";
        tab_bar_right = [
          { type = "zoom"; }
          { type = "hostname"; }
          {
            format = "%H:%M";
            type = "datetime";
          }
          {
            text = "development";
            type = "text";
          }
        ];
        tab_bar_right_separator = " · ";
        toast.delivery = "herdr";
        window_title = "{hostname}: {workspace}";
      };
    };
  };
}
