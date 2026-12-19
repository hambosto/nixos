{
  lib,
  autoPatchelfHook,
  cacert,
  copyDesktopItems,
  electron_45,
  fetchFromGitHub,
  fetchurl,
  makeDesktopItem,
  makeWrapper,
  nodejs,
  stdenv,
  stdenvNoCC,
  vulkan-loader,
  writableTmpDirAsHomeHook,
}:
let
  version = "1.3.5";

  src = fetchFromGitHub {
    owner = "iskandaryv";
    repo = "meetingly-ai";
    rev = "v${version}";
    hash = "sha256-CXZH3U+K4RNWo3XK+kGpEsxF4NRXjEHKRVcnJq1EGM4=";
  };

  transcribeSrc = fetchurl {
    url = "https://github.com/handy-computer/transcribe.cpp/releases/download/v0.2.4/transcribe-native-0.2.4-linux-x86_64-cpu-vulkan.tar.gz";
    hash = "sha256-KLIqUjoltB1Z/5EUe29581MwZjySwi5IPRXW9NwM/Jo=";
  };

  nodeModules = stdenvNoCC.mkDerivation {
    pname = "meetingly-modules";
    inherit src version;

    nativeBuildInputs = [
      nodejs
      writableTmpDirAsHomeHook
    ];

    env = {
      NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
    };

    dontConfigure = true;
    dontFixup = true;

    buildPhase = ''
      runHook preBuild
      cd app
      npm ci --ignore-scripts --no-audit --no-fund
      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall
      cp -R ./node_modules $out
      runHook postInstall
    '';

    outputHashAlgo = "sha256";
    outputHashMode = "recursive";
    outputHash = "sha256-Ac54TkCxUuuljeHXx3Tv40YK4zFJrpHSOgc7BWbMZq0=";
  };
in
stdenv.mkDerivation (finalAttrs: {
  pname = "meetingly";
  inherit version src;

  __structuredAttrs = true;
  sourceRoot = "${finalAttrs.src.name}/app";

  patches = [ ../patches/meetingly.patch ];

  nativeBuildInputs = [
    nodejs
    autoPatchelfHook
    makeWrapper
    copyDesktopItems
  ];

  buildInputs = [
    (lib.getLib stdenv.cc.cc)
    vulkan-loader
  ];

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

  configurePhase = ''
    runHook preConfigure
    cp -R ${nodeModules} node_modules
    runHook postConfigure
  '';

  preBuild = ''
    cp -r ${electron_45.dist} electron-dist
    chmod -R u+w electron-dist

    mkdir -p vendor/transcribe/linux-x64 tmp-transcribe
    tar xzf ${transcribeSrc} -C tmp-transcribe
    cp -a tmp-transcribe/*/. vendor/transcribe/linux-x64/
  '';

  buildPhase = ''
    runHook preBuild

    node node_modules/vite/bin/vite.js build

    node node_modules/electron-builder/out/cli/cli.js \
      --linux --dir --x64 \
      -c.electronDist=electron-dist \
      -c.electronVersion=${electron_45.version} \
      -c.npmRebuild=false

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/opt/Meetingly
    cp -r release/linux-unpacked/resources/. $out/opt/Meetingly/resources/

    koffi=$out/opt/Meetingly/resources/app.asar.unpacked/node_modules/koffi/build/koffi
    if [ -d "$koffi" ]; then
      for d in "$koffi"/*; do
        [[ $d == */linux_x64 ]] || rm -rf "$d"
      done
    fi

    install -Dm644 build/icon-1024.png \
      $out/share/icons/hicolor/512x512/apps/meetingly.png

    runHook postInstall
  '';

  postFixup = ''
    makeWrapper ${electron_45}/bin/electron $out/bin/meetingly \
      --add-flags $out/opt/Meetingly/resources/app.asar \
      --add-flags "--ozone-platform-hint=auto" \
      --add-flags "--password-store=gnome-libsecret" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ vulkan-loader ]}"
  '';

  meta = {
    description = "AI assistant for live meetings and interviews";
    homepage = "https://github.com/iskandaryv/meetingly-ai";
    license = lib.licenses.asl20;
    mainProgram = "meetingly";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.fromSource ];
  };
})
