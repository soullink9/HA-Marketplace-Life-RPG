#!/usr/bin/env bash
# Every check, in one place, so the Gitea and GitHub workflows run the same commands (and so can you).
#   bash scripts/check.sh install   install ruff and the test requirements (pinned, with hashes)
#   bash scripts/check.sh lint      ruff check and ruff format --check
#   bash scripts/check.sh tests     every Python test, with short soaks (the full runs: CONTRIBUTING.md)
#   bash scripts/check.sh panel     the panel's scripts parse, and the frontend tests (node --test)
#   bash scripts/check.sh package   build dist/life_rpg.zip and check it installs as custom_components/life_rpg/
#   bash scripts/check.sh all       all of the above except install, in that order
# Run from the repository root, with Python 3.14 (and Node for "panel").
set -euo pipefail

step="${1:-all}"

install() {
  python3 -m pip install --no-cache-dir --require-hashes --only-binary=:all: -r requirements-ci.txt
  python3 -m pip install --no-cache-dir --require-hashes --only-binary=:all: -r requirements_test.txt
}

lint() {
  ruff check
  ruff format --check
}

tests() {
  # short soaks: five player profiles x two seeds for 3 years, then each image model for half a year
  python3 tests/test_engine.py
  python3 tests/test_engine_soak.py 3 1 2
  python3 tests/test_integration.py
  python3 tests/test_integration_soak.py 0.5 sdxl
  python3 tests/test_integration_soak.py 0.5 flux_unet
  python3 tests/test_release.py
}

panel() {
  for file in custom_components/life_rpg/frontend/*.js; do
    node --check "$file"
  done
  node --test tests/frontend/*.test.mjs
}

package() {
  python3 scripts/build_package.py
}

case "$step" in
  install | lint | tests | panel | package) "$step" ;;
  all)
    # one after another (not joined with &&, which would switch off set -e inside each step)
    lint
    tests
    panel
    package
    ;;
  *)
    echo "Unknown step '$step': use install, lint, tests, panel, package or all" >&2
    exit 2
    ;;
esac
