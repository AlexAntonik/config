{ pkgs, host, ... }: {
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
  };
  users.users.${host.username}.extraGroups = [ "wireshark" ];
}
