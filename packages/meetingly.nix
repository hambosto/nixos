{
  lib,
  stdenv,
  fetchurl,
  dpkg,
  asar,
  autoPatchelfHook,
  makeWrapper,
  copyDesktopItems,
  makeDesktopItem,
  electron,
  vulkan-loader,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "meetingly";
  version = "1.3.3";

  src = fetchurl {
    url = "https://meetinglyai.com/download/Meetingly-${finalAttrs.version}-amd64.deb";
    hash = "sha256-ch/1u9Y0OdUOFjTFD1CVKlcVkuGgf8jXOhSIa94Atls=";
  };

  nativeBuildInputs = [
    dpkg
    asar
    autoPatchelfHook
    makeWrapper
    copyDesktopItems
  ];

  buildInputs = [
    stdenv.cc.cc.lib
    vulkan-loader
  ];

  runtimeDependencies = [
    vulkan-loader
  ];

  dontConfigure = true;
  dontBuild = true;
  dontStrip = true;

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb -x $src .
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    res=opt/Meetingly/resources
    app=$out/lib/meetingly

    mkdir -p $app/build $app/vendor/transcribe $out/lib/transcribe $out/share

    asar extract $res/app.asar $app

    cp -a $res/transcribe/. $out/lib/transcribe/
    ln -s $out/lib/transcribe $app/vendor/transcribe/linux-x64
    cp $res/tray.png $app/build/tray.png

    for d in $app/node_modules/koffi/build/koffi/*; do
      [[ $d == */linux_x64 ]] || rm -r "$d"
    done

    install -Dm644 usr/share/icons/hicolor/1024x1024/apps/meetingly.png \
      $out/share/icons/hicolor/512x512/apps/meetingly.png

    makeWrapper ${lib.getExe electron} $out/bin/meetingly \
      --add-flags $app \
      --add-flags "--ozone-platform-hint=auto" \
      --add-flags "--password-store=gnome-libsecret"

    runHook postInstall
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "meetingly";
      desktopName = "Meetingly";
      genericName = "Meeting Assistant";
      comment = "AI assistant for meetings and interviews";
      exec = "meetingly %U";
      icon = "meetingly";
      startupWMClass = "Meetingly";
      categories = [
        "Office"
        "AudioVideo"
      ];
    })
  ];

  meta = {
    description = "AI assistant for live meetings and interviews";
    homepage = "https://github.com/iskandaryv/meetingly-ai";
    license = lib.licenses.asl20;
    mainProgram = "meetingly";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
