{ host, config, ... }:
{
  imports = [ ../../modules/secrets/agenix.nix ];
  
  age.secrets = {
    asus-sync-cert = {
      file = ../../modules/secrets/asus-sync-cert.pem.age;
      owner = host.username;
    };
    asus-sync-key = {
      file = ../../modules/secrets/asus-sync-key.pem.age;
      owner = host.username;
    };
  };

  services.syncthing = {
    enable = true;
    key = config.age.secrets.asus-sync-key.path;
    cert = config.age.secrets.asus-sync-cert.path;
    openDefaultPorts = true;
    dataDir = "/home/${host.username}/.local/share/syncthing";
    configDir = "/home/${host.username}/.config/syncthing";
    user = host.username;
    settings = {
      devices = {
        "dell" = {
          id = "DEEMPVX-NTNLLUM-IXRXV3N-47N6AB7-CETLFHL-5PXB25D-KT5HNL5-ZMQ4SQT";
        };
        "swprod" = {
          id = "PAZXHAF-J3ZFUS5-R576QL2-EOUCZJ3-RBY3YSV-QG5XGTU-JWQGARY-FOM4JQF";
        };
      };
      folders = {
        "Notes" = {
          path = "/home/${host.username}/notes";
          type = "sendonly";
          devices = [ "dell" ];
          ignorePermissions = true;
        };
        "Documents" = {
          path = "/home/${host.username}/Documents";
          type = "sendonly";
          devices = [ "dell" ];
          ignorePermissions = true;
        };
        "Videos" = {
          path = "/home/${host.username}/Videos";
          type = "sendonly";
          devices = [ "dell" ];
          ignorePermissions = true;
        };
        "Pictures" = {
          path = "/home/${host.username}/Pictures";
          type = "sendonly";
          devices = [ "dell" ];
          ignorePermissions = true;
        };
        "Backups" = {
          path = "/home/${host.username}/projects/prod/backup";
          type = "receiveonly";
          versioning = {
            type = "staggered";
            params = {
              cleanInterval = "3600";
              maxAge = "2764800";
            };
          };
          devices = [ "swprod" ];
          ignorePermissions = true;
        };
      };
    };
  };
}
