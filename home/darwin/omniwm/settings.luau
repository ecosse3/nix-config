--!strict
-- OmniWM 0.9 settings, ported from the old omniwm-settings.toml.
-- Managed by Home Manager (home/darwin/omniwm.nix): edits made in OmniWM's
-- Settings window are overwritten on the next switch, so copy them back here.
--
-- Port notes (what the in-app TOML importer would also do):
--   * appearance.mode dropped: OmniWM now follows the macOS appearance.
--   * gestures.mouseMoveModifierKey / mouseResizeModifierKey dropped: native
--     title-bar drag and edge resize replace the Option-drag modifiers.
--   * monitorRoutingOverrides moved to routing.arrangements.
--   * setContainer/Window*Span.{de,in}crease10Percent -> resize*Span.{shrink,grow}.
--   * toggleScratchpadWindow -> toggleScratchpad.1,
--     assignFocusedWindowToScratchpad -> assignFocusedWindowToScratchpad.1.
--   * Hotkeys that were "Unassigned" are omitted: any action not listed here
--     stays unassigned (only undo/redo get their defaults, when the keys are free).
--   * niri.visibleContainerCount kept at 2 (0.9 defaults it to Off).

local settings: OmniWMSettings = {
    general = {
        animationsEnabled = true,
        defaultLayoutType = "niri",
        hotkeysEnabled = true,
        hyperKeyModifiers = "Control+Option+Command",
        ipcEnabled = true,
        preventSleepEnabled = false,
        systemHyperTrigger = "None",
        updateChecksEnabled = true,
    },

    borders = {
        enabled = true,
        width = 1.0,
        color = { red = 0.92, green = 0.92, blue = 0.92, alpha = 0.5 },
    },

    clipboard = {
        historyEnabled = false,
        maxItemBytes = 8388608,
        maxItems = 200,
        maxTotalBytes = 67108864,
    },

    dwindle = {
        defaultSplitRatio = 1.0,
        moveToRootStable = true,
        singleWindowFit = "1440x1080",
        smartSplit = false,
        splitWidthMultiplier = 1.0,
        useGlobalGaps = true,
    },

    focus = {
        crossesMonitorAtEdge = true,
        followsMouse = false,
        followsWindowToMonitor = false,
        lockModifier = "off",
        moveCrossesMonitorAtEdge = true,
        moveMouseToFocusedWindow = false,
        raiseOnMouseFocus = true,
    },

    gaps = {
        size = 16.0,
        fullscreenUsesOuterGaps = false,
        -- Niri also adds the inner gap (size) at screen edges, so the effective top
        -- margin is outer.top + 16. Bar-to-window spacing matches the space above
        -- the Dock (bottom 20 + 16 = 36pt). Laptop alone: 36pt under the
        -- reserved full-width bar.
        outer = { top = 20.0, bottom = 20.0, left = 0.0, right = 0.0 },
    },

    gestures = {
        fingerCount = 3,
        invertDirection = true,
        scrollEnabled = true,
        scrollModifierKey = "optionShift",
        scrollSensitivity = 5.0,
        trackpadScrollStyle = "snap",
        workspaceSwipeAxis = "vertical",
        workspaceSwipeEnabled = true,
        workspaceSwipeFingerCount = 3,
    },

    -- External monitors: floating bar at 8pt from the top, 32pt tall, and it
    -- reserves no space (shell.luau). Windows start 36pt under it, like the
    -- space above the Dock: 8 + 32 + 36 = 76pt = outerGapTop 60 + Niri's 16pt edge gap.
    monitorGapOverrides = {
        {
            id = "507B2420-76FB-412A-B532-0920D7E56743",
            monitorName = "Mi Monitor",
            monitorDisplayUUID = "C416888D-4834-4018-AF91-016E8C17BD68",
            outerGapTop = 60.0,
        },
        {
            id = "7BEB9B21-4598-49C3-BCA9-2D7D6667DBB8",
            monitorName = "M28U",
            monitorDisplayUUID = "785EFC4D-7715-43FA-A659-14793344030C",
            outerGapTop = 60.0,
        },
    },

    -- Let the bar's weather widget reach open-meteo.com without a prompt.
    shellPermissions = {
        services = { weather = true },
    },

    hiddenBar = {
        enabled = true,
        -- Apps whose menu bar icons go into the bar's tray panel (widgets/tray).
        hiddenBundleIDs = {
            "cc.ffitch.shottr", -- Shottr
        },
        rehideIntervalSeconds = 5.0,
    },

    mouseWarp = {
        constrainToArrangement = false,
        enabled = true,
        margin = 1,
    },

    niri = {
        alwaysCenterSingleColumn = true,
        centerFocusedColumn = "never",
        containerPrimarySpanPresets = { 1 / 3, 0.5, 2 / 3, 5 / 6, 1.0 },
        infiniteLoop = false,
        singleWindowFit = "container_primary_span",
        visibleContainerCount = 2,
    },

    overview = {
        zoom = 1.0,
        backdrop = { red = 0.05, green = 0.05, blue = 0.08, alpha = 1.0 },
        windowBorders = {
            normal = { red = 0.3, green = 0.3, blue = 0.35, alpha = 0.5 },
            hovered = { red = 0.4, green = 0.6, blue = 1.0, alpha = 1.0 },
            selected = { red = 0.3, green = 0.8, blue = 0.4, alpha = 1.0 },
        },
    },

    quakeTerminal = {
        enabled = true,
        animationDuration = 0.2,
        autoHide = false,
        backgroundBlurRadius = 0,
        backgroundEffect = "standardBlur",
        heightPercent = 50.0,
        widthPercent = 50.0,
        monitorMode = "focusedWindow",
        opacity = 1.0,
        position = "center",
    },

    routing = {
        mode = "custom",
        arrangements = {
            {
                id = "03B1ECB1-0F7D-4848-807D-8F2377D75AD3",
                monitors = {
                    {
                        monitorName = "Mi Monitor",
                        monitorDisplayUUID = "C416888D-4834-4018-AF91-016E8C17BD68",
                        gridColumn = 0,
                        gridRow = 0,
                    },
                    {
                        monitorName = "M28U",
                        monitorDisplayUUID = "785EFC4D-7715-43FA-A659-14793344030C",
                        gridColumn = 1,
                        gridRow = 0,
                    },
                },
            },
        },
    },

    scratchpads = {
        labels = {},
    },

    statusBar = {
        showAppNames = false,
        showWorkspaceName = false,
        useWorkspaceId = false,
    },

    workspaceBar = {
        enabled = true,
        backgroundOpacity = 0.05,
        deduplicateAppIcons = true,
        excludedBundleIDs = {},
        height = 28.0,
        hideEmptyWorkspaces = false,
        hideInNativeFullscreen = false,
        notchActiveZoneWidth = 180.0,
        notchMode = "moveBelowMenuBar",
        position = "overlappingMenuBar",
        reserveLayoutSpace = false,
        revealHoldMilliseconds = 200.0,
        revealModifier = "off",
        showFloatingWindows = true,
        showLabels = true,
        systemStatsButton = false,
        windowLevel = "popup",
        xOffset = 0.0,
        yOffset = -42.0,
    },

    appRules = {
        { id = "6A31F08A-4051-4354-B439-42F4C71894A3", bundleId = "com.openai.codex", minWidth = 800.0, minHeight = 600.0 },
        { id = "4BA546DA-2875-4BEF-B13F-1539E833B1A0", bundleId = "com.eltima.cmd1.pro.mas", minWidth = 950.0, minHeight = 550.0 },
        { id = "486CEFA6-69AA-4A3C-AF27-BCD38F4F138B", bundleId = "com.google.Chrome", minWidth = 500.0, minHeight = 375.0 },
        { id = "979F05F4-FFA2-4EDD-B23F-08A9944C759F", bundleId = "dev.zed.Zed", minWidth = 360.0, minHeight = 240.0 },
        { id = "81426D13-C1A5-475E-AFBC-00BBA05042D0", bundleId = "com.apple.Safari", minWidth = 574.0, minHeight = 220.0 },
        { id = "1CF39647-F30D-4E76-9686-79B551F1B094", bundleId = "app.zen-browser.zen", minWidth = 500.0, minHeight = 495.0 },
        { id = "005C00D3-F665-47F8-BDAE-D80790E9E46B", bundleId = "org.mozilla.firefox", minWidth = 500.0, minHeight = 120.0 },
        { id = "C21156B1-0224-4998-97E3-8F4FA65B9F3B", bundleId = "company.thebrowser.dia", minWidth = 500.0, minHeight = 420.0 },
        { id = "2DE9390B-0DB4-4D0C-9ABA-06F76F1D4EA9", bundleId = "com.spotify.client", assignToWorkspace = "5", minWidth = 800.0, minHeight = 600.0 },
        { id = "AF752D95-8497-4844-BE20-4C93E73BAEF2", bundleId = "com.hnc.Discord", minWidth = 800.0, minHeight = 500.0 },
        { id = "7876C9EF-437E-4D4F-9C27-B1B02F4AABCE", bundleId = "com.mitchellh.ghostty", assignToWorkspace = "2", minWidth = 90.0, minHeight = 48.0 },
        { id = "8ECAB78B-BCDD-4245-BC25-1609A49B1C86", bundleId = "com.microsoft.Outlook", minWidth = 930.0, minHeight = 650.0 },
        { id = "552FB77D-BF0E-4737-90A6-B5BC6986C579", bundleId = "com.apple.MobileSMS", minWidth = 660.0, minHeight = 320.0 },
        { id = "606A510D-84F7-4551-9390-5BFF52CFE024", bundleId = "com.tinyspeck.slackmacgap", assignToWorkspace = "4" },
        { id = "E9DD170F-9A08-4786-819A-8AAE515CEEAF", bundleId = "com.neovide.neovide", assignToWorkspace = "3", minWidth = 360.0, minHeight = 240.0 },
    },

    hotkeys = {
        -- Workspaces: Hyper+Q..U switch, Hyper+Shift+Q..U move window
        { id = "switchWorkspace.0", binding = "Hyper+Q" },
        { id = "moveToWorkspace.0", binding = "Hyper+Shift+Q" },
        { id = "switchWorkspace.1", binding = "Hyper+W" },
        { id = "moveToWorkspace.1", binding = "Hyper+Shift+W" },
        { id = "switchWorkspace.2", binding = "Hyper+E" },
        { id = "moveToWorkspace.2", binding = "Hyper+Shift+E" },
        { id = "switchWorkspace.3", binding = "Hyper+R" },
        { id = "moveToWorkspace.3", binding = "Hyper+Shift+R" },
        { id = "switchWorkspace.4", binding = "Hyper+T" },
        { id = "moveToWorkspace.4", binding = "Hyper+Shift+T" },
        { id = "switchWorkspace.5", binding = "Hyper+Y" },
        { id = "moveToWorkspace.5", binding = "Hyper+Shift+Y" },
        { id = "switchWorkspace.6", binding = "Hyper+U" },
        { id = "moveToWorkspace.6", binding = "Hyper+Shift+U" },
        { id = "workspaceBackAndForth", binding = "Hyper+Tab" },

        -- Scratchpad
        { id = "toggleScratchpad.1", binding = "Hyper+S" },
        { id = "assignFocusedWindowToScratchpad.1", binding = "Hyper+Shift+S" },

        -- Focus
        { id = "focus.left", binding = "Hyper+A" },
        { id = "focus.up", binding = "Hyper+P" },
        { id = "focus.right", binding = "Hyper+D" },
        { id = "focusMonitorNext", binding = "Hyper+N" },
        { id = "focusColumn.0", binding = "Hyper+1" },
        { id = "focusColumn.1", binding = "Hyper+2" },
        { id = "focusColumn.2", binding = "Hyper+3" },
        { id = "focusColumn.3", binding = "Hyper+4" },
        { id = "focusColumn.4", binding = "Hyper+5" },
        { id = "focusColumn.5", binding = "Hyper+6" },
        { id = "focusColumn.6", binding = "Hyper+7" },
        { id = "focusColumn.7", binding = "Hyper+8" },
        { id = "focusColumn.8", binding = "Hyper+9" },

        -- Move
        { id = "move.left", binding = "Hyper+H" },
        { id = "move.down", binding = "Hyper+J" },
        { id = "move.up", binding = "Hyper+K" },
        { id = "move.right", binding = "Hyper+L" },
        { id = "moveWindowToMonitor.left", binding = "Hyper+C" },
        { id = "moveWindowToMonitor.right", binding = "Hyper+V" },
        { id = "moveColumn.left", binding = "Hyper+Left Arrow" },
        { id = "moveColumn.right", binding = "Hyper+Right Arrow" },
        { id = "moveColumnToFirst", binding = "Hyper+Home" },
        { id = "moveColumnToLast", binding = "Hyper+End" },
        { id = "toggleColumnTabbed", binding = "Hyper+Shift+Tab" },

        -- Fullscreen / floating
        { id = "toggleFullscreen", binding = "Hyper+F" },
        { id = "toggleNativeFullscreen", binding = "Hyper+Shift+F" },
        { id = "toggleFocusedWindowFloating", binding = "Hyper+Shift+V" },
        { id = "raiseAllFloatingWindows", binding = "Hyper+Shift+X" },

        -- Sizing
        { id = "cycleSizeForward", binding = "Hyper+Period" },
        { id = "cycleSizeBackward", binding = "Hyper+Comma" },
        { id = "cycleWindowPrimarySpanForward", binding = "Hyper+G" },
        { id = "resizeContainerPrimarySpan.shrink", binding = "Hyper+Minus" },
        { id = "resizeContainerPrimarySpan.grow", binding = "Hyper+Equal" },
        { id = "resizeWindowSecondarySpan.shrink", binding = "Hyper+Shift+Minus" },
        { id = "resizeWindowSecondarySpan.grow", binding = "Hyper+Shift+Equal" },
        { id = "balanceSizes", binding = "Hyper+B" },
        { id = "resizeFocusedWindow.grow", binding = "Hyper+O" },
        { id = "resizeFocusedWindow.shrink", binding = "Hyper+I" },

        -- UI
        { id = "openCommandPalette", binding = "Hyper+Space" },
        { id = "openMenuAnywhere", binding = "Hyper+M" },
        { id = "toggleHiddenBarPanel", binding = "Hyper+Shift+M" }, -- menu bar extras (system tray)
        { id = "toggleWorkspaceBarVisibility", binding = "Hyper+Shift+P" },
        { id = "toggleQuakeTerminal", binding = "Hyper+Grave" },
        { id = "toggleOverview", binding = "Command+O" },
    },

    workspaces = {
        { id = "AD36F001-C57E-41A5-AC1D-DF5249D007F0", name = "1", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "454CECD4-5E9D-4ED1-95D7-979D48817F5F", name = "2", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "BEB842B5-E894-4791-9FD1-397C3CDD3538", name = "3", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "248AA883-2261-4D45-943C-79C0E46A232B", name = "4", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "8B8C45D6-CE9E-41D9-BD50-BE4989D5E3DE", name = "5", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "5953F2BF-A378-4266-91B2-287174C4FA4D", name = "6", displayName = "❤️", layoutType = "niri", monitorAssignment = { type = "secondary" } },
        { id = "A7D5E104-6985-4516-8ED5-07F144F2A33D", name = "7", displayName = "🚀", layoutType = "niri", monitorAssignment = { type = "secondary" } },
    },
}

return settings
