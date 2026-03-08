local wezterm = require 'wezterm'
local bar = wezterm.plugin.require "https://github.com/adriankarlen/bar.wezterm"

local config = wezterm.config_builder()

local function getOs()
  if wezterm.target_triple == "x86_64-pc-windows-msvc" then
    return "Windows";
  elseif wezterm.target_triple == "aarch64-apple-darwin" then
    return "MacOS";
  else
    return "Linux";
  end
end

local os = getOs()

config.show_update_window = true

if os == "Windows" then
  config.default_domain = 'WSL:Ubuntu-22.04' -- Ajusta 'Ubuntu-20.04' al nombre de tu distribución
end
config.color_scheme = 'Rosé Pine (Gogh)'

bar.apply_to_config(config)

config.font = wezterm.font 'FiraCode Nerd Font Med'
config.font_size = 13

config.window_background_gradient = {
  orientation = 'Vertical',
  colors = {
    '#524f67',
    '#2a273f',
    '#191724',
  },
  interpolation = 'Linear',
  blend = 'Rgb',
}

config.leader = {
  key = ' ', mods = 'SHIFT', timeout_milliseconds = 1000
}

config.keys = {
  {
    key = 'v',
    mods = 'LEADER',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' }
  },
  {
    key = 'h',
    mods = 'LEADER',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' }
  },
  {
    key = 'J',
    mods = "CTRL",
    action = wezterm.action.ActivatePaneDirection "Down"
  },
  {
    key = 'K',
    mods = "CTRL",
    action = wezterm.action.ActivatePaneDirection "Up"
  },
  {
    key = 'L',
    mods = "CTRL",
    action = wezterm.action.ActivatePaneDirection "Right"
  },
  {
    key = 'H',
    mods = "CTRL",
    action = wezterm.action.ActivatePaneDirection "Left"
  },
  {
    key = 'D',
    mods = "LEADER",
    action = wezterm.action.ShowDebugOverlay
  },
  {
    key = 'J',
    mods = "LEADER",
    action = wezterm.action.ClearScrollback 'ScrollbackOnly'
  }
}


config.inactive_pane_hsb = {
  brightness = 0.7,
  saturation = 0.4,
}

config.window_padding = {
  left = 2,
  right = 0,
  top = 0,
  bottom = 0,
}

return config;
