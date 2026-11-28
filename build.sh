#!/bin/sh
# Called by DigitalOcean App Platform as the build command. SITE_REPO is set per app at build time.
set -eu
[ -n "${SITE_REPO:-}" ] || { echo "SITE_REPO is not set"; exit 1; }
rm -rf site public
command -v git >/dev/null || { echo "git is missing in the build image"; exit 1; }
git clone --quiet "$SITE_REPO" site
mkdir -p public
cp -R site/. public/
rm -rf public/.git site
ls public
