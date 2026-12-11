{
  services.journald.settings.Journal = {
    ForwardToConsole = false;
    ForwardToKMsg = false;
    ForwardToSyslog = false;
    ForwardToWall = false;
    Storage = "none";
  };
  services.logrotate.enable = false;
}
