#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"/..

OLD_VERSION="${1}"
NEW_VERSION="${2}"
# The README pins users to the minor version.
README_VERSION="$(echo "$NEW_VERSION" | cut -d. -f1-2)"

echo "Current version: ${OLD_VERSION}"
echo "Bumping version: ${NEW_VERSION}"

perl -pi -e "s/^version = \".*?\"/version = \"$NEW_VERSION\"/" Cargo.toml
npm version --no-git-tag-version --allow-same-version "$NEW_VERSION"
perl -pi -e "s/(tauri-plugin-sentry = (\\{ version = )?\")[^\"]*\"/\${1}$README_VERSION\"/" README.md
