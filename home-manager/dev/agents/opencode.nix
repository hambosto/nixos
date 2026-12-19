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
          "abliterated-large-flash" = {
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Abliterated Large Flash · ~24x usage · needs premium credits";
          };
          "abliterated-large-v2" = {
            limit = {
              context = 200000;
              input = 200000;
              output = 32768;
            };
            name = "Abliterated Large V2 · ~73x usage · needs premium credits";
          };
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
            name = "Amazon Ergo · ~4.3x usage · needs premium credits";
          };
          "deepseek-v4-pro" = {
            capabilities = {
              input = [ "text" ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 420000;
              input = 420000;
              output = 32768;
            };
            name = "DeepSeek V4 Pro · ~5.9x usage · needs premium credits";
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
            # freepi server caps: 500k estimated prompt tokens (JSON chars/4),
            # window = 420k (what free-pi-cli reports), output clamped to 32768.
            limit = {
              context = 420000;
              input = 420000;
              output = 32768;
            };
            name = "DeepSeek V4.1 Flash 1214 · 🔥 Free Unlimited: limited time";
          };
          "deepseek-v4.1-flash-1017-ultrafast" = {
            limit = {
              context = 200000;
              input = 200000;
              output = 32768;
            };
            name = "DeepSeek V4.1 Flash 600tps · ~2.2x usage · needs premium credits";
          };
          "deepseek-v4.1-flash-abliterated" = {
            limit = {
              context = 420000;
              input = 420000;
              output = 32768;
            };
            name = "DeepSeek V4.1 Flash Abliterated · ~24x usage · needs premium credits";
          };
          "gemini-4-carbon" = {
            capabilities = {
              input = [
                "text"
                "image"
                "pdf"
                "audio"
                "video"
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
            name = "Gemini 4 Carbon · ~13x usage · needs premium credits";
          };
          "gemini-4-hydrogen" = {
            capabilities = {
              input = [
                "text"
                "image"
                "pdf"
                "audio"
                "video"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 420000;
              input = 420000;
              output = 32768;
            };
            name = "Gemini 4 Hydrogen · ~9.6x usage · needs premium credits";
          };
          "gemini-4-neon" = {
            capabilities = {
              input = [
                "text"
                "image"
                "pdf"
                "audio"
                "video"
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
            name = "Gemini 4 Neon · ~19x usage · needs premium credits";
          };
          "gemma-4-uncensored" = {
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Gemma 4 Uncensored · ~24x usage · needs premium credits";
          };
          "glm-4.7-flash-heretic" = {
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "GLM 4.7 Flash Heretic · ~24x usage · needs premium credits";
          };
          "glm-5.3-flash" = {
            capabilities = {
              input = [
                "text"
                "image"
                "video"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 420000;
              input = 420000;
              output = 32768;
            };
            name = "GLM 5.3 Flash · 🔥 Free Unlimited: limited time";
          };
          "glm-5.4" = {
            capabilities = {
              input = [
                "text"
                "image"
                "video"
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
            name = "GLM 5.4 · ~9.2x usage · needs premium credits";
          };
          "gpt-6.2-astra" = {
            capabilities = {
              input = [
                "text"
                "image"
                "pdf"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 195000;
              input = 195000;
              output = 32768;
            };
            name = "GPT-6.2 Astra · ~51x usage · needs premium credits";
          };
          "gpt-6.3-astra" = {
            capabilities = {
              input = [
                "text"
                "image"
                "pdf"
                "audio"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 195000;
              input = 195000;
              output = 32768;
            };
            name = "GPT-6.3 Astra · ~51x usage · needs premium credits";
          };
          "gpt-oss-20b" = {
            capabilities = {
              input = [ "text" ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 131072;
              input = 131072;
              output = 32768;
            };
            name = "GPT-OSS 20B · ~0.2x usage";
          };
          "hy4-flash" = {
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
              context = 420000;
              input = 420000;
              output = 32768;
            };
            name = "Hy4 Flash · ~0.2x usage";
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
            name = "Inkling 2 Mini · ~0.5x usage · needs premium credits";
          };
          "kimi-k3.1-pro" = {
            capabilities = {
              input = [
                "text"
                "image"
                "video"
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
            name = "Kimi K3.1 Pro · premium credits · ~15x usage · needs premium credits";
          };
          "ling-3.0-flash" = {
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
            name = "Ling 3.0 Flash · ~0.1x usage";
          };
          "ling-3.1-flash" = {
            capabilities = {
              input = [ "text" ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 420000;
              input = 420000;
              output = 32768;
            };
            name = "Ling 3.1 Flash · ~0.3x usage";
          };
          "mimo-v2.6-flash" = {
            capabilities = {
              input = [
                "text"
                "image"
                "audio"
                "video"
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
            name = "MiMo V2.6 Flash (Xiaomi) · ~0.6x usage · needs premium credits";
          };
          "particle" = {
            limit = {
              context = 420000;
              input = 420000;
              output = 32768;
            };
            name = "Particle-1 · 🔥 Free Unlimited: limited time";
          };
          "qwen3.5-35b-darkbloom" = {
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Qwen3.5 35B (Darkbloom) · ~1.6x usage · needs premium credits";
          };
          "qwen3.6-plus-uncensored" = {
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Qwen 3.6 Plus Uncensored · ~24x usage · needs premium credits";
          };
          "qwen3.7-flash" = {
            capabilities = {
              input = [
                "text"
                "image"
                "video"
              ];
              output = [ "text" ];
              reasoning.supported = true;
              tools = true;
            };
            limit = {
              context = 185000;
              input = 185000;
              output = 32768;
            };
            name = "Qwen 3.7 Flash · ~0.7x usage";
          };
          "qwen4-35b-a3b" = {
            capabilities = {
              input = [
                "text"
                "image"
                "video"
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
            name = "✨ Qwen 4 35B A3B · ~0.3x usage · needs premium credits";
          };
          "solar-mini-4" = {
            limit = {
              context = 420000;
              input = 420000;
              output = 32768;
            };
            name = "Solar Mini 4 · ~0.3x usage";
          };
          "solar-pro-4" = {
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
            name = "Solar Pro 4 · ~0.9x usage · needs premium credits";
          };
          "ultra-ultra-fast-credits" = {
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Ultra Ultra Fast (credits) · ~2.6x usage · needs premium credits";
          };
          "uncensored-1.2" = {
            limit = {
              context = 262144;
              input = 262144;
              output = 32768;
            };
            name = "Uncensored 1.2 · ~24x usage · needs premium credits";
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
