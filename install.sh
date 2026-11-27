#!/bin/bash
set -e
BIN="$HOME/bin"; PLIST="$HOME/Library/LaunchAgents/com.volkeys.plist"
mkdir -p "$BIN" "$HOME/Library/LaunchAgents"
swiftc -O volkeys.swift -o "$BIN/volkeys"
cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd"\>
<plist version="1.0"><dict>
  <key>Label</key><string>com.volkeys</string>
  <key>ProgramArguments</key><array><string>$BIN/volkeys</string></array>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key><true/>
</dict></plist>
PL
launchctl bootout gui/$(id -u) "$PLIST" 2>/dev/null || true
launchctl bootstrap gui/$(id -u) "$PLIST"
echo "Installed. Now add $BIN/volkeys in System Settings > Privacy & Security > Accessibility."
