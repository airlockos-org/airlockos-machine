# User-owned NixOS settings for personal applications.
{ pkgs, ... }:
{
  # Independent enrollment exercises the Hermit route while usr-assistant keeps
  # its Linux recovery route. Shared VM integration persists this VM's own key.
  services.tailscale = {
    enable = true;
    extraUpFlags = [ "--ssh" ];
  };
  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 22 ];

  environment.systemPackages = with pkgs; [ ];
}
