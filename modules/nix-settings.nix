{ inputs, ... }:
{
  flake.modules.generic.nixSettings =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      nixpkgs.config.allowUnfree = true;

      nix = {
        registry = lib.mapAttrs (_: flake: { inherit flake; }) (
          lib.filterAttrs (_: lib.isType "flake") inputs
        );

        # nix.settings / optimise.automatic / nixPath etc. are managed by
        # Determinate on this Mac (nix.enable = false in the host). Keeping
        # only the registry, which home-manager also writes regardless.
      };

      environment.etc = lib.mkIf (!pkgs.stdenv.hostPlatform.isDarwin) (
        lib.mapAttrs' (name: value: {
          name = "nix/path/${name}";
          value.source = value.flake;
        }) config.nix.registry
      );
    };
}
