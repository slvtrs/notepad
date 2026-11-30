#!/usr/bin/env bash
# Opens notepad.html in the default web browser.
# Asks macOS which app handles https links instead of which app handles .html files,
# since .html files are often set to open in a text editor.
set -euo pipefail

FILE="$(cd "$(dirname "$0")" && pwd)/notepad.html"

APP="$(osascript -l JavaScript -e '
  ObjC.import("AppKit");
  const u = $.NSWorkspace.sharedWorkspace.URLForApplicationToOpenURL($.NSURL.URLWithString("https://example.com"));
  u.isNil() ? "" : u.path.js' 2>/dev/null || true)"

if [ -n "$APP" ]; then
  open -a "$APP" "$FILE"
else
  open "$FILE"
fi
