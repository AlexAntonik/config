{ host, config, ... }:
{
  virtualisation.oci-containers.backend = "docker";

  age.secrets.hermes-env = {
    file = ../../modules/secrets/dell-hermes-env.age;
    owner = "root";
    group = "root";
    mode = "0400";
  };

  virtualisation.oci-containers.containers.hermes = {
    # Stable release
    image = "nousresearch/hermes-agent:v1.1.1@sha256:ddd4943cdf27b97202d3d045490bc4413cddfffd7d91ba7b04f06964b977ec6f";
    cmd = [
      "gateway"
      "run"
    ];

    volumes = [ "/mnt/storage/hermes:/opt/data" ];

    environmentFiles = [ config.age.secrets.hermes-env.path ];

    ports = [
      "127.0.0.1:8642:8642" # OpenAI-compatible API / health (API_SERVER_ENABLED)
      # "127.0.0.1:9120:9120" # Webapp when enabled in config.yaml
    ];

    extraOptions = [
      "--memory=4g"
      "--cpus=2"
      "--shm-size=1g" # Chromium needs shared memory for browser tools
    ];

    environment = {
      TZ = host.timeZone;
      HERMES_TIMEZONE = host.timeZone; # Cron scheduling and system prompt clock

      # On a fresh volume the s6 boot reconciler starts the default gateway only when
      # run intent is recorded; seed it on first boot (existing state always wins).
      HERMES_GATEWAY_BOOTSTRAP_STATE = "running";

      # Reachable through the loopback-published 8642 port; still requires API_SERVER_KEY.
      API_SERVER_HOST = "0.0.0.0";
    };
  };

  systemd.tmpfiles.rules = [ "d /mnt/storage/hermes 0700 10000 10000 -" ];

  systemd.services.docker-hermes.unitConfig.RequiresMountsFor = [ "/mnt/storage" ];
}
