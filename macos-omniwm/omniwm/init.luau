--!strict
-- Super = Option.  Super+Ctrl = Control+Option.  mango's Alt = Option+Command.
local wm = omniwm
local cmd = wm.cmd
local set = wm.keymap.set
local function sh(line: string) return wm.act.launch({ "/bin/sh", "-c", line }) end

-- Focus (Up/Down: window first, then workspace, which covers both niri and mango)
for _, k in { "Left Arrow", "H" } do set("Option+" .. k, cmd.focus("left")) end
for _, k in { "Right Arrow", "L" } do set("Option+" .. k, cmd.focus("right")) end
for _, k in { "Up Arrow", "K" } do set("Option+" .. k, cmd.focusWindowOrWorkspaceUp()) end
for _, k in { "Down Arrow", "J" } do set("Option+" .. k, cmd.focusWindowOrWorkspaceDown()) end
set("Option+Home", cmd.focusColumn("first"))
set("Option+End", cmd.focusColumn("last"))

-- Move
for _, k in { "Left Arrow", "H" } do set("Option+Shift+" .. k, cmd.moveColumn("left")) end
for _, k in { "Right Arrow", "L" } do set("Option+Shift+" .. k, cmd.moveColumn("right")) end
for _, k in { "Up Arrow", "K" } do set("Option+Shift+" .. k, cmd.moveWindowUp()) end
for _, k in { "Down Arrow", "J" } do set("Option+Shift+" .. k, cmd.moveWindowDown()) end
set("Control+Option+Home", cmd.moveColumnToFirst())
set("Control+Option+End", cmd.moveColumnToLast())
set("Option+[", cmd.consumeOrExpelWindowLeft())
set("Option+]", cmd.consumeOrExpelWindowRight())
set("Option+.", cmd.expelWindowFromColumn())

-- Workspaces
for i = 1, 9 do
    set("Option+" .. i, cmd.switchWorkspace(i))
    set("Option+Shift+" .. i, cmd.moveColumnToWorkspace(i))
end
set("Option+U", cmd.switchWorkspace("next"))
set("Option+I", cmd.switchWorkspace("prev"))
for _, k in { "Down Arrow", "U" } do set("Control+Option+" .. k, cmd.moveColumnToWorkspace("down")) end
for _, k in { "Up Arrow", "I" } do set("Control+Option+" .. k, cmd.moveColumnToWorkspace("up")) end

-- Monitors
for _, k in { "Left Arrow", "H" } do set("Control+Option+" .. k, cmd.focusMonitor("prev")) end
for _, k in { "Right Arrow", "L" } do set("Control+Option+" .. k, cmd.focusMonitor("next")) end
for k, dir in { ["Left Arrow"] = "left", ["Right Arrow"] = "right", ["Up Arrow"] = "up", ["Down Arrow"] = "down", H = "left", L = "right", K = "up", J = "down" } do
    set("Control+Option+Shift+" .. k, cmd.moveToMonitor(dir :: any))
end

-- Size and layout
set("Option+F", cmd.toggleContainerFullPrimarySpan())
set("Option+Shift+F", cmd.toggleFullscreen())
set("Control+Option+F", cmd.expandContainerToAvailablePrimarySpan())
set("Option+R", cmd.cycleSize("forward"))
set("Option+Shift+R", cmd.cycleWindowSecondarySpan("forward"))
set("Control+Option+R", cmd.resetWindowSecondarySpan())
set("Option+-", cmd.setContainerPrimarySpan("-10%"))
set("Option+=", cmd.setContainerPrimarySpan("+10%"))
set("Option+Shift+-", cmd.setWindowSecondarySpan("-10%"))
set("Option+Shift+=", cmd.setWindowSecondarySpan("+10%"))
set("Option+C", cmd.alignColumn("center"))
set("Control+Option+C", cmd.centerVisibleColumns())
set("Option+W", cmd.toggleColumnTabbed())
set("Option+Shift+T", cmd.toggleFocusedWindowFloating())
set("Option+Shift+V", cmd.toggleFloatingFocus())
set("Option+Q", cmd.closeFocusedWindow())
set("Option+O", cmd.toggleOverview())
set("Option+Tab", cmd.toggleOverview())

-- mango's Alt layer
set("Option+Command+F", cmd.toggleFullscreen())
set("Option+Command+E", cmd.setContainerPrimarySpan("100%"))
set("Option+Command+X", cmd.cycleSize("forward"))
set("Option+Command+N", cmd.toggleWorkspaceLayout())
set("Option+Z", cmd.scratchpad("toggle", 1))
set("Option+Shift+Z", cmd.scratchpad("assign", 1))

-- Shell (was: dms ipc call ...)
set("Option+Space", cmd.openCommandPalette("applications"))
set("Option+V", cmd.openCommandPalette("clipboard"))
set("Option+,", cmd.openSettings())
set("Option+N", function() wm.dispatch("shell", "toggle", "notifications") end)
set("Control+Option+P", function() wm.dispatch("shell", "toggle", "control-center") end)

-- Apps
local terminal = sh("open -a Ghostty \"$HOME\" || open -a Terminal")
set("Option+T", terminal)
set("Option+Return", terminal)
set("Option+B", sh("open -a 'Google Chrome' || open -a Safari"))
set("Option+E", sh("open \"$HOME\""))
set("Option+A", sh("open 'x-apple.systempreferences:com.apple.Sound-Settings.extension'"))
set("Control+Shift+Escape", sh("open -a 'Activity Monitor'"))
local screenshot = sh("\"$HOME/mac-rice/screenshot.sh\"") -- like dms screenshot region
set("Command+Shift+S", screenshot)
set("Option+Shift+S", screenshot)
set("Option+Shift+P", sh("pmset displaysleepnow"))

-- Option+Shift+E switches between OmniWM and normal macOS. It is handled by
-- ../toggle, because OmniWM can't hear shortcuts while it is off.

-- OmniWM extras worth keeping (its other default shortcuts are off, see settings.luau)
set("Option+`", cmd.toggleQuakeTerminal())
set("Control+Option+Space", cmd.openCommandPalette())
set("Option+Shift+B", cmd.balanceSizes())
