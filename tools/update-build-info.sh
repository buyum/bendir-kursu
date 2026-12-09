# Erzeugt build-info.js aus der Datei VERSION und der aktuellen Uhrzeit.
VERSION=$(tr -d '\r\n ' < VERSION)
NOW=$(date -u +%Y-%m-%dT%H:%M:%SZ)
printf 'window.BUILD_INFO = { version: "%s", committed: "%s" };\n' "$VERSION" "$NOW" > build-info.js