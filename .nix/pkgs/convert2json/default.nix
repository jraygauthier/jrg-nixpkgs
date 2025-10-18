{
  lib,
  fetchFromGitHub,
  rustPlatform,
}:

rustPlatform.buildRustPackage rec {
  pname = "convert2json";
  version = "2.3.6";

  src = fetchFromGitHub {
    owner = "simonrupf";
    repo = "convert2json";
    rev = version;
    hash = "sha256-sJrVRDrILYhW2XZ+GYb0HwlJamiT4jMJm2wxvuY0Shc=";
  };
  cargoHash = "sha256-oB8bAAz2OEquqTVozLopiuCredn3+xjablmPL2HDk1E=";

  meta = with lib; {
    description = "Utilities to convert CSV, INI, RSV, TOML, XML & YAML into JSON";
    homepage = "https://github.com/simonrupf/convert2json";
    license = licenses.mit;
    platforms = platforms.all;
    maintainers = [ lib.maintainers.jraygauthier ];
  };
}
