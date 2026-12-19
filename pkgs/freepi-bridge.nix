{
  lib,
  fetchFromGitHub,
  rustPlatform,
}:
rustPlatform.buildRustPackage {
  pname = "freepi-bridge";
  version = "unstable-2026-12-13";

  src = fetchFromGitHub {
    owner = "ihsan-ramadhan";
    repo = "freepi-bridge";
    rev = "a2042b9219b53746c3de5b9d94f57724b1d5634e";
    sha256 = "sha256-m+qfAiR75jU3xWBb4bwjcKpTROXi9ucyvXWVGWhVwF8=";
  };

  cargoHash = "sha256-X3Y7Uawnbw8IhPu6e5GP94YtKmf3yv1uBqgwp3Krzbg=";

  doCheck = false;

  meta = with lib; {
    description = "An OpenAI-compatible HTTP API for a freepi account: one static rust binary, no runtime, no extra services.";
    homepage = "https://github.com/ihsan-ramadhan/freepi-bridge";
    license = licenses.gpl3;
    mainProgram = "freepi-bridge";
    platforms = platforms.linux;
  };
}
