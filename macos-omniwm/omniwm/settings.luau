--!strict
-- Ported from StreetLamp05/dots (niri + mango + DMS purple)
local purple = { red = 0.8157, green = 0.7373, blue = 1.0, alpha = 1.0 } -- #d0bcff

local settings: OmniWMSettings = {
    general = {
        defaultLayoutType = "niri",
        animationsEnabled = true,
        slideWorkspaceSwitches = true,
        workspaceSlideDirection = "vertical",
    },
    niri = {
        centerFocusedColumn = "never",
        defaultContainerPrimarySpan = 0.5,
        containerPrimarySpanPresets = { 0.33333, 0.5, 0.66667 },
        singleWindowFit = "fill",
        resizeStepPercent = 10,
        infiniteLoop = false,
    },
    gaps = { size = 4, outer = { left = 4, right = 4, top = 4, bottom = 4 } },
    borders = { enabled = true, width = 2, color = purple },
    focus = {
        followsMouse = true,
        followsMouseOnlyFullyVisible = true, -- niri: max-scroll-amount="0%"
        moveMouseToFocusedWindow = true,     -- mango: warpcursor=1
    },
    gestures = {
        scrollEnabled = true,
        fingerCount = 3,
        invertDirection = true,
        trackpadScrollStyle = "snap",
        workspaceSwipeEnabled = true,
        workspaceSwipeFingerCount = 3,
        workspaceSwipeAxis = "vertical",
        workspaceSwipeEdgeBehavior = "none",
        overviewGestureEnabled = true,
        overviewGestureFingerCount = 4,
        mouseMoveModifier = "option",
    },
    clipboard = { historyEnabled = true },
    workspaceBar = { hideInNativeFullscreen = true }, -- keep the bar off fullscreen videos
    -- Listing any hotkey leaves all other built-in global shortcuts unassigned.
    -- All binds live in init.luau.
    hotkeys = { { id = "switchWorkspace.0", binding = "Unassigned" } },
    -- Same as the OmniWM defaults, minus the emoji names on 6 and 7.
    workspaces = {
        { id = "15F6B124-9C5E-44E8-9587-71261ABDB6C0", name = "1", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "6D3CFC08-D0E0-45A3-BEAC-EBB902D8A8DC", name = "2", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "3604AC5E-5224-4095-A2F2-6992FF5E040A", name = "3", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "C785186B-333D-4FD5-AF6B-CE4AD8C659D6", name = "4", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "4BB91C57-65F6-41B0-B874-926328832E27", name = "5", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "EBD53D13-DB3D-4FF5-893D-66F5A73CA0DA", name = "6", layoutType = "niri", monitorAssignment = { type = "secondary" } },
        { id = "6B8B912E-7BED-4D29-A3EE-CA2033749FA7", name = "7", layoutType = "niri", monitorAssignment = { type = "secondary" } },
        { id = "B2F68642-4FC8-40CC-9B30-F47A5791477E", name = "8", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "4EAEABD7-A0EC-4679-BEA9-4ADCEC28B42E", name = "9", layoutType = "niri", monitorAssignment = { type = "main" } },
    },
}
return settings
