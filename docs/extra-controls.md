# Tools and additional controls

**Design tools**, **UI event log**, **Measurements**, **Time and date**, **Editing**, **Media** and **Quick actions** cover ten interactive tools and fifteen additional controls identified while comparing [lazy-sunset](https://github.com/JustASocial/lazy-sunset/blob/main/main.lua). Use the same constructors on tabs, columns and sections or mount one directly with `UI:Create("Stat", parent, options)`.

## Ten tools

| Constructor | Value and behavior |
| --- | --- |
| `XYPad` | `{x, y}` from zero to one. Drag the point or use the arrow keys while the pad is selected. |
| `ImageCompare` | Set `Before` and `After` to image sources. Drag the divider to set a fraction from zero to one. |
| `GradientEditor` | `{"#CEC0ED", "#80CBC4", 24}`. Edit either hex field, swap the colors, or drag across the preview to set the angle. |
| `ContrastMeter` | Two hex colors for the background and text. Shows the contrast ratio of the two opaque colors. |
| `Stopwatch` | Start, pause and reset elapsed time in seconds. |
| `Countdown` | Set `Seconds` and provide an `OnComplete` callback. Reset to run it again. |
| `Calendar` | A month grid with Monday as the first day. Its value is a Unix timestamp at midnight UTC. `Locale` sets month and weekday names. |
| `History` | Edit a line, then press Enter or Save. Undo and redo through up to `Limit` local revisions. |
| `TagEditor` | An array of unique strings. Enter adds a label and clicking a label removes it. `Max` limits the count. |
| `SortableList` | An ordered array of labels. The arrows move items up and down. Its callback receives the updated order. |

```lua
local tab = window:Tab({ Title = "Design", Columns = 2 })
tab:Left():GradientEditor({
    Title = "Drag to rotate",
    Value = { "#CEC0ED", "#80CBC4", 24 },
    Callback = function(v)
        print(v[1], v[2], v[3])
    end,
})
tab:Right():ContrastMeter({
    Title = "Text on background",
    Value = { "#191919", "#CEC0ED" },
})
```

## Activity and data

`Console` displays events your application supplies. Each source consists of a signal, a formatting function and an optional level. The console keeps the most recent `Limit` entries. It never observes game network traffic.

```lua
local controls = window:Tab({ Title = "Activity" })
local choice = controls:Toggle({ Title = "Show tips" })
controls:Console({
    Title = "Settings history",
    Limit = 80,
    Sources = {{
        Signal = choice.Changed,
        Level = "Info",
        Format = function(on)
            return on and "Tips enabled" or "Tips disabled"
        end,
    }},
})
controls:LiveGraph({
    Title = "Frame rate",
    Suffix = " FPS",
    Interval = 0.25,
    Sample = function(seconds, frames)
        return frames / seconds
    end,
})
```

* `Stat` displays a value with optional `Precision`, `Suffix` and `Delta`. Use `Set` to refresh it.
* `KeyValueTable` accepts `Rows = {{"Label", "Value"}}` or a dictionary.
* `Spreadsheet` accepts `Columns` and `Rows`. Select a cell to edit its value. `OnEdit(row, column, value)` receives committed edits. Use `ReadOnly = true` to disable edits.
* `PlayerPicker` updates when players join or leave. It returns user IDs and supports `Multi` and `IncludeLocal`.

## Actions and media

* `CommandPalette` accepts `Items` or `GetItems()`. Each action has a `Title`, optional `Keywords` and a `Callback`. Enter runs the first result.
* `RadialWheel` takes `Slots` in the same format as actions. Additional pages appear above eight slots.
* `FloatingHUD` displays a draggable panel with a `Caption` and a dictionary of `Tags`.
* `ImageCard` uses `Image` and an optional `OnClick`. `ImageCarousel` accepts `Items` containing an `Image` and `Title` per entry.
* `VideoPlayer` accepts a Roblox video asset ID in `VideoId` or the input field. The experience must have access to the asset. Playback pauses when the player is hidden. See [Roblox VideoFrame](https://create.roblox.com/docs/reference/engine/classes/VideoFrame).
* `Link` takes a `Url` with an optional `Open` or `CopyText` handler. It uses the library clipboard provider when available.
* `Quote` shows `Text` with an optional `Author`. `Space` reserves the specified `Height` in a column.

The builder delays creating inactive tabs and collapsed sections. To use a component-specific method such as `Push`, `SetTag`, `SetCell` or `Log`, call it on the mounted control returned by `handle:Mount()` after the section opens. A standalone `UI:Create` returns the control directly.
