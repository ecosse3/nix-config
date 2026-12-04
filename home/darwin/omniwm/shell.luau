--!strict
-- OmniWM shell (bar) overrides, layered on top of the built-in "default"
-- profile (~/.config/omniwm/shell/default/shell.luau). Managed by Home Manager.
--
-- The default profile makes the bar full width over the menu bar. Keep that on
-- the built-in display (laptop on its own), but use the compact floating bar on
-- the external monitors. Bar settings can't be computed from the connected
-- displays, so this is done per monitor: when the laptop runs alone it's full
-- width; on Mi Monitor / M28U it floats.
return {
    -- Weather widget location (looked up on open-meteo.com).
    weather = { city = "Legionowo", units = "celsius" },

    profiles = {
        default = {
            -- Built-in trailing widgets, with the "tray" button (widgets/tray)
            -- in front: it opens the menu bar extras (system tray) panel.
            trailing = {
                "tray",
                "privacy",
                "media",
                "notifications",
                "volume",
                "wifi",
                "battery-details",
                "control-center",
                "system-stats",
                "calendar",
                "weather",
                "clock",
            },
            -- A floating bar is exactly as wide as its widgets; a longer title
            -- cap (default 260) is what makes it longer.
            -- "title" (widgets/title) replaces the built-in active-window widget:
            -- same look, but with a minimum width so the floating bar keeps
            -- a steady length. Its title area is clamped to [minWidth, maxWidth].
            center = { "title" },
            -- Built-in drop order (first = kept longest when space is short),
            -- with "title" in place of "active-window" and "tray" added.
            priority = {
                "workspaces",
                "app-menu",
                "apple-menu",
                "clock",
                "control-center",
                "omniwm",
                "privacy",
                "calendar",
                "hidden-bar",
                "tray",
                "battery-details",
                "wifi",
                "volume",
                "notifications",
                "scratchpads",
                "system-stats",
                "media",
                "weather",
                "title",
            },
            widgets = {
                title = { minWidth = 480, maxWidth = 720 },
            },
            -- At overlappingMenuBar a floating bar's bottom edge starts at the top of the
            -- screen, so yOffset = -(bar height 32 + 8pt gap) leaves 8pt above it.
            monitorBarOverrides = {
                {
                    id = "6B8CD105-A9EA-479E-BE70-5D6040D30BF3",
                    monitorName = "Mi Monitor",
                    monitorDisplayUUID = "C416888D-4834-4018-AF91-016E8C17BD68",
                    fullWidth = false,
                    yOffset = -40,
                    -- Floating: don't reserve a strip; settings.luau monitorGapOverrides
                    -- puts windows 8pt under the bar instead.
                    reserveLayoutSpace = false,
                },
                {
                    id = "223D4F1C-CE16-4A53-B235-EA76D511B890",
                    monitorName = "M28U",
                    monitorDisplayUUID = "785EFC4D-7715-43FA-A659-14793344030C",
                    fullWidth = false,
                    yOffset = -40,
                    -- Floating: don't reserve a strip; settings.luau monitorGapOverrides
                    -- puts windows 8pt under the bar instead.
                    reserveLayoutSpace = false,
                },
            },
        },
    },
}
