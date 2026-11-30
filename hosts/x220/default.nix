# x220-laptop: ThinkPad X220 with KDE Plasma 6.
{ pkgs, username, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../common/base.nix
    ../common/desktop.nix
    ../common/tailscale.nix
    ../common/flatpaks.nix
    ../common/mounts.nix
    ../common/claude-code.nix
  ];

  # Added to fix issue with VMs in the latest kernel
  boot.kernelParams = [ "kvm.enable_virt_at_load=0" ];

  # Setup keyfile
  boot.initrd.secrets = {
    "/crypto_keyfile.bin" = null;
  };

  # Enable swap on luks
  boot.initrd.luks.devices."luks-987a0089-ccdb-435a-aa50-37e3efc23695" = {
    device = "/dev/disk/by-uuid/987a0089-ccdb-435a-aa50-37e3efc23695";
    keyFile = "/crypto_keyfile.bin";
  };

  # WARNING: nixos-pia writes these straight into the OpenVPN config in the
  # world-readable Nix store, and this repo is public. Never put real
  # credentials here; move them to sops-nix first.
  services.pia.enable = true;
  services.pia.authUserPass.username = "";
  services.pia.authUserPass.password = "";

  # KDE Plasma 6.
  services.xserver.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;

  users.users.${username} = {
    extraGroups = [ "vboxusers" ];
    packages = with pkgs; [
      kdePackages.kate
      dos2unix
    ];
  };

  virtualisation.virtualbox.host.enable = true;

  environment.systemPackages = with pkgs; [
    gimp-with-plugins
    kdePackages.kdenlive
    libreoffice
    quickemu
    sysbench
    unzip
    veracrypt
    vlc
    vscode-fhs
  ];

  # Leave at the release of the first install. Read the option docs before changing.
  system.stateVersion = "24.11";
}
