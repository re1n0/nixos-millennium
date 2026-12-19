{
  lib,
  fetchFromGitHub,
  starlight,
  pnpm,
  pnpmConfigHook,
  fetchPnpmDeps,
  nodejs,
}:
starlight.buildStarlightPlugin (finalAttrs: {
  pname = "size-on-disk";

  version = "1.4.1";

  src = fetchFromGitHub {
    owner = "k0d13";
    repo = "steam-size-on-disk";
    rev = "v${finalAttrs.version}";
    hash = "sha256-CcgXDhot7F/a0w7ny1B2npmJq90tvkcwIIHLg4t2VWg=";
  };

  nativeBuildInputs = [
    pnpm
    pnpmConfigHook
    nodejs
  ];

  pnpmDeps = fetchPnpmDeps {
    inherit
      (finalAttrs)
      pname
      version
      src
      ;
    fetcherVersion = 4;
    hash = "sha256-RYPC+T/nScPeh0+wu6lxVkzE4OcCdc8idG5KTJFElyo=";
  };

  meta = {
    description = "A Millennium plugin that allows you to instantly see the size of a game on disk";
    homepage = "https://github.com/k0d13/steam-size-on-disk";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [rein];
  };
})
