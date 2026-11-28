{ config, inputs, lib, ... }:

{
  imports = [
    inputs.home-manager.nixosModules.home-manager
  ];

  options.systemConfig.homeManager.sharedModules =
    lib.mkOption {
      type = lib.types.listOf lib.types.deferredModule;
      default = [];
      description = "Home Manager modules shared by all users.";
    };

  config = {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;

      sharedModules = config.systemConfig.homeManager.sharedModules;
    };
  };
}
