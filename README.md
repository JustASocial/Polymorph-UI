# Polymorph UI

A single-file Luau interface library for Roblox. Build a settings window with two columns, change its colors at runtime, and save preferences between sessions.

![Polymorph UI in Roblox, showing the interface settings, accent picker and window controls](docs/published.png)

[Library](Polymorph.luau) · [Interactive example](Example.luau) · [Component guide](docs/controls.md) · [Profiles and keys](docs/profiles.md)

## Run the example

In a Luau host that provides client-side `loadstring` and `game:HttpGet`, this opens the English showcase. Use **Components** in the sidebar for the full gallery. Expand a section to mount its controls.

```lua
local window = assert(loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/JustASocial/Polymorph-UI/main/Example.luau"
)))()
```

The example fetches the current library from `main`. Review the code before running it. For a fixed version, keep a local copy of [Polymorph.luau](Polymorph.luau) or use a commit hash in the URL.

**Roblox Studio** — Put the contents of `Polymorph.luau` into a ModuleScript named `Polymorph` in ReplicatedStorage. In a LocalScript, use `local UI = require(game.ReplicatedStorage.Polymorph)` in place of the loader. Standard LocalScripts do not provide the filesystem functions or HTTP loader used by the standalone example.

## Build a window

```lua
local UI = assert(loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/JustASocial/Polymorph-UI/main/Polymorph.luau"
)))()

local window = UI:CreateWindow({
    Title = "Preferences",
    Size = UDim2.fromOffset(894, 536),
    SidebarWidth = 182,
    Telemetry = true,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "Preferences",
        FileName = "Default",
    },
})

local tab = window:Tab({ Title = "Interface", Icon = "gravity:display", Columns = 2 })
local left, right = tab:Left(), tab:Right()

left:Toggle({
    Title = "Frame counter",
    Desc = "Show performance in the sidebar",
    Flag = "fps",
    Value = true,
    Callback = function(on) window:SetTelemetry(on) end,
})

left:Slider({
    Title = "Window scale",
    Flag = "scale",
    Variant = "Wavy",
    Min = 75, Max = 125, Step = 5, Value = 100, Suffix = "%",
    Callback = function(value) window:SetScale(value / 100) end,
})

right:Colorpicker({
    Title = "Accent",
    Flag = "accent",
    Value = Color3.fromHex("CEC0ED"),
    Callback = function(color)
        UI:AddTheme({ Name = "Personal", Primary = color })
        UI:SetTheme("Personal")
    end,
})
```

Each column stacks its controls independently. Use `Column = 2` on an element or call `tab:Right()`. At narrow widths the second column moves below the first.

| Shortcut | Action |
| --- | --- |
| RightShift | Hide or reopen the window |
| Ctrl + K | Search tabs and controls |
| Escape | Close a dismissible overlay |
| Drag the title | Move the window |

[See the settings layout without Quick Save](docs/home.png)

## Inside the gallery

![Two columns of working inputs, switches and sliders in the Roblox client](docs/gallery.png)

The demo includes an icon catalog, searchable selection, five slider styles, dialogs, a live key form and a virtualized table. The screenshots are captures from Roblox. Frame timings in them belong to that session.

## Customize one control

```lua
local save = left:Button({
    Title = "Save",
    Icon = "gravity:folder-check",
    Style = {
        Colors = { Primary = "#93DCCA", Ink = "#112722" },
        Radius = { Pill = 12 },
        PressScale = 0.96,
    },
    Async = function()
        local ok, reason = window:Save()
        if not ok then UI:Notify({ Title = tostring(reason) }) end
        return ok
    end,
})
```

Use `UI:SetMotion(false, 0.85)` for faster feedback or `UI:SetMotion(true)` to disable travel and keep fades. Call `window:Unload()` to dispose of one window, or `UI:Unload()` to close all windows from that library instance.

## Icons

The library embeds the metadata for five packs from [Footagesus/Icons](https://github.com/Footagesus/Icons/tree/46d30c19ba7bc601d6ec794a48dc3a89568b1eec). Use `gravity:keyboard`, `geist:sparkles`, `solar:home-linear`, `craft:zoom-out-stroke` or `sfsymbols:HouseFill`. Roblox loads the image assets when used. Asset availability and the terms of each icon set still apply. The catalog license is in [THIRD_PARTY.txt](THIRD_PARTY.txt).

```lua
local names = UI.Icons.List("gravity", "folder")
UI.Icons.AddIcons("project", { save = UI.Icons.GetIcon("gravity:folder-check") })
left:Button({ Title = "Save profile", Icon = "project:save", Callback = function()
    window:Save()
end })
```

For your own artwork, pass an asset ID or an `rbxassetid://` string as the value in `AddIcons`. A sprite can supply `Image`, `ImageRectSize` and `ImageRectOffset`.
