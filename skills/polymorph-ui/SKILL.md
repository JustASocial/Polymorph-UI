---
name: polymorph-ui
description: Build, extend, debug or migrate Roblox Luau interfaces using the single-file Polymorph UI library. Use for Polymorph windows, tabs, controls, configuration, themes, inputs, cursor behavior and WindUI or Rayfield migrations.
---

# Polymorph UI

Start from the requested behavior. Use the actual library and connect every action to application state. Preserve the user's data and callbacks when changing a script.

## Find the contract

In the Polymorph repository read Example.luau and the relevant document in docs. Search Polymorph.luau for the exact module name, for example `modules["Components.Dropdown"]`. In an installed skill use [the controls guide](https://github.com/JustASocial/Polymorph-UI/blob/main/docs/controls.md) and [the implementation](https://github.com/JustASocial/Polymorph-UI/blob/main/Polymorph.luau). Confirm exact option names before adding behavior.

## Build a window

Use the caller's existing UI instance. In hosts that provide both game:HttpGet and loadstring, a standalone example is

```lua
local UI = assert(loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/JustASocial/Polymorph-UI/main/Polymorph.luau"
)))()
local w = UI:CreateWindow({
    Title = "Display", Layout = "Side", Theme = "Default",
    ToggleKey = "RightShift", UnlockCursorWhenOpen = true,
})
local view = w:Tab({Title = "Camera", Columns = 2})
local camera = workspace.CurrentCamera
local initial = camera.FieldOfView
local zoom = view:Left():Slider({
    Title = "Field of view", Min = 30, Max = 120,
    Value = initial, Flag = "camera.zoom",
    Callback = function(v) camera.FieldOfView = v end,
})
view:Right():Button({
    Title = "Reset camera",
    Callback = function() zoom:Set(initial) end,
})
return w
```

- Prefer one tab per task. Use Columns = 2 before Left or Right. Use Section with Opened for groups whose height changes. Card needs an explicit Height.
- Use Title, Desc, Value, Flag and Callback. Give each persisted control a stable unique flag. A single Dropdown returns a scalar and Multi = true returns an array. Slider uses Min, Max and Step. Keybind uses OnPress and OnRelease for actions. Callback tracks rebinding.
- Use handle:Get(), handle:Set(value), handle:Set(value, true) for silent updates and handle:Reset(). Visuals mount lazily. Avoid reading Root before mount. Change visibility with w:Open(), w:Close() or w:Toggle(). Use w:Destroy() for teardown. w:SetNavigationVisible(false) only hides tabs.
- Set Layout to Side, Top or Bottom. Default follows the holiday calendar unless AutoHolidays is false. Use w:SetTheme, w:SetCursor and w:SetBackground. Keep the system cursor available when minimizing. Respect a game-owned camera lock.
- For file profiles, check UI:Capabilities() and the host file API first. Configure configuration = {customFolder="Display", fileName="Default", autoLoad=true, autoSave=true, autoFlags=false}. Handle failure results from Save and Load. Keep secrets and transient fields out of profiles.
- During migration check defaults, flags, slider bounds, dropdown callback types and keybind modes. Preserve unrelated code, including nested callbacks. Mark unknown methods for review. Never execute arbitrary uploaded scripts to test migration.

## Verify

Compile with luau-compile --null when available. Run only trusted examples in the target environment. Check open, close, reopen, destruction, phone sizing, layout changes, profile round trips and the real effect of each callback. Separate host limitations from verified behavior in your report.

