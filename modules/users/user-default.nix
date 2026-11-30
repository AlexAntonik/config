{ host, ... }:
{
  users.users.root.hashedPassword = "!";
  users.mutableUsers = false;
  users.users.${host.username} = {
    isNormalUser = true;
    description = host.gitUsername;
  };
  nix.settings.allowed-users = [
    "root"
    host.username
  ];
}
