{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf config.programs.opencode.enable {
  home.packages = [ pkgs.rtk ];

  xdg.configFile."opencode/plugins/rtk.ts".source = "${pkgs.rtk.src}/hooks/opencode/rtk.ts";
}
