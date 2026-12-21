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
  version = "8.6.7";
  inherit (stdenv.hostPlatform) system;
  src = fetchurl {
    url =
      if system == "x86_64-linux" then
        "https://github.com/namidaco/namida/releases/download/v${version}/namida-v${version}.linux.tar.gz"
      else
        throw "System not supported: ${system}";
    hash = "sha256-jK25vXgHUWd9Aeq9Msc9dOfakVNSf7d3U8Qy6XEQ2u4=";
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
