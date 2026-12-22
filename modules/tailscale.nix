{ config, ... }:
{
  networking.firewall.trustedInterfaces = [ "tailscale0" ];

  services.tailscale = {
    enable = true;
    extraSetFlags = [ "--operator=${config.host.username}" ];
  };
}
