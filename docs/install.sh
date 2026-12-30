#!/bin/bash
# The entry of CueMol3's one-line installer:
#
#   curl --proto '=https' --tlsv1.2 -fsSL https://cuemol.org/install.sh | bash
#
# cuemol.org sends /install.sh here. This file only names the release to
# install: it downloads that release's own install.sh (the installer proper,
# build_scripts/install.sh in the CueMol/cuemol3 repository) and runs it.
# So the installer always matches the version it installs, and a release is
# not offered until someone has seen that all of its files are there.
#
# TO UPDATE after a release: once the release has its macOS dmg, both Linux
# tarballs, their .sha256 files and install.sh attached, change CUEMOL_TAG
# below. Skip a release where a build failed; the version offered here need
# not be the latest.
#
# Environment (see the installer for the rest):
#   CUEMOL_VERSION  install this version instead (v3.0.12.593 or later)
#
# One function, called on the last line: a download cut short runs nothing.

set -euo pipefail

# The release this installs.
CUEMOL_TAG=v3.0.12.593
# The first release that carries an install.sh.
FIRST_TAG=v3.0.12.593

main() {
    local version=${CUEMOL_VERSION:-$CUEMOL_TAG}
    version=${version#v}
    # It goes into a URL.
    case "$version" in
    "" | *[!0-9.]* | .* | *.)
        echo "install.sh: not a version: ${CUEMOL_VERSION:-}" >&2
        exit 1
        ;;
    esac

    WORK=$(mktemp -d)
    trap 'rm -rf "$WORK"' EXIT
    local url="https://github.com/CueMol/cuemol3/releases/download/v$version/install.sh"
    # Into a file, not a pipe: a failed download must not run as an empty script.
    if ! curl --proto '=https' --tlsv1.2 -fsSL "$url" -o "$WORK/install.sh"; then
        echo "install.sh: release v$version has no installer ($FIRST_TAG and later have one)." >&2
        echo "  See https://github.com/CueMol/cuemol3/releases" >&2
        exit 1
    fi
    CUEMOL_VERSION="v$version" bash "$WORK/install.sh"
}

main "$@"
