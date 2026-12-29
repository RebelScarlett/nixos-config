{ pkgs, lib, ... }:

{
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_18;
    ensureDatabases = [ "rebelscarlett" ];
    ensureUsers = [{
      name = "rebelscarlett";
      ensureDBOwnership = true;
      ensureClauses.createdb = true;
    }];
  };

  # Installed, but don't start at boot. Start manually when needed.
  systemd.services.postgresql.wantedBy = lib.mkForce [ ];

}
