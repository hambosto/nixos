{
  lib,
  fetchFromGitHub,
  rustPlatform,
}:
rustPlatform.buildRustPackage {
  pname = "freepi-bridge";
  version = "unstable-2026-11-30";

  src = fetchFromGitHub {
    owner = "ihsan-ramadhan";
    repo = "freepi-bridge";
    rev = "4082cf2218683f120dd8d45f20dae6d9a3a324e0";
    sha256 = "sha256-ai7ZqmLbGNtVXn1yRvm8K9YOSJufcuZfrzvn8cYAxdA=";
  };

  cargoHash = "sha256-2DSpLIzTgNsh8t1MMG++K18u05MtPPzoARcKG/hOpts=";

  doCheck = false;

  meta = with lib; {
    description = "An OpenAI-compatible HTTP API for a freepi account: one static rust binary, no runtime, no extra services.";
    homepage = "https://github.com/ihsan-ramadhan/freepi-bridge";
    license = licenses.gpl3;
    mainProgram = "freepi-bridge";
    platforms = platforms.linux;
  };
}
