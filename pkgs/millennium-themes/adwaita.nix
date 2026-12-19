{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "adwaita-for-steam";
  version = "5.0";

  src = fetchFromGitHub {
    owner = "tkashkin";
    repo = "Adwaita-for-Steam";
    rev = finalAttrs.version;
    hash = "sha256-6d6LGoA2DACvMQAmN3T5Qy/fFCsKq7jGv90trTLgiQw=";
  };

  installPhase = ''
    runHook preInstall
    cp -r . $out
    runHook postInstall
  '';

  meta = {
    description = "Adwaita theme for the Steam client";
    homepage = "https://github.com/tkashkin/Adwaita-for-Steam";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [rein];
  };
})
