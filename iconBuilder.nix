{
  stdenv,
  icon,
  version,
  fetchurl,
  imagemagick,
  ...
}:
let
  icons = import ./nix/icons.nix;
  chosenIcon = icons.${icon}.icon;
  iconHash = icons.${icon}.hash;
in
stdenv.mkDerivation {
  pname = "namida-icon";
  name = "namida-icon-${icon}";
  inherit version;
  dontUnpack = true;
  dontBuild = true;
  src = fetchurl {
    url = "https://raw.githubusercontent.com/namidaco/namida/refs/heads/main/assets/${chosenIcon}";
    hash = iconHash;
  };

  buildInputs = [ imagemagick ];
  installPhase = ''
    for size in 128 256 512; do
      ICON_PATH=$out/share/icons/hicolor/''${size}x''${size}/apps;
      mkdir -p $ICON_PATH;
      magick $src -resize ''${size}x''${size} $ICON_PATH/namida.png;
    done
  '';
}
