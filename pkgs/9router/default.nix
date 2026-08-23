{ lib
, stdenv
, fetchurl
, nodejs
, makeWrapper
}:

# Use Node 24 (callPackage default): it ships the built-in `node:sqlite` driver
# that 9Router prefers as a fallback when the native better-sqlite3 binary is
# absent (which it is in our wrapped, prebuilt package — there's no build step).
# The app's engine is >=18, so 24 (current LTS) is comfortable.
assert lib.versionAtLeast nodejs.version "22";
# 9Router (https://github.com/decolua/9router) is published to npm as a
# *prebuilt* Next.js 16 standalone app. The `9router` npm package bundles a
# compiled `./app` directory (`.next-cli-build`, `server.js`,
# `custom-server.js`, and its own `node_modules`) — the hard part (compiling
# Next.js 16 + React 19 + Tailwind 4) is already done upstream.
#
# We therefore do NOT rebuild it. We unpack the published tarball and wrap the
# prebuilt `custom-server.js` so it can be launched by a systemd unit. The
# desktop launcher (`cli.js`) is intentionally skipped: it does auto-update,
# tray, and browser-opening, which are not appropriate for a declarative
# headless service.
#
# DB driver: the app prefers better-sqlite3 (native) and falls back to
# node:sqlite (built into Node >= 22) or sql.js. On NixOS we ship Node 24+, so
# the built-in node:sqlite driver is used with zero native compilation.
stdenv.mkDerivation (finalAttrs: {
  pname = "9router";
  version = "0.5.55";

  src = fetchurl {
    url = "https://registry.npmjs.org/9router/-/9router-0.5.55.tgz";
    hash = "sha256-RSya00xA/UvLlTI+FDeGLQBQ6Jnb4KaoqjNsj6hl/y8=";
  };

  # npm packs the package contents under a top-level `package/` directory.
  sourceRoot = "package";

  nativeBuildInputs = [ makeWrapper ];

  # Only the prebuilt app is needed; the desktop CLI launcher is dropped.
  installPhase = ''
    runHook preInstall

    mkdir -p "$out/lib/9router"
    cp -r app "$out/lib/9router/app"

    makeWrapper "${nodejs}/bin/node" "$out/bin/9router-server" \
      --add-flags "$out/lib/9router/app/custom-server.js" \
      --prefix PATH : "${lib.makeBinPath [ nodejs ]}" \
      --set NODE_ENV production

    runHook postInstall
  '';

  meta = with lib; {
    description = "9Router - FREE AI Router & Token Saver (Next.js standalone server)";
    longDescription = ''
      9Router is an OpenAI-compatible AI gateway with RTK token saving and
      multi-provider fallback (subscription -> cheap -> free). This package
      wraps the prebuilt server shipped in the published npm package; run it
      via the services.9router NixOS module.
    '';
    homepage = "https://github.com/decolua/9router";
    license = licenses.mit;
    mainProgram = "9router-server";
    platforms = [ "x86_64-linux" ];
    # We redistribute a prebuilt server, not build it from source.
    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
  };
})
