#!/usr/bin/env bash
# Turn an upstream PixEz checkout into PixEz+: its own package id (installs next to
# the official app), its own name and a teal icon. Run from the PixEz checkout root:
#   bash <plus-dir>/apply.sh <plus-dir>
# Every edit is checked afterwards, so an upstream change that moves the edited
# lines fails the build instead of quietly shipping an app that replaces the official one.
set -euo pipefail

PLUS_DIR="$1"
GRADLE="android/app/build.gradle.kts"
MANIFEST="android/app/src/main/AndroidManifest.xml"
SUFFIX=".plus"
LABEL="PixEz+"

fail() { echo "apply.sh: $*" >&2; exit 1; }

# 1. package id: com.perol.pixez -> com.perol.pixez.plus (release and debug alike)
grep -q '^        applicationId = packageName$' "$GRADLE" \
    || fail "applicationId line not found in $GRADLE"
sed -i "s/^        applicationId = packageName\$/        applicationId = packageName\n        applicationIdSuffix = \"$SUFFIX\"/" "$GRADLE"
grep -q "applicationIdSuffix = \"$SUFFIX\"" "$GRADLE" || fail "applicationIdSuffix was not added"

# 2. launcher name
grep -q 'android:label="PixEz"' "$MANIFEST" || fail "android:label=\"PixEz\" not found in $MANIFEST"
sed -i "s/android:label=\"PixEz\"/android:label=\"$LABEL\"/" "$MANIFEST"
grep -q "android:label=\"$LABEL\"" "$MANIFEST" || fail "label was not changed"

# 3. teal launcher icons (same file names as upstream, copied over them)
cp -r "$PLUS_DIR/res/." android/app/src/main/res/

echo "apply.sh: package suffix $SUFFIX, label $LABEL, teal icons applied"
