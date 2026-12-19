{
  lib,
  pkgs,
  ...
}:
let
  tomlFormat = pkgs.formats.toml { };
  configToml = tomlFormat.generate "pedantix.toml" {
    formatter-command = [ (lib.getExe pkgs.nixfmt) ];
    args = {
      sort = true;
      first = [
        "config"
        "lib"
        "pkgs"
        "options"
        "modulesPath"
        "utils"
      ];
      last = [
        "<defaulted>"
        "..."
      ];
    };
    attrs = {
      sort = true;
      merge = true;
      first = [
        "imports"
        "options"
        "config"
        "enable"
        "package"
        "systemd"
      ];
      last = [ "meta" ];
    };
    lets.sort = true;
    inherits.sort = true;
  };

  pedantix = pkgs.writeShellScriptBin "pedantix" ''
    exec ${lib.getExe pkgs.pedantix} --config ${configToml} "$@"
  '';
in
{
  home.packages = [ pedantix ];
}
