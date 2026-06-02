{ config, ... }:
let
  inherit (config.flake.modules) darwin;
in
{
  configurations.darwin."AFC-IMC-K33H7QJ9KD".module = {
    imports = [
      darwin.base
      darwin.aerospace
    ];

    primaryUser = "gaute.hagen.hallingstad@hafslund.no";
    system.stateVersion = 6;
  };
}
