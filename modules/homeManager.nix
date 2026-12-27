{ config, lib, dendriteInputs, ... }:

let
  cfg = config.dendrite.homeManager;
in
{
  options.dendrite.homeManager = {
		users = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Users that get a Home Manager configuration.";
    };

    sharedModules = lib.mkOption {
      type = lib.types.listOf lib.types.deferredModule;
      default = [ ];
      description = "Home Manager modules shared by all users.";
    };
  };

  config.home-manager = {
    useGlobalPkgs = lib.mkDefault true;
    useUserPackages = lib.mkDefault true;
    sharedModules = cfg.sharedModules;
    users = lib.genAttrs cfg.users (_: { });
  };
}
