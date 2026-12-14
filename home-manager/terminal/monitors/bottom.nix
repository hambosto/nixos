{ config, ... }:
{
  programs.bottom = {
    enable = false;
    settings = {
      flags.battery = true;
      network_graph.use_bytes = true;
      processes = {
        default_memory_value = true;
        default_tree = false;
        hide_k_threads = true;
      };
      styles = with config.lib.stylix.colors.withHashtag; {
        battery = {
          high_battery_color = base0B;
          low_battery_color = base08;
          medium_battery_color = base0A;
        };
        cpu = {
          all_entry_color = base0C;
          avg_entry_color = base08;
          cpu_core_colors = [
            base08
            base09
            base0A
            base0B
            base0C
            base0D
            base0E
          ];
        };
        graphs.graph_color = base05;
        legend_text.color = base05;
        memory = {
          arc_color = base0D;
          cache_color = base08;
          gpu_colors = [
            base0C
            base0E
            base08
            base09
            base0A
            base0B
          ];
          ram_color = base0B;
          swap_color = base09;
        };
        network = {
          rx_color = base0B;
          rx_total_color = base0D;
          tx_color = base08;
          tx_total_color = base0B;
        };
        tables.headers.color = base06;
        widgets = {
          bg_color = base00;
          border_color = base03;
          disabled_text.color = base02;
          selected_border_color = base0D;
          selected_text = {
            bg_color = base03;
            color = base0D;
          };
          text.color = base05;
          widget_title.color = base05;
        };
      };
    };
  };
}
