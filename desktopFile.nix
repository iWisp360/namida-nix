{
  makeDesktopItem,
  lib,
  enableAudioAssociation,
  enableVideoAssociation,
  ...
}:
makeDesktopItem rec {
  type = "Application";
  name = "com.msob7y.namida";
  desktopName = "Namida";
  genericName = "Media Player";
  comment = "Media Player";
  exec = "namida %F";
  tryExec = "namida";
  icon = "namida";
  terminal = false;
  startupNotify = true;
  startupWMClass = name;
  categories =
    lib.optionals (enableAudioAssociation || enableVideoAssociation) [
      "AudioVideo"
    ]
    ++ lib.optionals enableAudioAssociation [ "Audio" ]
    ++ lib.optionals enableVideoAssociation [ "Video" ]
    ++ [ "Player" ];

  keywords = [
    "Music"
    "Video"
    "Youtube"
    "Media"
    "Player"
  ];

  mimeTypes =
    lib.optionals enableAudioAssociation [
      "application/ogg"
      "application/x-ogg"
      "application/x-cue"
      "application/x-extension-m4a"
      "application/x-ogm-audio"
      "application/x-shorten"
      "audio/aac"
      "audio/x-aac"
      "audio/vnd.dolby.heaac.1"
      "audio/vnd.dolby.heaac.2"
      "audio/aiff"
      "audio/x-aiff"
      "audio/m4a"
      "audio/x-m4a"
      "audio/mp1"
      "audio/x-mp1"
      "audio/mp2"
      "audio/x-mp2"
      "audio/mp3"
      "audio/x-mp3"
      "audio/mpeg"
      "audio/mpeg2"
      "audio/mpeg3"
      "audio/mpegurl"
      "audio/x-mpegurl"
      "audio/mpg"
      "audio/x-mpg"
      "audio/rn-mpeg"
      "audio/musepack"
      "audio/x-musepack"
      "audio/ogg"
      "audio/scpls"
      "audio/x-scpls"
      "audio/vnd.rn-realaudio"
      "audio/wav"
      "audio/x-pn-wav"
      "audio/x-pn-windows-pcm"
      "audio/x-realaudio"
      "audio/x-pn-realaudio"
      "audio/x-ms-wma"
      "audio/x-ms-asf"
      "audio/x-pls"
      "audio/x-wav"
      "audio/x-matroska"
      "audio/webm"
      "audio/vorbis"
      "audio/x-vorbis"
      "audio/x-vorbis+ogg"
      "audio/x-shorten"
      "audio/x-ape"
      "audio/x-wavpack"
      "audio/x-tta"
      "audio/AMR"
      "audio/ac3"
      "audio/eac3"
      "audio/amr-wb"
      "audio/flac"
      "audio/mp4"
      "audio/x-pn-au"
      "audio/3gpp"
      "audio/3gpp2"
      "audio/dv"
      "audio/opus"
      "audio/vnd.dts"
      "audio/vnd.dts.hd"
      "audio/x-adpcm"
      "audio/m3u"
      "audio/vnd.wave"
    ]
    ++ lib.optionals enableVideoAssociation [
      "application/mxf"
      "application/sdp"
      "application/smil"
      "application/x-smil"
      "application/streamingmedia"
      "application/x-streamingmedia"
      "application/vnd.rn-realmedia"
      "application/vnd.rn-realmedia-vbr"
      "application/x-extension-mp4"
      "application/vnd.ms-asf"
      "application/x-matroska"
      "application/x-ogm"
      "application/x-ogm-video"
      "application/x-mpegurl"
      "application/vnd.apple.mpegurl"
      "video/mpeg"
      "video/x-mpeg2"
      "video/x-mpeg3"
      "video/mp4v-es"
      "video/x-m4v"
      "video/mp4"
      "video/divx"
      "video/vnd.divx"
      "video/msvideo"
      "video/x-msvideo"
      "video/ogg"
      "video/quicktime"
      "video/vnd.rn-realvideo"
      "video/x-ms-afs"
      "video/x-ms-asf"
      "video/x-ms-wmv"
      "video/x-ms-wmx"
      "video/x-ms-wvxvideo"
      "video/x-avi"
      "video/avi"
      "video/x-flic"
      "video/fli"
      "video/x-flc"
      "video/flv"
      "video/x-flv"
      "video/x-theora"
      "video/x-theora+ogg"
      "video/x-matroska"
      "video/mkv"
      "video/webm"
      "video/x-ogm"
      "video/x-ogm+ogg"
      "video/mp2t"
      "video/vnd.mpegurl"
      "video/3gp"
      "video/3gpp"
      "video/3gpp2"
      "video/dv"
      "video/vnd.avi"
    ];
}
