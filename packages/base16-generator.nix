{
  lib,
  fetchFromGitHub,
  python314Packages,
}:

python314Packages.buildPythonApplication {
  pname = "base16-generator";
  version = "0.1.0";

  pyproject = true;

  src = fetchFromGitHub {
    owner = "hambosto";
    repo = "base16-generator";
    rev = "0398ac6f9783db1a5a648fc8594f0e4a867402e0";
    hash = "sha256-QunhCXXIi616R7DcOSJ662jeagtSkN2FImM7TKOnfac=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'requires = ["uv_build>=0.13.7,<0.14.0"]' \
                     'requires = ["setuptools"]' \
      --replace-fail 'build-backend = "uv_build"' \
                     'build-backend = "setuptools.build_meta"'
  '';

  build-system = with python314Packages; [
    setuptools
  ];

  dependencies = with python314Packages; [
    numpy
    pillow
  ];

  pythonImportsCheck = [
    "base16_generator"
  ];

  meta = {
    description = "Base16 palette from an image via OKLCH constrained k-means";
    homepage = "https://github.com/hambosto/base16-generator";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "base16-generator";
  };
}
