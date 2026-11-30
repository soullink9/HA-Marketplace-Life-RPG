#!/usr/bin/env bash
# Publishes the release on Gitea, after every check has passed (.gitea/workflows/release.yml's last job).
#   bash scripts/release_gitea.sh
# The tag is the pushed one, or v<VERSION> from the Run workflow form (which also creates the tag, on the commit
# released). release_notes.py refuses anything but a date-version tag that matches manifest.json and CHANGELOG.md,
# before the tag is used anywhere else.
#
# Reads: GITHUB_EVENT_NAME, GITHUB_REF_NAME, INPUT_VERSION (the form's value), PUBLIC_REPOSITORY (owner/repo on
# GitHub, where the notes link to), and what publish_gitea_release.py reads (RELEASE_TOKEN and the server address).
set -euo pipefail

if [ "$GITHUB_EVENT_NAME" = "push" ]; then
  tag="$GITHUB_REF_NAME"
else
  tag="v${INPUT_VERSION#[vV]}" # (a "v" typed by mistake is fine)
fi
commit=$(git rev-parse HEAD)

title_line=$(python3 scripts/release_notes.py "$tag" "$PUBLIC_REPOSITORY" notes.md)
title="${title_line#title=}"
python3 scripts/build_package.py
python3 scripts/publish_gitea_release.py "$tag" "$commit" "$title" notes.md dist/*
