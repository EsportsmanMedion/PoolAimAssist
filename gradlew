#!/bin/sh
set -eu
APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
GRADLE_VERSION=8.2
if command -v gradle >/dev/null 2>&1; then
  exec gradle "$@"
fi
BASE_DIR="${GRADLE_USER_HOME:-$HOME/.gradle}/manual-distributions"
DIST="$BASE_DIR/gradle-$GRADLE_VERSION"
if [ ! -x "$DIST/bin/gradle" ]; then
  mkdir -p "$BASE_DIR"
  ARCHIVE="$BASE_DIR/gradle-$GRADLE_VERSION-bin.zip"
  if ! command -v curl >/dev/null 2>&1 || ! command -v unzip >/dev/null 2>&1; then
    echo "Install Gradle 8.2 (or curl + unzip) and retry." >&2
    exit 1
  fi
  curl -fL "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip" -o "$ARCHIVE"
  unzip -q -o "$ARCHIVE" -d "$BASE_DIR"
fi
exec "$DIST/bin/gradle" "$@"
