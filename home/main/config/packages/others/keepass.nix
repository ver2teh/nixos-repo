{ ... }:
{
  programs.keepassxc = {
    enable = true;
    autostart = true;

    settings = {
      FdoSecrets = {
        Enabled = true;
        ConfirmDeleteItem = true;
        ConfirmAccessItem = false;
      };

      General = {
        RememberLastDatabases = true;
        OpenPreviousDatabasesOnStartup = true;
        AutoSaveAfterEveryChange = true;
        AutoReloadOnChange = true;
      };

      Security = {
        LockDatabaseIdle = true;
        LockDatabaseIdleSeconds = 600;
        LockDatabaseScreenLock = true;
        ClearClipboardTimeout = 10;
      };

      Browser = {
        Enabled = true;
        UpdateBinaryPath = false;
      };

      GUI = {
        ShowTrayIcon = true;
        MinimizeToTray = true;
        MinimizeOnClose = true;
        MinimizeOnStartup = true;
      };
    };
  };
}
