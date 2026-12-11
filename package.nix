{
  lib,
  stdenvNoCC,
  bun,
  nodejs,
  makeBinaryWrapper,
  src,
}:

let
  manifest = lib.importJSON ./package.json;

  nodeModules = stdenvNoCC.mkDerivation {
    pname = "mdrs-language-server-node-modules";
    inherit (manifest) version;
    inherit src;

    nativeBuildInputs = [ bun ];

    dontConfigure = true;

    buildPhase = ''
      runHook preBuild
      export HOME=$TMPDIR
      bun install --frozen-lockfile --production --ignore-scripts --no-progress
      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall
      cp -r node_modules $out
      runHook postInstall
    '';

    dontFixup = true;

    outputHashMode = "recursive";
    outputHashAlgo = "sha256";
    outputHash = "sha256-iB0klHwRuFgYjMjDU0FpkxYzboOHLceSH1d9C2DvXrY=";
  };
in
stdenvNoCC.mkDerivation {
  pname = "mdrs-language-server";
  inherit (manifest) version;
  inherit src;

  nativeBuildInputs = [
    bun
    makeBinaryWrapper
  ];

  dontConfigure = true;

  buildPhase = ''
    runHook preBuild
    cp -r ${nodeModules} node_modules
    bun build src/cli.ts --target=node --outfile=dist/cli.js
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -Dm644 dist/cli.js $out/lib/mdrs-language-server/cli.js
    makeWrapper ${lib.getExe nodejs} $out/bin/mdrs-language-server \
      --add-flags $out/lib/mdrs-language-server/cli.js
    runHook postInstall
  '';

  meta = {
    inherit (manifest) description;
    homepage = "https://github.com/farhnkrnapratma/mdrs-language-server";
    license = with lib.licenses; [
      mit
      asl20
    ];
    mainProgram = "mdrs-language-server";
    platforms = lib.platforms.all;
  };
}
