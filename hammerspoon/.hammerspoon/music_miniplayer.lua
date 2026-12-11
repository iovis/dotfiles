local _, window_id, monitor_name = table.unpack(_cli.args)
local window = assert(hs.window.get(tonumber(window_id)), "Music MiniPlayer window is unavailable")
assert(window:application():bundleID() == "com.apple.Music", "Window no longer belongs to Music")

local title = window:title()
assert(title == "MiniPlayer" or title == "Mini Player", "Music window is no longer the MiniPlayer")

local screen = assert(
  hs.fnutils.find(hs.screen.allScreens(), function(candidate)
    return candidate:name() == monitor_name
  end),
  "Workspace display is unavailable"
)

local frame = screen:frame()
-- Match the MiniPlayer size and edge gaps on the built-in display.
local width, height = 349, 154
local left_gap, bottom_gap = 10, 11
window:setFrame({ x = frame.x + left_gap, y = frame.y + frame.h - height - bottom_gap, w = width, h = height }, 0)
