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
(writeShellApplication {
  name = "niri-swap-monitors";
  runtimeInputs = [ jq ];
  text = ''
    ws() { niri msg --json workspaces | jq -r "$1"; }
    here=$(ws '.[] | select(.is_focused) | .output')
    there=$(ws "[.[] | select(.is_active and .output != \"$here\")][0].output // empty")
    [ -n "$there" ] || exit 0
    id=$(ws ".[] | select(.is_active and .output == \"$there\") | .id")

    niri msg action move-workspace-to-monitor "$there"
    idx=$(ws ".[] | select(.id == $id) | .idx")
    [ -n "$idx" ] || exit 0
    niri msg action move-workspace-to-monitor --reference "$idx" "$here"
    niri msg action focus-monitor "$here"
    idx=$(ws ".[] | select(.id == $id) | .idx")
    [ -n "$idx" ] || exit 0
    niri msg action focus-workspace "$idx"
  '';
})
  ]);

  # Lets brightnessctl work without root
  services.udev.packages = [ pkgs.brightnessctl ];
}
