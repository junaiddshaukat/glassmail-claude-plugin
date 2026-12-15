#!/bin/sh
# Starts the Glassmail app installed on this Mac as a local MCP server (standard input and output).
# It talks only to the Claude app that started it. This script makes no network requests.
APP="/Applications/Glassmail.app/Contents/MacOS/Glassmail"
if [ ! -x "$APP" ]; then
  APP="$HOME/Applications/Glassmail.app/Contents/MacOS/Glassmail"
fi
if [ ! -x "$APP" ]; then
  echo "Glassmail isn't installed in the Applications folder. Get it at https://glassmail.app" >&2
  exit 1
fi
exec "$APP" --mcp
