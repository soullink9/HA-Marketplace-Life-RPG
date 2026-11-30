#!/usr/bin/env bash
# Installs Node from the Debian image's own packages, for the panel checks in a Gitea job (the Python image has no
# Node). GitHub's runners already have Node, so its workflows skip this.
set -euo pipefail

apt-get update -qq
apt-get install -y -qq --no-install-recommends nodejs >/dev/null
node --version
