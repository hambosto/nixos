{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.opencode = {
    enable = false;
    cli = {
      animations = true;
      attention = {
        notifications = true;
        sound = true;
        volume = 0.4;
      };
      diffs = {
        single = true;
        tree = true;
        view = "split";
        wrap = "word";
      };
      prompt = {
        image_preview = true;
        paste = "full";
      };
      session = {
        permissions = "prompt";
        scrollbar = true;
        sidebar = "auto";
        thinking = "show";
      };
      tabs = {
        indicators = "numbers";
        layout = "horizontal";
        mode = "on";
        scope = "cwd";
      };
      terminal = {
        copy = "select";
      };
      theme = {
        mode = "system";
        name = "stylix";
      };
    };
    settings = {
      mcp = lib.mkMerge [
        (lib.mkIf config.programs.rust.enable {
          crates-docs = {
            command = [
              "${lib.getExe pkgs.crates-docs}"
              "serve"
              "--mode"
              "stdio"
            ];
            enabled = true;
            type = "local";
          };
        })
        (lib.mkIf config.programs.go.enable {
          gopls = {
            command = [
              "${lib.getExe pkgs.gopls}"
              "mcp"
            ];
            enabled = true;
            type = "local";
          };
        })
      ];
      plugin = [ "@dietrichgebert/ponytail" ];
      providers.freepi = {
        package = "@opencode/ai/providers/openai-compatible";
        models = {
          "amazon-ergo-1.0" = {
            capabilities = {
              input = [ "text" ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Amazon Ergo · ~4.3x usage";
          };
          "deepseek-v4.1-flash" = {
            capabilities = {
              input = [
                "text"
                "image"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 850000;
              input = 850000;
              output = 32768;
            };
            name = "DeepSeek V4.1 Flash 1214 · Free Unlimited: limited time";
          };
          "glm-5.3-flash" = {
            capabilities = {
              input = [
                "text"
                "image"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 850000;
              input = 850000;
              output = 32768;
            };
            name = "GLM 5.3 Flash (limited capacity) · ~0.8x usage";
          };
          "inkling-2-mini" = {
            capabilities = {
              input = [
                "text"
                "image"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Inkling 2 Mini · ~0.5x usage";
          };
          "kimi-k3.1-pro" = {
            capabilities = {
              input = [
                "text"
                "image"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Kimi K3.1 Pro · ~15x usage";
          };
          "mimo-v2.6-flash" = {
            capabilities = {
              input = [
                "text"
                "image"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "MiMo V2.6 Flash (Xiaomi) · ~0.6x usage";
          };
          "particle" = {
            capabilities = {
              input = [
                "text"
                "image"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 850000;
              input = 850000;
              output = 32768;
            };
            name = "Particle-1 · Free Unlimited: limited time";
          };
          "qwen4-35b-a3b" = {
            capabilities = {
              input = [
                "text"
                "image"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Qwen 4 35B A3B · ~0.3x usage";
          };
        };
        name = "FreePi (local)";
        settings = {
          # Local freepi-bridge key — if found wandering outside localhost, please escort it home.
          apiKey = "sk-8RzuN625XoiJR0uW3eKe5wlHDz1gRSsT";
          baseURL = "http://127.0.0.1:8787/v1";
        };
      };
    };

    skills = lib.mkMerge [ ];

    themes.stylix.theme = with config.lib.stylix.colors.withHashtag; {
      accent = {
        dark = base0F;
        light = base07;
      };
      background = {
        dark = base00;
        light = base06;
      };
      backgroundElement = {
        dark = base01;
        light = base04;
      };
      backgroundPanel = {
        dark = base01;
        light = base05;
      };
      border = {
        dark = base02;
        light = base03;
      };
      borderActive = {
        dark = base03;
        light = base02;
      };
      borderSubtle = {
        dark = base02;
        light = base03;
      };
      diffAdded = {
        dark = base0B;
        light = base0B;
      };
      diffAddedBg = {
        dark = base01;
        light = base05;
      };
      diffAddedLineNumberBg = {
        dark = base01;
        light = base05;
      };
      diffContext = {
        dark = base03;
        light = base03;
      };
      diffContextBg = {
        dark = base01;
        light = base05;
      };
      diffHighlightAdded = {
        dark = base0B;
        light = base0B;
      };
      diffHighlightRemoved = {
        dark = base08;
        light = base08;
      };
      diffHunkHeader = {
        dark = base03;
        light = base03;
      };
      diffLineNumber = {
        dark = base03;
        light = base04;
      };
      diffRemoved = {
        dark = base08;
        light = base08;
      };
      diffRemovedBg = {
        dark = base01;
        light = base05;
      };
      diffRemovedLineNumberBg = {
        dark = base01;
        light = base05;
      };
      error = {
        dark = base08;
        light = base08;
      };
      info = {
        dark = base0C;
        light = base0F;
      };
      markdownBlockQuote = {
        dark = base03;
        light = base01;
      };
      markdownCode = {
        dark = base0B;
        light = base0B;
      };
      markdownCodeBlock = {
        dark = base01;
        light = base00;
      };
      markdownEmph = {
        dark = base0A;
        light = base09;
      };
      markdownHeading = {
        dark = base0E;
        light = base0F;
      };
      markdownHorizontalRule = {
        dark = base04;
        light = base03;
      };
      markdownImage = {
        dark = base0D;
        light = base0D;
      };
      markdownImageText = {
        dark = base0C;
        light = base07;
      };
      markdownLink = {
        dark = base0D;
        light = base0D;
      };
      markdownLinkText = {
        dark = base0C;
        light = base07;
      };
      markdownListEnumeration = {
        dark = base0C;
        light = base07;
      };
      markdownListItem = {
        dark = base0D;
        light = base0F;
      };
      markdownStrong = {
        dark = base09;
        light = base0A;
      };
      markdownText = {
        dark = base05;
        light = base00;
      };
      primary = {
        dark = base0D;
        light = base0F;
      };
      secondary = {
        dark = base0E;
        light = base0D;
      };
      success = {
        dark = base0B;
        light = base0B;
      };
      syntaxComment = {
        dark = base04;
        light = base03;
      };
      syntaxFunction = {
        dark = base0D;
        light = base0C;
      };
      syntaxKeyword = {
        dark = base0E;
        light = base0D;
      };
      syntaxNumber = {
        dark = base09;
        light = base0E;
      };
      syntaxOperator = {
        dark = base0C;
        light = base0D;
      };
      syntaxPunctuation = {
        dark = base05;
        light = base00;
      };
      syntaxString = {
        dark = base0B;
        light = base0B;
      };
      syntaxType = {
        dark = base0A;
        light = base07;
      };
      syntaxVariable = {
        dark = base07;
        light = base07;
      };
      text = {
        dark = base05;
        light = base00;
      };
      textMuted = {
        dark = base04;
        light = base01;
      };
      warning = {
        dark = base0A;
        light = base0A;
      };
    };
  };
}
