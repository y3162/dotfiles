local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.automatically_reload_config = true

config.font_dirs = { "/System/Applications/Utilities/Terminal.app/Contents/Resources/Fonts" }
config.font = wezterm.font_with_fallback({
    { family = "SF Mono", weight = "Regular", style = "Italic" },
    "Hiragino Sans",
})
config.font_size = 14.0
config.use_ime = true
config.window_background_opacity = 0.85
config.macos_window_background_blur = 0
config.window_decorations = "TITLE|RESIZE"

wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
    local background = "#5c6d74"
    local foreground = "#FFFFFF"

    if tab.is_active then
        background = "#22ad1d"
        foreground = "#FFFFFF"
    end

    local padding = string.rep(" ", math.min(3, math.floor(max_width / 2)))
    local title = padding .. wezterm.truncate_right(tab.active_pane.title, max_width - 2 * #padding) .. padding

    return {
        { Background = { Color = background } },
        { Foreground = { Color = foreground } },
        { Text = title },
    }
end)

return config
