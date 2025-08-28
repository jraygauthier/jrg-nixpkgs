{
  lib,
  fetchFromGitHub,
  gnupg,
  makeWrapper,
  rustPlatform,
}:

rustPlatform.buildRustPackage rec {
  pname = "pass-secret-service-rust";
  version = "0.4.1";

  src = fetchFromGitHub {
    owner = "grimsteel";
    repo = "pass-secret-service";
    rev = "v${version}";
    hash = "sha256-YCnpYVz7kjWONOBHlRbBJrPtrtGPwETPoEumnAvM+6Q=";
  };
  cargoHash = "sha256-H0XSsuIwNAya+aHvUcdLUTKLBsfhKo1KWnS1g60h7tg=";

  nativeBuildInputs = [ makeWrapper ];

  postPatch = ''
    substituteInPlace systemd/org.freedesktop.secrets.service \
      --replace-fail "/usr" "$out"
    substituteInPlace systemd/pass-secret-service.service \
      --replace-fail "/usr" "$out"
  '';

  postInstall = ''
    wrapProgram "$out/bin/pass-secret-service" \
      --prefix PATH : "${lib.makeBinPath [ gnupg ]}"

    mkdir -p "$out/share/dbus-1/services/" "$out/lib/systemd/user/"
    cp systemd/org.freedesktop.secrets.service "$out/share/dbus-1/services/"
    cp systemd/pass-secret-service.service "$out/lib/systemd/user/"
  '';

  meta = with lib; {
    description = "Rust implementation of org.freedesktop.secrets using pass";
    homepage = "https://github.com/grimsteel/pass-secret-service";
    license = licenses.gpl3;
    platforms = platforms.linux;
    maintainers = [ lib.maintainers.jraygauthier ];
    mainProgram = "pass-secret-service";
  };
}
