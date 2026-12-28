{
  lib,
  stdenv,
  fetchBunDeps,
  bun,
  nodejs,
  fetchFromGitHub,
  rsass,
}: let
  version = "2.2.0";

  src = fetchFromGitHub {
    owner = "BossSloth";
    repo = "SteamHunter-plugin";
    rev = "v${version}";
    hash = "sha256-v7Lq25td9bu26Og9RjRcKUO6QZNRLTkytLTmkJddtiw=";
  };

  node_modules = fetchBunDeps {
    pname = "achievement-groups-bun-deps";
    inherit version src;
    hash = "sha256-k8i7pvKEyLghgoZoWmsK3xydMT6u1TEpokbS9tu2Opw=";
  };
in
  stdenv.mkDerivation {
    pname = "achievement-groups";
    inherit version src;

    nativeBuildInputs = [
      bun
      nodejs
      rsass
    ];

    buildPhase = ''
      runHook preBuild

      diff -q ./bun.lock ${node_modules}/bun.lock || {
        echo "bun.lock mismatch"
        exit 1
      }

      cp -r ${node_modules}/node_modules .
      chmod -R u+w node_modules
      patchShebangs node_modules

      export HOME=$TMPDIR
      rsass ./public/achievements.scss --style=compressed
      bun run millennium-ttc --build prod

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p $out/.millennium/

      tar --exclude='*.scss' -C .millennium -cf - . | tar -C "$out/.millennium" -xf -
      cp -r backend $out
      cp plugin.json $out
      cp LICENSE $out
      cp README.md $out
      cp CHANGELOG.md $out

      runHook postInstall
    '';

    passthru.node_modules = node_modules;

    meta = {
      description = "A Millennium plugin for the steam client that adds achievement groups and point just like the SteamHunters website";
      homepage = "https://github.com/BossSloth/SteamHunter-plugin";
      license = lib.licenses.mit;
      maintainers = with lib.maintainers; [rein];
      platforms = ["x86_64-linux"];
    };
  }
