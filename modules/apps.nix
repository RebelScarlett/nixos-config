{ pkgs, inputs, ... }:

{
  # File manager (Thunar) with network and thumbnail support
  programs.thunar.enable = true;
  services.gvfs.enable = true;
  services.tumbler.enable = true;

  environment.systemPackages = [
    inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.sone.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.stellar.packages.${pkgs.stdenv.hostPlatform.system}.default
  ] ++ (with pkgs; [
    vim
    wget
    git
    gh
    discord
    telegram-desktop
    vscode
    tidal-hifi
    libreoffice-qt
    hunspell
    hunspellDicts.en_US
    imagemagick
    unzip
    fastfetch
  ]);
}
