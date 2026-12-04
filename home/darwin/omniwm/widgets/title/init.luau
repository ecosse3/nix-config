-- Active window title with a minimum width, so the floating bar doesn't
-- shrink to a stub for short titles. Mirrors OmniWM's built-in
-- "active-window" widget (app icon + title, click opens the window palette).
-- The title area is the measured text clamped to [minWidth, maxWidth]
-- (set in shell.luau: widgets.title).

local MIN_WIDTH = 480
local MAX_WIDTH = 720

function render(ctx)
    local data = ctx.data
    local settings = data.settings or {}
    local minWidth = tonumber(settings.minWidth) or MIN_WIDTH
    local maxWidth = tonumber(settings.maxWidth) or MAX_WIDTH
    if data.app == "" then
        return ui.box{ w = minWidth, h = 1 }
    end
    local title = if data.title ~= "" then data.title else data.app
    local size = 13
    local measured = ctx.format.measure(title, { size = size, weight = "medium" })
    local width = math.clamp(math.ceil(measured), minWidth, maxWidth)
    return ui.row{
        gap = 5,
        pad = 4,
        radius = 6,
        center = true,
        hover = "foreground/0.08",
        onClick = "open-command-palette windows",
        help = if data.title ~= "" then data.app .. " — " .. data.title else data.app,
        ui.icon{ app = data.bundle, w = 18, h = 18, placeholder = "app.dashed" },
        ui.row{ w = width, scroll = true, marquee = true, maxWidth = width,
            ui.text{ text = title, size = size, weight = "medium", color = "foreground" } },
    }
end
