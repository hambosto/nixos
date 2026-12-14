{
  programs.keepassxc = {
    enable = true;
    settings = {
      Browser.Enabled = true;
      Browser.UpdateBinaryPath = false;
      FdoSecrets.Enabled = true;
      General = {
        MinimizeAfterUnlock = true;
      };
      GUI = {
        AdvancedSettings = true;
        ApplicationTheme = "dark";
        CompactMode = true;
        HidePasswords = true;
        LaunchAtStartup = true;
        MinimizeOnClose = true;
        MinimizeToTray = true;
        ShowTrayIcon = true;
      };
      Security = {
        LockDatabaseIdleSeconds = 18000;
      };
      SSHAgent.Enabled = false;
    };
  };
}
