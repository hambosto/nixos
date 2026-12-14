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
  version = "1.3.4";

  src = fetchurl {
    hash = "sha256-Rl/9uEqf1R8ItWz0+rSuugytPcEOo4S1Q7wcy6GB+aQ=";
    url = "https://meetinglyai.com/download/Meetingly-${finalAttrs.version}-amd64.deb";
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

  dontBuild = true;
  dontConfigure = true;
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
      categories = [
        "Office"
        "AudioVideo"
      ];
      comment = "AI assistant for meetings and interviews";
      desktopName = "Meetingly";
      exec = "meetingly %U";
      genericName = "Meeting Assistant";
      icon = "meetingly";
      name = "meetingly";
      startupWMClass = "Meetingly";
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
