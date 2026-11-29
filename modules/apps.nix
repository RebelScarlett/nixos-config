{ pkgs, inputs, ... }:

{
  environment.systemPackages = [
    inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.default
  ] ++ (with pkgs; [
    vim
    wget
    git
    gh
  ]);
}
