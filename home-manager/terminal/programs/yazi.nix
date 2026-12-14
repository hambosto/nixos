{ lib, pkgs, ... }:
{
  programs.yazi = {
    enable = true;
    enableFishIntegration = true;

    keymap = {
      mgr.prepend_keymap = [
        {
          desc = "Permanently delete selected files";
          on = "d";
          run = "remove --permanently";
        }
        {
          desc = "Maximize or restore the preview pane";
          on = "T";
          run = "plugin toggle-pane max-preview";
        }
        {
          desc = "Chmod on selected files";
          on = [
            "c"
            "m"
          ];
          run = "plugin chmod";
        }
        {
          desc = "Mount Disk";
          on = "M";
          run = "plugin mount";
        }
        {
          desc = "Smart filter";
          on = "F";
          run = "plugin smart-filter";
        }
        {
          desc = "Archive selected files";
          on = [
            "c"
            "a"
            "a"
          ];
          run = "plugin compress";
        }
        {
          desc = "Archive selected files (password)";
          on = [
            "c"
            "a"
            "p"
          ];
          run = "plugin compress -p";
        }
        {
          desc = "Archive selected files (password+header)";
          on = [
            "c"
            "a"
            "h"
          ];
          run = "plugin compress -ph";
        }
        {
          desc = "Archive selected files (compression level)";
          on = [
            "c"
            "a"
            "l"
          ];
          run = "plugin compress -l";
        }
        {
          desc = "Archive selected files (password+header+level)";
          on = [
            "c"
            "a"
            "u"
          ];
          run = "plugin compress -phl";
        }
      ];
    };
    plugins = {
      chmod = pkgs.yaziPlugins.chmod;
      compress = pkgs.yaziPlugins.compress;
      full-border = {
        package = pkgs.yaziPlugins.full-border;
        setup = true;
      };
      mount = pkgs.yaziPlugins.mount;
      smart-filter = pkgs.yaziPlugins.smart-filter;
      starship = {
        package = pkgs.yaziPlugins.starship;
        setup = true;
      };
      toggle-pane = pkgs.yaziPlugins.toggle-pane;
    };

    settings = {
      input.cursor_blink = true;
      log.enabled = false;
      mgr = {
        show_hidden = true;
        sort_by = "natural";
        sort_dir_first = true;
        sort_reverse = false;
      };
      opener = {
        edit = [
          {
            block = true;
            for = "unix";
            run = "${lib.getExe pkgs.helix} %s";
          }
        ];
        open = [
          {
            desc = "open";
            run = "${lib.getExe' pkgs.xdg-utils "xdg-open"} %s";
          }
        ];
        play = [
          {
            for = "unix";
            orphan = true;
            run = "${lib.getExe pkgs.mpv} %s";
          }
        ];
      };
      preview.wrap = "yes";
    };
    shellWrapperName = "y";
  };
}
