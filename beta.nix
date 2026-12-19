{
  callPackage,
  fetchurl,
  icon ? "default",
  enableVideoAssociation ? true,
  enableAudioAssociation ? true,
  ...
}:
let
  buildNumber = "261203171";
  version = "8.8.0-beta";
  src = fetchurl {
    url = "https://github.com/namidaco/namida-snapshots/releases/download/${version}%2B${buildNumber}/namida-v${version}.linux.tar.gz";
    hash = "sha256-4rU9EGy/ExFB0ydZ83IPc/V4urHilueGtZjJ4iLkKqw=";
  };

  variant = "beta";
in
callPackage ./common.nix {
  inherit
    version
    variant
    src
    icon
    enableVideoAssociation
    enableAudioAssociation
    ;
}
