{ pkgs, ... }:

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
}
