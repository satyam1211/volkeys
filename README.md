# volkeys

Volume keys for Macs used with an external keyboard that has no media keys (e.g. clamshell mode with a Windows keyboard). Shows the **default macOS volume pop-up**. No drivers, no key remapping, no per-app permission prompts.

| Keys | Action |
|---|---|
| Ctrl+Option+Cmd + ] | Volume up (hold to repeat) |
| Ctrl+Option+Cmd + [ | Volume down (hold to repeat) |
| Ctrl+Option+Cmd + M | Mute |

On a Windows keyboard: Ctrl + Alt + Win.

## Install
Needs Xcode Command Line Tools (`xcode-select --install`).

    git clone https://github.com/satyam1211/volkeys.git
    cd volkeys && bash install.sh

Then add `~/bin/volkeys` in System Settings > Privacy & Security > Accessibility (click +, Cmd+Shift+G, paste the path, toggle on). It starts at login.

## Uninstall
    launchctl bootout gui/$(id -u) ~/Library/LaunchAgents/com.volkeys.plist
    rm ~/Library/LaunchAgents/com.volkeys.plist ~/bin/volkeys

## Notes
- If you recompile, remove and re-add the Accessibility entry.
- Volume on HDMI/DisplayPort monitors or AirPlay can't be changed by macOS software.
- To change the keys, edit the `keys` and `mods` lines in `volkeys.swift` and rerun `bash install.sh`.

MIT licensed.
