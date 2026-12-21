{
  callPackage,
  fetchurl,
  icon ? "default",
  enableVideoAssociation ? true,
  enableAudioAssociation ? true,
  stdenv,
  ...
}:
let
  buildNumber = "261219180";
  version = "8.9.0-beta";
  inherit (stdenv.hostPlatform) system;
  src = fetchurl {
    url =
      if system == "x86_64-linux" then
        "https://github.com/namidaco/namida-snapshots/releases/download/${version}%2B${buildNumber}/namida-v${version}.linux.tar.gz"
      else if system == "aarch64-linux" then
        "https://github.com/namidaco/namida-snapshots/releases/download/${version}%2B${buildNumber}/namida-v${version}.linux-aarch64.tar.gz"
      else
        throw "System not supported: ${system}";

    hash =
      if system == "x86_64-linux" then
        "sha256-4rU9EGy/ExFB0ydZ83IPc/V4urHilueGtZjJ4iLkKqw="
      else if system == "aarch64-linux" then
        "sha256-brMYBDXG7xsjzmNl2kHu48CE4vw7kvs0BOuOImP7ybY="
      else
        throw "System not supported: ${system}";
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
