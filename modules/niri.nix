{ pkgs, inputs, ... }:

let #pulls noctalia from flake instead of nix packages
  noctalia = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  programs.niri.enable = true;

  environment.systemPackages = [
    noctalia
  ] ++ (with pkgs; [
    kitty
    brightnessctl
  ]);

  # Lets brightnessctl work without root
  services.udev.packages = [ pkgs.brightnessctl ];
}
