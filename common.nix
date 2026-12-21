{
  stdenv,
  fetchgit,
  autoPatchelfHook,
  makeWrapper,
  audiowaveform,
  ffmpeg,
  mpv-unwrapped,
  cairo,
  gdk-pixbuf,
  gtk3,
  zlib,
  pango,
  harfbuzz,
  libcxx,
  dbus,
  lib,
  unar,
  icon,
  variant,
  version,
  src,
  libappindicator,
  libdbusmenu-gtk3,
  at-spi2-core,
  fontconfig,
  glib-networking,
  webkitgtk_4_1,
  libsoup_3,
  makeDesktopItem,
  copyDesktopItems,
  enableVideoAssociation,
  enableAudioAssociation,
  ...
}:
let
  deps = [
    mpv-unwrapped
    cairo
    gdk-pixbuf
    gtk3
    dbus
    zlib
    pango
    harfbuzz
    libcxx
    unar
    audiowaveform
    ffmpeg
    libappindicator
    libdbusmenu-gtk3
    makeWrapper
    at-spi2-core
    fontconfig
    glib-networking
    webkitgtk_4_1
    libsoup_3
  ];

  icons = fetchgit {
    url = "https://codeberg.org/iWisp360/namida-icons";
    rev = "b1619fe8ae9af791249647b6e11f009b711484a0";
    hash = "sha256-rvf0Jc70CCO3b2hJUV9eEOitbHSHkcAGsikwgYIXQCY=";
  };
in
stdenv.mkDerivation {
  name = "namida${lib.optionalString (icon != "default") "-${icon}"}-${variant}";
  pname = "namida";
  inherit src version;
  nativeBuildInputs = [
    autoPatchelfHook
    copyDesktopItems
  ];

  desktopItems = [
    (import ./desktopFile.nix {
      inherit
        makeDesktopItem
        enableAudioAssociation
        enableVideoAssociation
        lib
        ;
    })
  ];

  buildInputs = deps;
  sourceRoot = ".";
  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,lib}
    cp * $out -rv

    ln -sv $out/namida $out/bin/namida
    ln -sv ${audiowaveform}/bin/audiowaveform $out/bin/audiowaveform
    ln -sv ${ffmpeg}/bin/ffmpeg $out/bin/ffmpeg
    ln -sv ${ffmpeg}/bin/ffprobe $out/bin/ffprobe

    if ! [ "${icon}" = "default" ]; then
      unar ${icons}/${icon}.tar.xz

      mv ${icon}/namida_icon_${icon}.128.png $out/share/icons/hicolor/128x128/apps/namida.png
      mv ${icon}/namida_icon_${icon}.256.png $out/share/icons/hicolor/256x256/apps/namida.png
      mv ${icon}/namida_icon_${icon}.512.png $out/share/icons/hicolor/512x512/apps/namida.png
    fi

    rm -rf $out/share/applications/*

    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/namida \
      --set GIO_EXTRA_MODULES "${glib-networking}/lib/gio/modules" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath deps}:$out/lib"
  '';

  meta = {
    description = "A Beautiful and Feature-rich Music & Video Player with Youtube Support, Built in Flutter";
    homepage = "https://github.com/namidaco/namida";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "namida";
    maintainers = with lib.maintainers; [
      iwisp360
    ];

    license = {
      shortName = "EULA";
      url = "https://github.com/namidaco/namida/blob/main/README.md";
      fullName = "End User License Agreement";
      free = false;
      redistributable = false;
    };

    platforms = [
      "x86_64-linux"
    ]
    ++ (lib.optionals (variant == "beta") [
      "aarch64-linux"
    ]);

    broken = false;
  };
}
