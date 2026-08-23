{ config, lib, pkgs, ... }:

let
  cfg = config.services."9router";
in
{
  # ── Options ────────────────────────────────────────────────────────────
  options.services."9router" = with lib; {
    enable = mkEnableOption "the 9Router AI gateway server";

    package = mkOption {
      type = types.package;
      default = pkgs."9router";
      defaultText = literalExpression ''pkgs."9router"'';
      description = "The 9router package to run.";
    };

    user = mkOption {
      type = types.str;
      default = "mnf";
      description = "User the 9router server runs as.";
    };

    port = mkOption {
      type = types.port;
      default = 20128;
      description = "TCP port the dashboard and /v1 API listen on.";
    };

    host = mkOption {
      type = types.str;
      default = "127.0.0.1";
      description = "Address to bind. Defaults to localhost (not network-exposed).";
    };

    dataDir = mkOption {
      type = types.path;
      default = "/var/lib/9router";
      description = "State directory (database, logs, configuration).";
    };

    openFirewall = mkOption {
      type = types.bool;
      default = false;
      description = "Open the service port in the firewall. Only relevant if host is a public interface.";
    };

    initialPassword = mkOption {
      type = types.str;
      default = "123456";
      description = ''
        Initial admin password applied on first boot, before a password is set
        in the dashboard. It is only written when the secrets file does not yet
        exist, so later rebuilds never overwrite a password you changed via the
        UI. Once a password is stored in the database, this value is ignored.
        Keep it at the default only for localhost-bound installs.
      '';
    };
  };

  # ── Implementation ─────────────────────────────────────────────────────
  config = lib.mkIf cfg.enable {
    # Make the module self-sufficient: ensure the chosen user exists.
    # mkDefault so a host's explicit user definition still wins.
    users.users.${cfg.user}.isNormalUser = lib.mkDefault true;

    # One-shot that creates the state dir and generates *stable* secrets on
    # first boot, then writes them to a systemd EnvironmentFile. Secrets are
    # generated once and persisted, so they survive reboots and rebuilds.
    systemd.services."9router-secrets" = {
      description = "Generate 9Router secrets";
      wantedBy = [ "9router.service" ];
      before = [ "9router.service" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };
      script = ''
        mkdir -p "${cfg.dataDir}/secrets"
        chown "${cfg.user}": "${cfg.dataDir}" "${cfg.dataDir}/secrets"

        gen() {
          local key="$1" len="$2"
          if [ ! -e "${cfg.dataDir}/secrets/$key" ]; then
            tr -dc 'A-Za-z0-9' < /dev/urandom | head -c "$len" > "${cfg.dataDir}/secrets/$key"
            chmod 600 "${cfg.dataDir}/secrets/$key"
          fi
        }
        gen JWT_SECRET 48
        gen API_KEY_SECRET 48
        gen MACHINE_ID_SALT 48

        # Initial admin password: only written on first boot (file absent).
        if [ ! -e "${cfg.dataDir}/secrets/INITIAL_PASSWORD" ]; then
          printf '%s' "${cfg.initialPassword}" > "${cfg.dataDir}/secrets/INITIAL_PASSWORD"
          chmod 600 "${cfg.dataDir}/secrets/INITIAL_PASSWORD"
        fi

        {
          echo "JWT_SECRET=$(cat "${cfg.dataDir}/secrets/JWT_SECRET")"
          echo "API_KEY_SECRET=$(cat "${cfg.dataDir}/secrets/API_KEY_SECRET")"
          echo "MACHINE_ID_SALT=$(cat "${cfg.dataDir}/secrets/MACHINE_ID_SALT")"
          echo "INITIAL_PASSWORD=$(cat "${cfg.dataDir}/secrets/INITIAL_PASSWORD")"
        } > "${cfg.dataDir}/secrets/env"
        chmod 600 "${cfg.dataDir}/secrets/env"
        chown -R "${cfg.user}": "${cfg.dataDir}/secrets"
      '';
    };

    systemd.services."9router" = {
      description = "9Router AI gateway";
      after = [ "network.target" "9router-secrets.service" ];
      requires = [ "9router-secrets.service" ];
      wantedBy = [ "multi-user.target" ];

      environment = {
        NODE_ENV = "production";
        PORT = toString cfg.port;
        HOSTNAME = cfg.host;
        DATA_DIR = cfg.dataDir;
        NEXT_PUBLIC_BASE_URL = "http://localhost:${toString cfg.port}";
        REQUIRE_API_KEY = "false";
        NEXT_TELEMETRY_DISABLED = "1";
      };

      serviceConfig = {
        ExecStart = "${cfg.package}/bin/9router-server";
        EnvironmentFile = "${cfg.dataDir}/secrets/env";
        # Only set User; let systemd use the user's primary group (NixOS normal
        # users have group "users", not a group named after the user). An
        # explicit non-existent Group= makes systemd fail with 216/GROUP.
        User = cfg.user;
        WorkingDirectory = cfg.dataDir;
        StateDirectory = "9router";
        StateDirectoryMode = "0700";
        Restart = "on-failure";
        RestartSec = 5;
        NoNewPrivileges = true;
        ProtectSystem = "strict";
        ProtectHome = true;
        PrivateTmp = true;
        # The server reads its store paths (read-only) and writes only to dataDir.
        ReadWritePaths = [ cfg.dataDir ];
      };
    };

    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
  };
}
