local wezterm = require 'wezterm'
local bar = wezterm.plugin.require "https://github.com/adriankarlen/bar.wezterm"
local actions = wezterm.actions

local windows = wezterm.config_builder()
local unix = {}

local function getOs()
  local sep = package.config:sub(1, 1)
  if sep == "\\" then
    return "Windows"
  else
    local handle = io.popen("uname")
    if handle then
      local uname = handle:read("*a"):lower():gsub("%s+", "")
      handle.close()

      if uname:find("darwin") then
        return "MacOS"
      else
        return "Unix"
      end
    else
      return "unknown"
    end
  end
end

local function loadEnv(winEnv, unixEnv)
  local env = getOs()
  if env == "Windows" then
    return winEnv
  elseif env == "MacOS" then
    return unixEnv
  else
    return unixEnv
  end
end

windows.show_update_window = true
windows.default_domain = 'WSL:Ubuntu-22.04' -- Ajusta 'Ubuntu-20.04' al nombre de tu distribución
windows.color_scheme = 'Rosé Pine (Gogh)'

bar.apply_to_config(windows)

windows.font = wezterm.font 'FiraCode Nerd Font Ret'
windows.font_size = 13

windows.window_background_gradient = {
  orientation = 'Vertical',
  colors = {
    '#524f67',
    '#2a273f',
    '#191724',
  },
  interpolation = 'Linear',
  blend = 'Rgb',
}

windows.leader = {
  key = ' ', mods = 'SHIFT', timeout_milliseconds = 1000
}

windows.keys = {
  {
    key = 'h',
    mods = 'LEADER',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain'}
  },
  {
    key = 'v',
    mods = 'LEADER',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain'}
  }
}

windows.inactive_pane_hsb = {
  brightness = 0.7,
  saturation = 0.4,
}

windows.window_padding = {
  left = 2,
  right = 0,
  top = 0,
  bottom = 0,
}


return loadEnv(windows, unix)
