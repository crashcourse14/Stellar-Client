#!/bin/sh

if [ -z "${JAVA_HOME:-}" ] || [ ! -x "$JAVA_HOME/bin/java" ]; then
	JAVA_BIN=$(command -v java) || exit 1
	JAVA_HOME=$(dirname "$(dirname "$(readlink -f "$JAVA_BIN")")")
fi
export JAVA_HOME
export PATH="$JAVA_HOME/bin:$PATH"

COMMIT_ID=$(git rev-parse --short HEAD)

VERSION_FILE="../desktopRuntime/resources/assets/minecraft/monsoon/version/version.txt"

mkdir -p "$(dirname "$VERSION_FILE")"

echo "Apollo Client 1.8.8 ($COMMIT_ID)" > "$VERSION_FILE"

echo "Updated version.txt:"
cat "$VERSION_FILE"

cd ../ || exit 1

chmod +x gradlew
./gradlew --no-daemon target_teavm_javascript:makeMainOfflineDownload
