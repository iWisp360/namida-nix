{
  config,
  lib,
  home-manager,
  pkgs,
  osConfig,
  ...
}:
let
  cfg = config.programs.namida;
  helpers = import ./helpers.nix {
    inherit lib;
    inherit (pkgs) jq;
  };
in
{
  options.programs.namida = with lib; {
    enable = mkEnableOption "Namida";
    useBetaPackage = mkEnableOption "Namida Snapshots(Beta)";
    package = mkOption {
      type = types.package;
      default = pkgs.callPackage (if cfg.useBetaPackage then ../beta.nix else ../default.nix) {
        inherit (cfg) icon;
        inherit (cfg.desktop) enableVideoAssociation enableAudioAssociation;
      };

      description = "Namida package to use";
    };

    icon =
      let
        icons = builtins.attrNames (import ./icons.nix);
      in
      mkOption {
        type = types.enum (icons ++ [ "default" ]);

        default = "default";
        description = "Icon to use";
      };

    settingsRaw = mkOption {
      default = {
        enable = false;
        merge = true;
        config = { };
      };

      type = types.submodule {
        options = {
          enable = mkEnableOption "json values in the config directly rather than in programs.namida.settings";
          merge = mkEnableOption "merging rawSettings with programs.namida.settings";
          config = mkOption {
            type = types.attrset;
          };
        };
      };
    };

    desktop = import ./desktop.nix { inherit types mkOption; };
    settings = mkOption {
      default.enable = false;

      type = types.submodule {
        options = {
          enable = mkEnableOption "Namida configuration through home manager";
          appearance = import ./appearance.nix { inherit types mkOption; };
          indexer = import ./indexer.nix { inherit types mkOption config; };
          customization = import ./customization.nix { inherit types mkOption; };
          language = import ./language.nix { inherit types mkOption osConfig; };
          backup = import ./backup.nix { inherit config types mkOption; };
          cacheSizes = import ./cacheSizes.nix { inherit types mkOption; };
          player = import ./player.nix { inherit types mkOption; };
          misc = import ./misc.nix { inherit types mkOption mkEnableOption; };
        };
      };
    };
  };

  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion =
          cfg.settings.misc.jellysInvasion.colors.enable -> cfg.settings.misc.jellysInvasion.enable;
        message = "Don't enable the jellies color palette if jellies are disabled";
      }
    ];

    home = {
      packages = [ cfg.package ];
      activation.namidaPatchConf = lib.mkIf cfg.settings.enable (
        home-manager.lib.hm.dag.entryAfter
          [
            "writeBoundary"
          ]
          ''
            mkdir -p ${config.home.homeDirectory}/.namida
            ${helpers.settingsWriteScript "${config.home.homeDirectory}/.namida/namida_settings.json" (
              import ./jsonText.nix {
                inherit cfg lib;
                inherit (pkgs) jq;
              }
            )}

            ${helpers.settingsWriteScript "${config.home.homeDirectory}/.namida/namida_settings_extra.json" (
              import ./jsonTextExtras.nix { inherit cfg lib; }
            )}
          ''
      );
    };
  };
}
