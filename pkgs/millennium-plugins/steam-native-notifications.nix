{
  lib,
  fetchFromGitHub,
  starlight,
  bun,
  fetchBunDeps,
  nodejs,
  libnotify,
}: let
  version = "latest-unstable-2026-12-14";

  src = fetchFromGitHub {
    owner = "tyvsmith";
    repo = "steam-native-notifications";
    rev = "d8980f6579c4244e25df726cb3c7af324560eadf";
    hash = "sha256-+nX9wZPxvz4llOmPx/KSJMn1xjo2lZEQkXrxYaN7n1I=";
  };

  node_modules = fetchBunDeps {
    pname = "steam-native-notifications-bun-deps";
    inherit version src;
    hash = "sha256-LoD+gXLuF4yj3CRcf+o/zFAbWhgx/6ydsfab9ecWFF8=";
  };
in
  starlight.buildStarlightPlugin {
    pname = "steam-native-notifications";
    inherit version src;

    nativeBuildInputs = [
      bun
      nodejs
    ];

    buildInputs = [libnotify];

    buildPhase = ''
      runHook preBuild

      cp -r ${node_modules}/node_modules .

      mkdir build
      starlight pack --release -o build

      runHook postBuild
    '';

    passthru.node_modules = node_modules;

    meta = {
      description = "Native notifications for Steam on Linux";
      homepage = "https://github.com/tyvsmith/steam-native-notifications";
      maintainers = with lib.maintainers; [rein];
      license = lib.licenses.mit;
    };
  }
