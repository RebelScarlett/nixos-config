{ ... }:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    # Optional: lets some devices (headphones, mice) report their battery level
    settings.General.Experimental = true;
  };
}
