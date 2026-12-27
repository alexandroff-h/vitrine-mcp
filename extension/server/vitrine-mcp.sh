#!/bin/sh
# Starts the MCP server that ships inside Vitrine for Mac.
# Nothing is downloaded or installed here.
for app in "/Applications/Vitrine.app" "$HOME/Applications/Vitrine.app"; do
  bridge="$app/Contents/MacOS/CanvasMCPBridge"
  if [ -x "$bridge" ]; then
    exec "$bridge" "$@"
  fi
done
echo "Vitrine for Mac isn't in your Applications folder. Download it from https://www.joinvitrine.com/download and try again." >&2
exit 1
