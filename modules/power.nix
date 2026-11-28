{ ... }:

{
  # Battery information (Noctalia reads this for the battery widget)
  services.upower.enable = true;

  # Performance / balanced / power-saver modes
  services.power-profiles-daemon.enable = true;

  # Framework firmware updates (BIOS and other components)
  services.fwupd.enable = true;

  # Hibernate
  boot.resumeDevice = "/dev/disk/by-uuid/d2c310c9-5743-47ef-9a48-4ae858e43a38";
}
