# { lib, pkgs, ... }:
{
  # systemd.user.services.freepi-bridge = {
  #   Install.WantedBy = [ "default.target" ];
  #   Service = {
  #     Environment = [
  #       "FREEPI_AUTO_UPDATE=off"
  #     ];
  #     ExecStart = "${lib.getExe pkgs.freepi-bridge} start";
  #     Restart = "on-failure";
  #     RestartSec = 5;
  #     WorkingDirectory = "%h";
  #   };
  #   Unit = {
  #     After = [ "network-online.target" ];
  #     Description = "FreePi OpenAI-compatible bridge";
  #   };
  # };
}
