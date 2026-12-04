-- Bar button that opens OmniWM's "hidden bar" panel: the macOS menu bar
-- extras (system tray icons). Clicking an item there opens its real menu.
function render(ctx)
    local size = ctx.data.bar.style.height - 4
    local glyph = 16 * ctx.data.bar.style.height / 32
    return ui.stack{
        w = size,
        h = size,
        radius = 6,
        hover = "foreground/0.08",
        onClick = "hidden-bar panel",
        help = "Menu bar items",
        ui.symbol{ name = "menubar.rectangle", size = glyph, w = glyph, h = glyph, weight = "semibold", color = "foreground" },
    }
end
