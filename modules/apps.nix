{ pkgs, inputs, ... }:

{
  programs.thunar.enable = true;
  services.gvfs.enable = true;
  services.tumbler.enable = true;
  programs.steam.enable = true; 
  

  environment.systemPackages = [
    inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.sone.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.stellar.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ] ++ (with pkgs; [
    vim
    obsidian
    nodejs_24 
    wget
    git
    gh
    discord
    telegram-desktop
    signal-desktop
    vscode
    tidal-hifi
    libreoffice-qt
    hunspell
    hunspellDicts.en_US
    imagemagick
    unzip
    fastfetch
    xwayland-satellite
  ]);
}
