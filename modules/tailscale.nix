{ pkgs, config, ... }:
{
  networking.firewall.trustedInterfaces = [ "tailscale0" ];

  services.tailscale = {
    enable = true;
    package = pkgs.tailscale;
    extraSetFlags = [ "--operator=${config.host.username}" ];
  };
}
