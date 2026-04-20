#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
RELEASE_DIR="$ROOT_DIR/releases"
PACKAGE_NAME="design-router"
DATE_TAG="$(date +%Y%m%d-%H%M%S)"
SOURCE_STAGE="$RELEASE_DIR/$PACKAGE_NAME-source-$DATE_TAG"
DROPIN_STAGE="$RELEASE_DIR/$PACKAGE_NAME-dropin-$DATE_TAG"

mkdir -p "$RELEASE_DIR"
rm -rf "$SOURCE_STAGE" "$DROPIN_STAGE"
mkdir -p "$SOURCE_STAGE" "$DROPIN_STAGE/.agents/skills/design-router" "$DROPIN_STAGE/.sff"

cp -R "$ROOT_DIR/skills" "$SOURCE_STAGE/skills"
cp -R "$ROOT_DIR/assets" "$SOURCE_STAGE/assets"
cp -R "$ROOT_DIR/scripts" "$SOURCE_STAGE/scripts"
cp "$ROOT_DIR/README.md" "$SOURCE_STAGE/README.md"

cp "$ROOT_DIR/skills/design-router/SKILL.md" "$DROPIN_STAGE/.agents/skills/design-router/SKILL.md"
cp -R "$ROOT_DIR/assets/designs" "$DROPIN_STAGE/.sff/designs"
cp "$ROOT_DIR/README.md" "$DROPIN_STAGE/README.md"

(cd "$RELEASE_DIR" && tar -czf "$PACKAGE_NAME-source-$DATE_TAG.tgz" "$(basename "$SOURCE_STAGE")")
(cd "$RELEASE_DIR" && zip -rq "$PACKAGE_NAME-source-$DATE_TAG.zip" "$(basename "$SOURCE_STAGE")")
(cd "$RELEASE_DIR" && tar -czf "$PACKAGE_NAME-dropin-$DATE_TAG.tgz" "$(basename "$DROPIN_STAGE")")
(cd "$RELEASE_DIR" && zip -rq "$PACKAGE_NAME-dropin-$DATE_TAG.zip" "$(basename "$DROPIN_STAGE")")

echo "Created: $RELEASE_DIR/$PACKAGE_NAME-source-$DATE_TAG.tgz"
echo "Created: $RELEASE_DIR/$PACKAGE_NAME-source-$DATE_TAG.zip"
echo "Created: $RELEASE_DIR/$PACKAGE_NAME-dropin-$DATE_TAG.tgz"
echo "Created: $RELEASE_DIR/$PACKAGE_NAME-dropin-$DATE_TAG.zip"
