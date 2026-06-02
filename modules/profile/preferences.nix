{
  flake.modules.generic.profile =
    {
      lib,
      pkgs,
      ...
    }:
    {
      options.profile = lib.mkOption {
        readOnly = true;
        type = lib.types.submodule {
          options = {
            email = lib.mkOption { type = lib.types.str; };
            fullName = lib.mkOption { type = lib.types.str; };
            gitKey = lib.mkOption { type = lib.types.str; };
            avatar = lib.mkOption { type = lib.types.path; };

            appearance = lib.mkOption {
              type = lib.types.submodule {
                options = {
                  catppuccin = lib.mkOption {
                    type = lib.types.submodule {
                      options = {
                        flavor = lib.mkOption { type = lib.types.str; };
                        accent = lib.mkOption { type = lib.types.str; };
                      };
                    };
                  };

                  fonts = lib.mkOption {
                    type = lib.types.submodule {
                      options = {
                        ui = lib.mkOption {
                          type = lib.types.submodule {
                            options = {
                              family = lib.mkOption { type = lib.types.str; };
                              size = lib.mkOption { type = lib.types.int; };
                              package = lib.mkOption { type = lib.types.package; };
                            };
                          };
                        };

                        monospace = lib.mkOption {
                          type = lib.types.submodule {
                            options = {
                              family = lib.mkOption { type = lib.types.str; };
                              package = lib.mkOption { type = lib.types.package; };
                              size = lib.mkOption { type = lib.types.int; };
                            };
                          };
                        };

                        terminal = lib.mkOption {
                          type = lib.types.submodule {
                            options = {
                              family = lib.mkOption { type = lib.types.str; };
                              package = lib.mkOption { type = lib.types.package; };
                              size = lib.mkOption {
                                type = lib.types.submodule {
                                  options = {
                                    darwin = lib.mkOption { type = lib.types.int; };
                                  };
                                };
                              };
                            };
                          };
                        };
                      };
                    };
                  };
                };
              };
            };
          };
        };
      };

      config.profile = {
        email = "gaute.hagen.hallingstad@hafslund.no";
        fullName = "Gaute Hagen Hallingstad";
        gitKey = "";
        avatar = ./avatar;

        appearance = {
          catppuccin = {
            flavor = "mocha";
            accent = "lavender";
          };

          fonts = {
            ui = {
              family = "Inter";
              size = 11;
              package = pkgs.inter;
            };

            monospace = {
              family = "JetBrainsMono Nerd Font Mono";
              package = pkgs.nerd-fonts.jetbrains-mono;
              size = 13;
            };

            terminal = {
              family = "MesloLGS Nerd Font";
              package = pkgs.nerd-fonts.meslo-lg;
              size = {
                darwin = 15;
              };
            };
          };
        };
      };
    };
}
