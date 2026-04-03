#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Dismiss Current Meeting
# @raycast.mode silent

# Optional parameters:
# @raycast.packageName MeetingBar
# @raycast.icon /Users/alex_wolfe/Documents/raycast/calendar.png

# Documentation:
# @raycast.description Dismisses the current meeting in MeetingBar.

osascript -e '
tell application "System Events" to tell application process "MeetingBar"
    perform action "AXPress" of menu bar item 1 of menu bar 2
    delay 0.2
    tell menu 1 of menu bar item 1 of menu bar 2
        tell menu item "Quick Actions"
            tell menu 1
                if menu item "Dismiss current meeting" exists then
                    perform action "AXPress" of menu item "Dismiss current meeting"
                else
                    key code 53
                    error "No current meeting to dismiss"
                end if
            end tell
        end tell
    end tell
end tell
'