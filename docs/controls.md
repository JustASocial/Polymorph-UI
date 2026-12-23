# Controls

Create a window, add a tab, then call a constructor on the tab, a column, or a section. A component can also mount directly under a GuiObject with `UI:Create("Toggle", parent, options)`.

## Layout

```lua
local tab = window:Tab({ Title = "Display", Columns = 2 })
local panel = tab:Left():Card({ Title = "Motion", Icon = "geist:sparkles", Height = 126 })
panel:Toggle({
    Title = "Reduce motion",
    Compact = true,
    Callback = function(on) UI:SetMotion(on) end,
})
local options = tab:Right():Accordion({ Title = "Advanced", Expanded = false })
options:Slider({
    Title = "Tempo", Min = 50, Max = 200, Value = 100, Variant = "Stepped",
    Callback = function(value) UI:SetMotion(UI.Motion.reduced, value / 100) end,
})
```

Cards use an explicit pixel height. Sections and accordions measure their contents when expanded. Tabs mount their visuals on first selection. Use `handle:Get()` or `handle:Set(value)` before mounting. `handle.Root` exists after mounting. Use `handle:Set(value, true)` to skip callbacks, `handle:Lock()`, `handle:Unlock()` and `handle:Destroy()` to manage a control. Section builders expose the underlying handle as `.Handle`.

| Area | Constructors |
| --- | --- |
| Selection | Toggle, CardCheckbox, CardRadio, Rating, Keybind |
| Input | Input, PasswordInput, Error, LuaTextarea, SegmentedKeyInput, SearchInput, NumberStepper, FileDropzone, DateTimePicker |
| Values | Slider, Dropdown, Combobox, Colorpicker, BezierCurve |
| Actions | Button, SplitButton, ConnectedButtonGroup, FABDock, OpenButton |
| Navigation | SegmentedControl, ModeSwitcher, HorizontalTabs, VerticalTabSection, Stepper, Breadcrumbs, Pagination |
| Labels | TopbarTags, FilterChips, DismissibleTags, Dividers, Keycaps, Badges |
| Overlays | Dialog, KeySystem, Popup, ContextMenu, SlideOverDrawer, Tooltip |
| Feedback | Notification, Snackbar, InlineAlert, Progress, Skeleton, EmptyState |
| Content | Section, Accordion, Paragraph, Carousel, CodeBlock, Avatar, AvatarGroup, DataTable, TreeView |

See [animations and backgrounds](effects.md), [additional controls](extra-controls.md), [appearance](appearance.md) and [music](music.md). [Example.luau](../Example.luau) groups working controls by task. Search the file for a constructor to see its full setup.

## Values and interactions

* Sliders accept `Linear`, `Wavy`, `Stepped`, `Range`, `CapsuleInset` or `Bipolar`. Pass a two-number array for a range. A slider also accepts `Value = { Min = 0, Max = 100, Default = 50 }`.
* Use `Values` for dropdowns and `Items` for segmented controls. A menu item may specify `Title`, `Value`, `Icon`, `IconColor`, `Badge`, `Primary` and `Locked`. The selected value and chips keep their icons. With `Multi = true`, pass an array as the value.
* A color picker callback receives a Color3 and transparency. The eyedropper hides the window, requests an in-game screenshot and reads pixels in an EditableImage. The lens magnifies up to 13 × 13 pixels. Escape or right click cancels. Capture and image conversion require client support. A capture failure restores the window. Pass an existing EditableImage to `picker:Pick(image)` or supply `ImageSource` when capture is unavailable.
* FileDropzone accepts pasted JSON, `Browse` returning text and a name, or a `Dropped` signal from the host. A standard Roblox client has no desktop drag-and-drop bridge.
* Copy controls use `UI:Copy` or a custom `CopyText` callback. Clipboard access is optional. `Paste` can be provided independently.
* Tables accept a `Columns` array and `Rows`. Tree nodes accept `Name`, `Expanded` and `Children`. Use `OnSelect(row, index)` for either.
* Use `window:Notify({ Title = "Saved", Snackbar = true, Duration = 3 })` for a timed message. Dialogs take `Buttons` with `Title` and `Callback`.

## Themes

```lua
UI:AddTheme({
    Name = "Forest",
    Surface = "#131917", Rail = "#18201D", Card = "#1E2924",
    High = "#293831", Primary = "#93DCCA", Tonal = "#245950",
    Radius = { Window = 24, Field = 14, Pill = 20 },
    Components = { Button = { PressScale = 0.97 } },
})
UI:SetTheme("Forest")
```

Additional tokens include Line, Ink, Text, Sub, Muted, Mint, Amber, Coral, Error, Font, Medium, TextScale and Icons. Per-control `Style` overrides component defaults. Use Color3 for theme values or six-digit hex with a leading #. Icon substitutions apply when a control mounts.

The window API also accepts `CreateTab`, `CreateToggle`, `CreateSlider`, `name`, `callback`, `CurrentValue`, `Range` and `Increment`. Compatibility covers these common constructors and options. Imported files use Polymorph's own schema.
