{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.pulseaudio ];
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };
}
