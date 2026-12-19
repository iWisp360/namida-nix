{ mkOption, types, ... }:
mkOption {
  default = { };
  type = types.submodule {
    options = {
      enableVideoAssociation = mkOption {
        type = types.bool;
        default = true;
        description = "Whether to make Namida selectable as a video player when opening video files";
      };

      enableAudioAssociation = mkOption {
        type = types.bool;
        default = true;
        description = "Whether to make Namida selectable as an audio player when opening audio files";
      };
    };
  };
}
