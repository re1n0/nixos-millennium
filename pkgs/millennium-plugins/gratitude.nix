{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:
buildNpmPackage (finalAttrs: {
  pname = "gratitude";
  version = "1.4.3";

  src = fetchFromGitHub {
    owner = "BlythT";
    repo = "Gratitude-Millennium-Plugin";
    tag = "v${finalAttrs.version}";
    hash = "sha256-DHdB1ywqqplPox1tlIUA4juwK6kUDnv19nR8mKVGeys=";
  };

  npmDepsHash = "sha256-SZRuZ6voZe0ij20cxp1ar/1Ju1yXkpTKAp2n1fhDX1E=";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/.millennium/

    cp -r .millennium/Dist $out/.millennium
    cp -r backend $out
    cp plugin.json $out
    cp LICENSE $out
    cp README.md $out

    runHook postInstall
  '';

  meta = {
    description = "A Millennium plugin for your Steam Library that adds a helpful indicator to games you have been gifted";
    homepage = "https://github.com/BlythT/Gratitude-Millennium-Plugin";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [rein];
  };
})
