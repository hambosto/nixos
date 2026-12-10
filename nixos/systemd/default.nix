{
  imports = [
    ./coredump.nix
    ./network.nix
    ./oomd.nix
  ];

  systemd.suppressedSystemUnits = [
    "systemd-update-done.service"
    "systemd-journal-catalog-update.service"
    "systemd-journald-audit.socket"
    "systemd-hibernate-clear.service"
    "systemd-factory-reset-request.service"
    "lastlog2-import.service"
    "sleep-actions.service"
    "systemd-pstore.service"
    "systemd-update-utmp.service"
    "systemd-journal-flush.service"
  ];
}
