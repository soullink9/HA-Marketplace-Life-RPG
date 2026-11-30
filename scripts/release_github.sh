#!/usr/bin/env bash
# Publishes one release on GitHub, the copy the Marketplace installs from (.github/workflows/release.yml).
#   bash scripts/release_github.sh <tag> <latest: true|false>
# Run from a checkout of the tag. Builds the same zip Gitea built (the builds are repeatable, byte for byte) and
# publishes it with the same title and notes. Never creates a tag (--verify-tag): GitHub follows Gitea's tags.
#
# Reads: GITHUB_REPOSITORY, and GH_TOKEN for gh. gh's telemetry is off through the workflow's GH_TELEMETRY.
set -euo pipefail

tag="$1"
latest="$2"

# release_notes.py refuses anything but a date-version tag matching manifest.json, before it's used below
title_line=$(python3 scripts/release_notes.py "$tag" "$GITHUB_REPOSITORY" notes.md)
title="${title_line#title=}"
python3 scripts/build_package.py

# A draft on this tag is what GitHub leaves when a tag goes missing from Gitea for a while: replace it.
if [ "$(gh release view "$tag" --json isDraft --jq .isDraft 2>/dev/null)" = "true" ]; then
  gh release delete "$tag" --yes
fi
# "Latest" only for the newest version, so publishing an older one after a newer one doesn't make it the one
# .../releases/latest/download/ hands out.
gh release create "$tag" dist/* --verify-tag --title "$title" --notes-file notes.md --latest="$latest"
