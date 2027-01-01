#!/bin/bash
# Build the site, push the source to GitHub, and upload the result to
# Azure Static Web Apps.  Needs `az login`; no key is stored here.
#
#   tools/deploy.sh           do all of it
#   tools/deploy.sh --check   build and check only; push and upload nothing
set -euo pipefail
cd "$(dirname "$0")/.."

APP=metamagical-vibes
GROUP=metamagical-vibes
SWA_CLI=@azure/static-web-apps-cli@2.1.0

die() { echo "deploy: $*" >&2; exit 1; }

[ -z "$(git status --porcelain)" ] || die "there are uncommitted changes; commit them first"
[ "$(git branch --show-current)" = main ] || die "not on the main branch"

unset HAUNT_DRAFTS    # never publish drafts
haunt build

for f in index.html about.html feed.xml css/sicp.css css/fonts.css \
         fonts/libertinus-serif-latin-400-normal.woff2 images/logo.png; do
  [ -s "site/$f" ] || die "site/$f is missing"
done

if [ "${1:-}" = --check ]; then echo "Checks passed; nothing was uploaded."; exit 0; fi

SWA_CLI_DEPLOYMENT_TOKEN=$(az staticwebapp secrets list --name "$APP" \
  --resource-group "$GROUP" --query properties.apiKey -o tsv) \
  || die "could not get the upload key; try: az login"
[ -n "$SWA_CLI_DEPLOYMENT_TOKEN" ] || die "the upload key is empty"
export SWA_CLI_DEPLOYMENT_TOKEN

git push origin main
# Run from an empty directory so the tool sees only the built site.
site=$PWD/site
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
npx --yes "$SWA_CLI" deploy "$site" --env production
