local wezterm = require 'wezterm'

local config = wezterm.config_builder()

-- General Options
config.term = "wezterm"
config.enable_wayland = false
config.default_prog = {"/usr/bin/bash", "-l"}
config.audible_bell = "Disabled"

-- Fonts configuration
config.font = wezterm.font('JetBrains Mono', { weight = 'Bold', italic = false })
config.font_size = 11
config.line_height = 1.0
config.warn_about_missing_glyphs = false
config.use_dead_keys = false
config.scrollback_lines = 5000
config.adjust_window_size_when_changing_font_size = false
config.hide_tab_bar_if_only_one_tab = true

-- Tabs configuration
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true
config.use_fancy_tab_bar = false
config.switch_to_last_active_tab_when_closing_tab = true
config.show_new_tab_button_in_tab_bar = false

--- Window configuration

config.color_scheme = 'Nord (Gogh)'
config.window_background_opacity = 0.80
config.macos_window_background_blur = 30
config.window_decorations = 'RESIZE'
config.adjust_window_size_when_changing_font_size = true
automatically_reload_config = true
config.initial_rows = 22
config.initial_cols = 80

-- Cursor configuration

config.default_cursor_style = "BlinkingBlock"
config.cursor_blink_ease_in = "Constant"
config.cursor_blink_ease_out = "Constant"
config.cursor_blink_rate = 500

-- Keyboard

config.use_ime = false
config.enable_kitty_keyboard = true

-- Keybindings

config.keys = {

 -- activate copy mode or vim mode
       {
        key = 'v',
        mods = 'CTRL',
        action = wezterm.action.ActivateCopyMode,
        },

       {
        key = 'f',mods = 'CTRL',
        action = wezterm.action.ToggleFullScreen,
        },

       {
        key = 'RightArrow',mods = 'CTRL',
        action = wezterm.action.SplitHorizontal {  domain = 'CurrentPaneDomain'},
        },

       {
        key = 'DownArrow',mods = 'CTRL',
        action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain'},
        }
        }
inactive_pane_hsb = {
    saturation = 0.8,
    brightness = 0.7,
        }

anti_alias_custom_block_glyphs = true
animation_fps = 10
text_background_opacity = 0.80
enable_scroll_bar = true

return config
