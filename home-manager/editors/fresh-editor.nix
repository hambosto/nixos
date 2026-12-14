{ lib, pkgs, ... }:
{
  programs.fresh-editor = {
    enable = false;
    settings = {
      editor = {
        completion_popup_auto_show = true;
        cursor_jump_animation = false;
        cursor_style = "steady_bar";
        diagnostics_inline_text = true;
        indentation_guide = "all";
        indentation_guide_glyph = "╎";
        line_wrap = false;
        nerd_font_icons = true;
        restore_previous_session = false;
      };

      languages = {
        nix = {
          format_on_save = true;
          formatter = {
            command = lib.getExe pkgs.nixfmt;
            stdin = true;
          };
        };
      };

      lsp = {
        nix = {
          command = lib.getExe pkgs.nixd;
          enabled = true;
        };
      };
      plugins = {
        agent_discovery.enabled = false;
        agent_sessions.enabled = false;
        agent_sessions_claude_code.enabled = false;
        agent_sessions_codex.enabled = false;
        agent_sessions_multiplexers.enabled = false;
        dashboard.enabled = false;
        devcontainer.enabled = false;
        k8s-workspace.enabled = false;
        live_sessions.enabled = false;
        orchestrator.enabled = false;
        welcome.enabled = false;
        welcome_screen.enabled = false;
      };
      theme = "dark";
    };
  };
}
