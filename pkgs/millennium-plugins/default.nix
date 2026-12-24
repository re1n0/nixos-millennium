{
  stdenvNoCC,
  bun,
  callPackage,
}: let
  fetchBunDeps = {
    src,
    hash,
    ...
  } @ args:
    stdenvNoCC.mkDerivation {
      pname = args.pname or "${src.name or "source"}-bun-deps";
      version = args.version or "unknown";
      inherit src;
      nativeBuildInputs = [bun];
      buildPhase = ''
        export HOME=$TMPDIR
        bun install --frozen-lockfile --ignore-scripts
      '';
      installPhase = ''
        mkdir -p $out
        cp -R ./node_modules $out/
        cp ./bun.lock $out/
      '';
      dontFixup = true;
      outputHash = hash;
      outputHashAlgo = "sha256";
      outputHashMode = "recursive";
    };
in {
  achievement-groups = callPackage ./achievement-groups.nix {inherit fetchBunDeps;};
  browser-history = callPackage ./browser-history.nix {inherit fetchBunDeps;};
  completion-companion = callPackage ./completion-companion.nix {};
  extendium = callPackage ./extendium.nix {inherit fetchBunDeps;};
  global-launch-options = callPackage ./global-launch-options.nix {};
  gratitude = callPackage ./gratitude.nix {};
  # hltb = callPackage ./hltb.nix { inherit fetchBunDeps; };
  non-steam-playtimes = callPackage ./non-steam-playtimes.nix {};
  proton-prefix-browser = callPackage ./proton-prefix-browser.nix {inherit fetchBunDeps;};
  proton-universal-prefix = callPackage ./proton-universal-prefix.nix {};
  protondb = callPackage ./protondb.nix {};
  protondb-status = callPackage ./protondb-status.nix {};
  recent-chats = callPackage ./recent-chats.nix {inherit fetchBunDeps;};
  size-on-disk = callPackage ./size-on-disk.nix {};
  steam-native-notifications = callPackage ./steam-native-notifications.nix {inherit fetchBunDeps;};
  steam-wrapped = callPackage ./steam-wrapped.nix {};
}
