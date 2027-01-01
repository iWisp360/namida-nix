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
  buildNumber = "270101000";
  version = "9.1.0-beta";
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
        "sha256-gZ3fwJIn1QU5WaQvc+Nra5gDlHoNT/WoqI8873hcfaI="
      else if system == "aarch64-linux" then
        "sha256-hCTFy2+riEI124NSc1xmflj/hhgZJTL2Khfv4ELb+EQ="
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
