local wezterm = require("wezterm")

local config = wezterm.config_builder()

-- Shell
config.default_prog = { "/usr/bin/fish", "-l" }

-- Font (matches Alacritty / gnome-terminal)
-- config.font = wezterm.font("SauceCodePro Nerd Font Mono")
config.font = wezterm.font('JetBrains Mono')
config.font_size = 14.0

config.use_ime = false

config.window_background_opacity = 0.90
config.window_close_confirmation = "NeverPrompt"

-- Hide the tab bar if there is only one tab
config.hide_tab_bar_if_only_one_tab = true

-- Ensure the tab bar is enabled for multiple tabs
config.enable_tab_bar = true

config.window_padding = {
    top = 10,
    bottom = 10,
    left = 10,
    right = 10,
}

-- Theme: Catppuccin (built into WezTerm). Flavors: Latte, Frappe, Macchiato, Mocha
local color_scheme = "Catppuccin Macchiato"
config.color_scheme = color_scheme

-- color scheme colors for easy acccess
local scheme_colors = {
    catppuccin = {
        macchiato = {
            rosewater = "#f4dbd6",
            flamingo = "#f0c6c6",
            pink = "#f5bde6",
            mauve = "#c6a0f6",
            red = "#ed8796",
            maroon = "#ee99a0",
            peach = "#f5a97f",
            yellow = "#eed49f",
            green = "#a6da95",
            teal = "#8bd5ca",
            sky = "#91d7e3",
            sapphire = "#7dc4e4",
            blue = "#8aadf4",
            lavender = "#b7bdf8",
            text = "#cad3f5",
            crust = "#181926",
        }
    }
}

local colors = {
    tab_bar_active_tab_fg = scheme_colors.catppuccin.macchiato.mauve,
    tab_bar_active_tab_bg = scheme_colors.catppuccin.macchiato.crust,
    tab_bar_text = scheme_colors.catppuccin.macchiato.crust,
    arrow_foreground_leader = scheme_colors.catppuccin.macchiato.lavender,
    arrow_background_leader = scheme_colors.catppuccin.macchiato.crust,
}

return config
