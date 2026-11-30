# nixos-desktop: old desktop running Hyprland (no longer in daily use).
{ pkgs, username, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../common/base.nix
    ../common/desktop.nix
    ../common/tailscale.nix
    ../common/flatpaks.nix
    ../common/mounts.nix
  ];

  # Issue with kernel 6.12 and VirtualBox. Adding this line should fix it.
  boot.kernelParams = [ "kvm.enable_virt_at_load=0" ];

  boot.initrd.luks.devices."luks-c80a7c0c-abc8-4c61-b0ee-88ebddf4691e".device =
    "/dev/disk/by-uuid/c80a7c0c-abc8-4c61-b0ee-88ebddf4691e";

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Firefox comes from Home Manager instead.
  programs.firefox.enable = false;

  users.users.${username}.extraGroups = [ "vboxusers" ];

  virtualisation.virtualbox.host.enable = true;

  environment.systemPackages = with pkgs; [
    gimp-with-plugins
    kdePackages.kdenlive
    libreoffice
    quickemu
    sysbench
    unzip
    vscode-fhs
    vlc
    veracrypt

    foot
    kitty
    waybar
    hyprpaper
  ];

  # Leave at the release of the first install. Read the option docs before changing.
  system.stateVersion = "25.05";
}
