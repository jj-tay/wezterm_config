local wezterm = require 'wezterm'
local config = {}

-- =========================
-- Core behavior
-- =========================

-- GPU rendering
config.front_end = "WebGpu"

-- tmux + truecolor friendly
config.term = "xterm-256color"

-- =========================
-- Font
-- =========================

config.font = wezterm.font("MesloLGS Nerd Font", {
  weight = "Regular",
  stretch = "Normal",
  style = "Normal",
})
config.font_size = 12.5

-- =========================
-- Visuals
-- =========================

config.default_cursor_style = "BlinkingBlock"
config.cursor_blink_rate = 700

config.enable_tab_bar = true
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true

config.scrollback_lines = 100000

-- Official built-in Gruvbox (simple + correct)
config.color_scheme = "Gruvbox dark, hard (base16)"

-- =========================
-- WSL + tmux integration
-- =========================

local wsl_domains = wezterm.default_wsl_domains()

for _, dom in ipairs(wsl_domains) do
  if dom.name == "WSL:Ubuntu" then
    dom.default_prog = {
      "tmux", "new-session", "-A", "-s", "main"
    }
  end
end

config.wsl_domains = wsl_domains
config.default_domain = "WSL:Ubuntu"

-- =========================
-- Keybindings
-- =========================

-- Disable all defaults to avoid tmux / vim conflicts
config.disable_default_key_bindings = true

config.keys = {
  -- Tabs (WezTerm owns tabs)
  { key = "t", mods = "CTRL|SHIFT", action = wezterm.action.SpawnTab("CurrentPaneDomain") },
  { key = "w", mods = "CTRL|SHIFT", action = wezterm.action.CloseCurrentTab({ confirm = true }) },

  -- Clipboard (Windows-native)
  { key = "c", mods = "CTRL|SHIFT", action = wezterm.action.CopyTo("Clipboard") },
  { key = "v", mods = "CTRL|SHIFT", action = wezterm.action.PasteFrom("Clipboard") },

  -- Font scaling (safe, no conflicts)
  { key = "+", mods = "CTRL|SHIFT", action = wezterm.action.IncreaseFontSize },
  { key = "_", mods = "CTRL|SHIFT", action = wezterm.action.DecreaseFontSize },
}

return config
