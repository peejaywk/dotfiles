# homer: headless server running Docker containers.
{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../common/base.nix
    ../common/tailscale.nix
    ../common/mounts.nix
    ../common/ssh.nix
    ../common/claude-code.nix
  ];

  # Traffic arriving over Tailscale is trusted. SSH stays open on the LAN too.
  # Note: ports published by Docker bypass this firewall; bind them to
  # 127.0.0.1 or the Tailscale IP in the compose files.
  networking.firewall.trustedInterfaces = [ "tailscale0" ];

  environment.systemPackages = with pkgs; [
    vim
    sqlite-utils
  ];

  # Leave at the release of the first install. Read the option docs before changing.
  system.stateVersion = "24.11";
}
