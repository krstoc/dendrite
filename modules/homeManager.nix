{ config, lib, inputs, ... }:

let
  cfg = config.dendrite.homeManager;
in
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  options.dendrite.homeManager = {
    sharedModules = lib.mkOption {
      type = lib.types.listOf lib.types.deferredModule;
      default = [];
      description = "Home Manager modules shared by all users.";
    };

    users = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
      description = "Users that get a Home Manager configuration.";
    };
  };

  config.home-manager = {
    useGlobalPkgs = lib.mkDefault true;
    useUserPackages = lib.mkDefault true;
    sharedModules = cfg.sharedModules;
    users = lib.genAttrs cfg.users (_: { });
  };
}
