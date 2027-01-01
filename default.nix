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
  version = "9.1.0";
  inherit (stdenv.hostPlatform) system;
  src = fetchurl {
    url =
      if system == "x86_64-linux" then
        "https://github.com/namidaco/namida/releases/download/v${version}/namida-v${version}.linux.tar.gz"
      else if system == "aarch64-linux" then
        "https://github.com/namidaco/namida/releases/download/v${version}/namida-v${version}.linux-aarch64.tar.gz"
      else
        throw "System not supported: ${system}";
    hash =
      if system == "x86_64-linux" then
        "sha256-ac2oqR1Jez86CHyheJ8Q0jE9yjO4n76pXrzd6XolPbY="
      else if system == "aarch64-linux" then
        "sha256-oHX5ulVnBHSJ2ddDcqBiHlpsp7MibpyyBY2p7VX2OB8="
      else
        throw "System not supported: ${system}";
  };

  variant = "stable";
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
