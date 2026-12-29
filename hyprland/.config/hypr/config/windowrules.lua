-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- `hyprctl clients -j | jq '.[].class'`
local floating_applications = table.concat({
  "btrfs-assistant",
  "com.onepassword.OnePassword",
  "evolution-alarm-notify",
  "mpv",
  "org\\.gnome\\.Calendar",
  "org\\.gnome\\.Settings",
  "org\\.gnome\\.Weather",
  "org\\.gnome\\.baobab",
  "org\\.localsend\\.localsend_app",
  "org\\.pulseaudio\\.pavucontrol",
  "zoom",
}, "|")

hl.window_rule({
  name = "float-center",
  match = { class = ("^(%s)$"):format(floating_applications) },
  center = true,
  float = true,
})

hl.window_rule({
  name = "aerc",
  match = { class = "widget\\.aerc" },
  center = true,
  dim_around = true,
  float = true,
  size = {
    "monitor_w * 0.66",
    "monitor_h * 0.66",
  },
})

hl.window_rule({
  name = "bluetui",
  match = { class = "widget\\.bluetui" },
  center = true,
  dim_around = true,
  float = true,
  pin = true,
  size = {
    "monitor_w * 0.35",
    "monitor_h * 0.40",
  },
})

hl.window_rule({
  name = "btop",
  match = { class = "widget\\.btop" },
  center = true,
  dim_around = true,
  float = true,
  size = {
    "monitor_w * 0.85",
    "monitor_h * 0.85",
  },
})

hl.window_rule({
  name = "calc",
  match = { class = "widget\\.calc" },
  center = true,
  dim_around = true,
  float = true,
  size = {
    "monitor_w * 0.33",
    "monitor_h * 0.33",
  },
})

hl.window_rule({
  name = "fn",
  match = { class = "widget\\.fn" },
  center = true,
  dim_around = true,
  float = true,
  pin = true,
  size = {
    "monitor_w * 0.5",
    "monitor_h * 0.5",
  },
})

hl.window_rule({
  name = "ghostty widget",
  match = { class = "widget\\.ghostty" },
  center = true,
  float = true,
  size = {
    "monitor_w * 0.5",
    "monitor_h * 0.5",
  },
})

hl.window_rule({
  name = "gpu-screen-recorder",
  match = { class = "hyprland-share-picker" },
  center = true,
  dim_around = true,
  float = true,
  pin = true,
  size = { 500, 290 },
})

hl.window_rule({
  name = "screenrecord",
  match = { class = "widget\\.screenrecord" },
  center = true,
  dim_around = true,
  float = true,
  pin = true,
  size = { 650, 300 },
})

hl.window_rule({
  name = "impala",
  match = { class = "widget\\.impala" },
  center = true,
  dim_around = true,
  float = true,
  pin = true,
  size = {
    "monitor_w * 0.40",
    "monitor_h * 0.75",
  },
})

hl.window_rule({
  name = "mpv",
  match = { class = "^mpv$" },
  no_vrr = true, -- avoid OLED brightness flicker during playback
})

hl.window_rule({
  name = "nautilus-preview",
  match = { class = "^org\\.gnome\\.NautilusPreviewer$" },
  center = true,
  float = true,
  size = { 1199, 720 },
})

hl.window_rule({
  name = "nortui",
  match = { class = "widget\\.nortui" },
  center = true,
  dim_around = true,
  float = true,
  pin = true,
  size = { 880, 500 },
})

hl.window_rule({
  name = "pdf",
  match = { class = "kitty", initial_title = "widget\\.pdf" },
  center = true,
  float = true,
  size = {
    "monitor_h * 0.60",
    "monitor_h * 0.75",
  },
})

hl.window_rule({
  name = "Picture-in-Picture",
  match = { title = "^(Picture-in-Picture|Picture in picture)$" },
  float = true,
  pin = true,
  focus_on_activate = false,
  keep_aspect_ratio = true,
  no_initial_focus = true,
  size = {
    "window_w * min(1, 640 / window_w, 360 / window_h)",
    "window_h * min(1, 640 / window_w, 360 / window_h)",
  },
  move = {
    "monitor_w - window_w - 8",
    "monitor_h - window_h - 8",
  },
})

hl.window_rule({
  name = "powermenu",
  match = { class = "widget\\.powermenu" },
  center = true,
  dim_around = true,
  float = true,
  pin = true,
  size = { 400, 200 },
})

hl.window_rule({
  name = "satty",
  match = { class = "com\\.gabm\\.satty" },
  center = true,
  dim_around = true,
  float = true,
  size = {
    "window_w * min(1, (monitor_w * 0.85) / window_w, (monitor_h * 0.85) / window_h)",
    "window_h * min(1, (monitor_w * 0.85) / window_w, (monitor_h * 0.85) / window_h)",
  },
})

hl.window_rule({
  name = "Steam games",
  match = { class = "^(steam_app_\\d+)$" },
  content = "game",
  idle_inhibit = "fullscreen",
})

hl.window_rule({
  name = "steam-friends",
  match = { title = "Friends List" },
  float = true,
  size = { 360, 640 },
  move = {
    "monitor_w - window_w - 5",
    "monitor_h - window_h - 5",
  },
})

hl.window_rule({
  name = "wiremix",
  match = { class = "widget\\.wiremix" },
  center = true,
  dim_around = true,
  float = true,
  pin = true,
  size = { 880, 500 },
})

hl.window_rule({
  name = "little-zen",
  match = { class = "^zen$", initial_title = "^Little Zen$" },
  float = true,
  size = { "window_w", "min(window_h, monitor_h * 0.8)" },
})

hl.window_rule({
  name = "zen-settings",
  match = { class = "^zen$", initial_title = "^Settings$" },
  float = true,
})

---- Steam Big Picture
hl.on("window.active", function(w)
  if w and w.class == "steam" and w.title == "Steam Big Picture Mode" then
    hl.dispatch(hl.dsp.window.fullscreen({
      mode = "fullscreen",
      action = "set",
    }))
  end
end)

---- Layer Rules (https://wiki.hypr.land/Configuring/Basics/Window-Rules/#layer-rules)
local blurred_applications = table.concat({
  "swayosd",
  "vicinae",
  "waybar",
  "swaync-control-center",
}, "|")

hl.layer_rule({
  name = "layer-blur",
  match = { namespace = ("^(%s)$"):format(blurred_applications) },
  blur = true,
  ignore_alpha = 0.5,
})

hl.layer_rule({
  name = "notification-blur",
  match = { namespace = "^swaync-notification-window$" },
  blur = true,
  ignore_alpha = 0.15,
})

---- Workspace Rules (https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/)
-- Workspace Selectors: https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/#workspace-selectors
-- w[tv1] -> workspace with 1 window
--   - t tiled-only
--   - v only count visible windows
-- f[1] -> fullscreen state of the workspace.
--   - -1 no fullscreen
--   -  0 fullscreen
--   -  1 maximized
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 5 + 2, gaps_in = 5 + 2 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 5, gaps_in = 5 })
hl.window_rule({
  match = {
    workspace = "w[tv1]",
    fullscreen_state_internal = 0,
    float = false,
  },
  border_size = 0,
})
