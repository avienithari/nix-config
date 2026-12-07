{ lib, config, pkgs, secrets, ... }:

let
  purge = pkgs.callPackage ./purge-pkg.nix { };
in
{
  age.secrets."purge-env".file = "${secrets}/purge-env.age";

  systemd.services.discord-purge = {
    description = "Discord purge bot";
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];

    environment = {
      TZ = config.time.timeZone;
    };

    serviceConfig = {
      ExecStart = lib.getExe purge;
      EnvironmentFile = config.age.secrets."purge-env".path;
      DynamicUser = true;
      Restart = "always";
    };
  };
}
