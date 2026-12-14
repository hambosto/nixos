{
  lib,
  stdenvNoCC,
  fetchzip,
}:
stdenvNoCC.mkDerivation {
  pname = "harmonyos-sans";
  version = "1.0"; # from font metadata

  src = fetchzip {
    hash = "sha256-c10AIlce3WSqzKI9cq9LoobRJHgbqnzBo/d958Acz/A=";
    stripRoot = false;
    url = "https://developer.huawei.com/images/download/general/HarmonyOS-Sans.zip";
  };

  doCheck = false;
  dontBuild = true;
  dontConfigure = true;
  dontFixup = true;
  dontPatch = true;

  installPhase = ''
    runHook preInstall

    install -Dm644 -t $out/share/fonts/truetype HarmonyOS\ Sans/HarmonyOS_Sans*/HarmonyOS_Sans_*.ttf

    runHook postInstall
  '';

  meta = {
    description = "HarmonyOS Sans font";
    homepage = "https://developer.huawei.com/consumer/cn/design/resource/";
    license = lib.licenses.unfree;
    platforms = lib.platforms.all;
  };
}
