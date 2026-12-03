{ ... }:

{
  # Battery information (Noctalia reads this for the battery widget)
  services.upower.enable = true;

  # Performance / balanced / power-saver modes
  services.power-profiles-daemon.enable = true;
  systemd.services.power-profiles-daemon.environment.POWER_PROFILE_DAEMON_ACTION_BLOCK = "amdgpu_panel_power";

  # Framework firmware updates (BIOS and other components)
  services.fwupd.enable = true;

  # Hibernate
  boot.resumeDevice = "/dev/disk/by-uuid/d2c310c9-5743-47ef-9a48-4ae858e43a38";
  services.logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
  systemd.sleep.settings.Sleep.HibernateDelaySec = "1h";
}
