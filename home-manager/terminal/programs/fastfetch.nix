{ config, ... }: {
  programs.fastfetch = {
    enable = true;
    settings = {
      display.separator = "  ";

      logo = {
        color = with config.lib.stylix.colors.withHashtag; {
          "1" = base08;
          "2" = base09;
          "3" = base0A;
          "4" = base0B;
          "5" = base0C;
          "6" = base0D;
        };
        padding.left = 3;
        source = ../../../assets/fastfetch-logo.txt;
        type = "file";
      };

      modules = [
        {
          format = "────────────────────────────────────────────────";
          type = "custom";
        }
        {
          key = " ";
          keyColor = "blue";
          type = "os";
        }
        {
          key = " ";
          keyColor = "yellow";
          type = "kernel";
        }
        {
          key = " ";
          keyColor = "red";
          type = "packages";
        }

        {
          key = " ";
          keyColor = "yellow";
          type = "terminal";
        }
        {
          key = " ";
          keyColor = "blue";
          type = "wm";
        }
        {
          format = "────────────────────────────────────────────────";
          type = "custom";
        }
        {
          key = " ";
          keyColor = "magenta";
          type = "title";
        }
        {
          format = "────────────────────────────────────────────────";
          type = "custom";
        }
        {
          key = " 󰌢";
          keyColor = "green";
          type = "host";
        }
        {
          key = " 󰍹";
          keyColor = "red";
          type = "display";
        }
        {
          key = " ";
          keyColor = "magenta";
          type = "cpu";
        }
        {
          format = "{1} {2}";
          key = " ";
          keyColor = "blue";
          type = "gpu";
        }
        {
          key = " ";
          keyColor = "green";
          type = "memory";
        }
        {
          key = " ";
          keyColor = "cyan";
          type = "disk";
        }
        {
          key = " ";
          keyColor = "cyan";
          type = "uptime";
        }
        {
          format = "────────────────────────────────────────────────";
          type = "custom";
        }
        {
          symbol = "circle";
          type = "colors";
        }
      ];
    };
  };
}
