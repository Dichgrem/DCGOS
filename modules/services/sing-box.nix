{
  hostname,
  lib,
  ...
}: let
  inherit (import ../../hosts/${hostname}/env.nix) SingBox;
in
  lib.mkIf SingBox {
    services.sing-box.enable = true;

    # Keep using the existing /etc/sing-box/config.json (settings defaults to {}).
    systemd.services.sing-box = {
      wantedBy = lib.mkForce [];

      serviceConfig = {
        AmbientCapabilities = ["CAP_NET_ADMIN" "CAP_NET_BIND_SERVICE" "CAP_DAC_OVERRIDE"];
        CapabilityBoundingSet = ["CAP_NET_ADMIN" "CAP_NET_BIND_SERVICE" "CAP_DAC_OVERRIDE"];
        NoNewPrivileges = true;
        Restart = "always";
        RestartSec = 5;
      };
    };
  }
