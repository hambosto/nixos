{
  lib,
  fetchFromGitHub,
  rustPlatform,
}:
rustPlatform.buildRustPackage {
  pname = "freepi-bridge";
  version = "unstable-2026-12-24";

  src = fetchFromGitHub {
    owner = "ihsan-ramadhan";
    repo = "freepi-bridge";
    rev = "d2adb613de396bd357dcd7aee5a6541e68bd0ca9";
    sha256 = "sha256-MJp89XRoEnBX/IM1bi81Rh/RHSM8ZGMvJnsFhRH2WVw=";
  };

  cargoHash = "sha256-b1KDH/ab64P0sAyhEUnbodO3swffeKEQDdk9JDKWvKw=";

  doCheck = false;

  meta = with lib; {
    description = "An OpenAI-compatible HTTP API for a freepi account: one static rust binary, no runtime, no extra services.";
    homepage = "https://github.com/ihsan-ramadhan/freepi-bridge";
    license = licenses.gpl3;
    mainProgram = "freepi-bridge";
    platforms = platforms.linux;
  };
}
