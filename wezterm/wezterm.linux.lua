local wezterm = require("wezterm")

return {
  -- Keep redraws modest over VNC/Citrix, especially with software rendering.
  animation_fps = 1,
  audible_bell = "Disabled",
  color_scheme = "Catppuccin Mocha",
  default_cursor_style = "SteadyBlock",
  enable_tab_bar = false,
  -- The remote desktop provides an X11 display.
  enable_wayland = false,
  -- Bundled with WezTerm; no system font installation required.
  -- font = wezterm.font("JetBrains Mono"),
  font = wezterm.font_with_fallback({
    "JetBrainsMono Nerd Font Mono",
    "Noto Sans Symbols",
  }),
  font_size = 15.0,
  -- Avoid depending on GPU acceleration in the remote desktop session.
  front_end = "Software",
  keys = {
    {
      action = wezterm.action.ToggleFullScreen,
      key = "F11",
      mods = "NONE",
    },
  },
  max_fps = 30,
  mouse_bindings = {
    {
      action = wezterm.action.OpenLinkAtMouseCursor,
      event = { Up = { button = "Left", streak = 1 } },
      mods = "CTRL",
    },
  },
  -- Transparency depends on the remote desktop's compositor.
  window_background_opacity = 1.0,
  window_padding = {
    bottom = 0,
    left = 0,
    right = 0,
    top = 0,
  },
}
