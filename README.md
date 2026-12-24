<p align="center">
  <a href="https://polymorph-ui.jpjgho.workers.dev/"><img src="site/wordmark.png" width="390" alt="Polymorph UI" /></a>
</p>
<h1 align="center"><a href="https://github.com/JustASocial/Polymorph-UI">Polymorph UI</a></h1>
<p align="center"><b>A single Luau library for Roblox interfaces, themes and saved workspaces.</b></p>
<p align="center">
  <a href="Polymorph.luau"><img alt="Library" src="https://img.shields.io/badge/Library-183e35?style=for-the-badge" /></a>
  <a href="Example.luau"><img alt="Example" src="https://img.shields.io/badge/Example-275b4e?style=for-the-badge" /></a>
  <a href="https://polymorph-ui.jpjgho.workers.dev/#elements"><img alt="Elements" src="https://img.shields.io/badge/Elements-317160?style=for-the-badge" /></a>
  <a href="skills/polymorph-ui/SKILL.md"><img alt="AI skill" src="https://img.shields.io/badge/AI_skill-3b534d?style=for-the-badge" /></a>
</p>
<p align="center">
  <a href="https://github.com/JustASocial/Polymorph-UI/stargazers"><img alt="Stars" src="https://img.shields.io/github/stars/JustASocial/Polymorph-UI?style=flat-square&color=245048" /></a>
  <img alt="Last update" src="https://img.shields.io/github/last-commit/JustASocial/Polymorph-UI?style=flat-square&color=245048" />
</p>

![Polymorph UI in Roblox, showing the interface settings, accent picker and window controls](docs/published.png)

[Library](Polymorph.luau) · [Interactive example](Example.luau) · [Controls](docs/controls.md) · [Motion](docs/effects.md) · [Appearance](docs/appearance.md) · [Profiles and keys](docs/profiles.md) · [Music](docs/music.md)

[Lighting and weather](docs/appearance.md#shaders) · [Cursor trails](docs/appearance.md#pointers-and-trails) · [Header actions and widgets](docs/appearance.md#header-and-sidebar)

[Website](https://polymorph-ui.jpjgho.workers.dev/) · [Rebuilder](https://polymorph-ui.jpjgho.workers.dev/#rebuilder) · [Interactive controls](https://polymorph-ui.jpjgho.workers.dev/#elements) · [Minis](https://github.com/JustASocial/Polymorph-Minis) · [AI skill](skills/polymorph-ui/SKILL.md)

## Run the example

In a Luau host that provides client-side `loadstring` and `game:HttpGet`, this opens the English showcase. Use the sidebar search to jump to a control or page. The window releases the mouse lock by default. Turn off **Appearance → Unlock cursor while open** to keep the game’s lock. Use the menu beside the title to hide the tabs in any layout. Hold the right mouse button for camera control. The default scale is 110%. Phones keep the horizontal window and scale it to fit the safe area.

```lua
local window = assert(loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/JustASocial/Polymorph-UI/main/Example.luau"
)))()
```

The example fetches the current library from `main`. Review the code before running it. For a fixed version, keep a local copy of [Polymorph.luau](Polymorph.luau) or use a commit hash in the URL.


## Build a window

```lua
local UI = assert(loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/JustASocial/Polymorph-UI/main/Polymorph.luau"
)))()

local window = UI:CreateWindow({
    Title = "Preferences",
    Size = UDim2.fromOffset(894, 536),
    SidebarWidth = 182,
    Layout = "Side",
    Theme = "Default",
    AutoHolidays = true,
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
| Ctrl + S | Save the active profile in the example |
| Drag the title or the minimized button | Move the window or its compact handle |

Click the key in the header to rebind it, or open **Shortcuts** for all three actions.

## Explore the example

![Window layout and scroll settings in Roblox](docs/motion.png)

**Typography** changes the real page title. **Buttons** sets the default style, hover animation and header actions. The [motion guide](docs/effects.md) lists the available effects.

| Tab | What to try |
| --- | --- |
| [Appearance](docs/appearance.md) | Search 30 palettes, edit custom colors or select one of eight holiday themes |
| [Profiles](docs/profiles.md) | Save a layout, import JSON and edit shortcuts |
| Backgrounds | Choose a window-wide pattern and adjust its speed and intensity |
| Colors | Edit the custom palette or restore the original colors |
| Interaction, Scroll & layout | Set click feedback, track thickness, pinned tabs and page transitions |
| Inputs, Sliders | Write notes, change the window scale or set a frame target |
| Popups | Edit colors in a drawer or save a profile with a confirmation dialog |
| [Design tools](docs/extra-controls.md), Editing, Media | Compare colors, reorder a list or inspect images |
| [Avatar](docs/avatar.md) | Try catalog items, copy a player’s outfit, undo edits or wear clothing locally |
| [Shaders](docs/appearance.md#shaders) | Choose among 16 environments, from light snow to a blizzard |
| [Music](docs/music.md) | Discover and search Roblox audio, import URLs, organize playlists and mark favorites |

![Roblox music recommendations](docs/music.png)

The player searches the Roblox catalog and plays authorized audio through Sound. Playlists, likes and volume are stored with the profile.

## Core components

![Two columns of working selection controls in the Roblox client](docs/gallery.png)

The screenshots were captured in Roblox. Frame times reflect the session shown.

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

The library embeds 16,558 icon entries across five packs from [Footagesus/Icons](https://github.com/Footagesus/Icons/tree/46d30c19ba7bc601d6ec794a48dc3a89568b1eec). Use `gravity:keyboard`, `geist:sparkles`, `solar:home-linear`, `craft:zoom-out-stroke` or `sfsymbols:HouseFill`. Roblox loads the image assets when used. Asset availability and the terms of each icon set still apply. The catalog license is in [THIRD_PARTY.txt](THIRD_PARTY.txt).

```lua
local names = UI.Icons.List("gravity", "folder")
UI.Icons.AddIcons("project", { save = UI.Icons.GetIcon("gravity:folder-check") })
left:Button({ Title = "Save profile", Icon = "project:save", Callback = function()
    window:Save()
end })
```

For your own artwork, pass an asset ID or an `rbxassetid://` string as the value in `AddIcons`. A sprite can supply `Image`, `ImageRectSize` and `ImageRectOffset`.

## Host support

`UI:Capabilities()` reports optional features. Profiles use `writefile`, `readfile`, `isfile`, `isfolder` and `makefolder`. Copy uses `setclipboard`, `toclipboard` or `clipboard.set`. The raw example uses `game:HttpGet` and `loadstring`. An optional `request` callback handles online translation and GitHub star counts. Screen sampling depends on CaptureService and EditableImage. No clipboard read or game traffic interception is required.


## Regression checks

Run `python tests/check.py` with the Luau CLI on PATH. The checks exercise the bundled mouse controller with input events, slider rounding, header layout, seasonal masks, calendar rules and palette names. Visual rendering and game-specific camera behavior require a Roblox client.
