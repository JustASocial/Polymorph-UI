# Appearance

Choose **Appearance** in the English showcase. Navigation, seasonal mode, automatic holiday selection, background, font and cursor are part of the active profile. The language switch lasts for the current session.

## Theme picker

Open **Appearance** and search the Theme list. Three color samples show the accent, active selection and secondary accent. The 30 standard themes are available by name through `UI.Themes.Presets`. Choosing a preset leaves your Custom palette intact.

- Graphite, Silver, Linen, Sand, Honey, Amber
- Copper, Terracotta, Coral, Cherry, Rose, Blossom
- Orchid, Plum, Iris, Indigo, Cobalt, Denim
- Glacier, Lagoon, Ocean, Teal, Seafoam, Jade
- Pine, Sage, Olive, Lime, Mocha, Cocoa

## Colors

Pick a preset in **Interface** or edit a color in **Colors**. Both select the Custom palette. Switch to a holiday in **Appearance**, then choose Custom to return to your saved colors. **Restore default colors** resets only the palette. **Backgrounds** applies one moving layer behind the title bar, page and navigation.

## Window and pointer

| Option | Behavior |
| --- | --- |
| `Scale = 1.1` | Default window scale. A saved preference takes priority. |
| `MobileCoverage = 0.82` | At 110%, use up to 82% of the limiting screen dimension. The window stays horizontal and the sidebar opens over the page. |
| `Layout = "Side"` | Tabs in the left rail. This is the default. |
| `Layout = "Top"` | Scrollable horizontal tabs with previous and next arrows. The menu opens search. |
| `Columns = 2` on a tab | Two independent stacks. Phone scaling preserves both columns. A pane narrower than 625 logical pixels uses one stack. |
| `Cursor = "Arrow"`, `"Ring"` or `"Crosshair"` | Draw the pointer over the active window or the minimized button. `"System"` restores the native pointer. |
| `Font` | A name from `UI.Fonts`, or the corresponding Enum.Font item. The list comes from the current client and excludes Unknown. |
| `Background` | A named effect from [Backgrounds](effects.md). Use `window:SetBackground("None")` to remove it. |

Change the running window with `SetLayout`, `SetCursor`, `SetBackground` and `SetFont`. Hold and drag the title to move the window. After minimizing, drag the compact button. A movement of more than five pixels counts as a drag.

For a custom pointer, pass a table to `SetCursor`. Use `Style`, `Size` (12 to 128), `Color`, `Outline`, `OutlineWidth`, `Thickness`, `Dot`, `Gap` and `PressScale`. A `Hotspot` is a normalized Vector2 anchor and `Offset` is a Vector2 pixel offset. With `Style = "Image"`, supply `Image` as an asset ID or content URL, and optionally `ImageRectSize`, `ImageRectOffset` and `Transparency`. The system pointer stays enabled while the image loads. `Everywhere = true` extends the pointer outside the panel while it is visible.

![Top tabs during the New Year theme in Roblox](top.png)

## Holidays

With `Theme = "Default"`, the local calendar selects an effect on these dates. `AutoHolidays = false` disables the calendar. The Holiday particles switch controls the animated trim separately. If editable images are unavailable, the trim uses native frames. Manual themes remain selected across date changes. Use `window:SetAutoHolidays(false)` or `window:SetTheme("Halloween")` to change the current window.

| Theme | Date | Decoration |
| --- | --- | --- |
| NewYear | Dec 31 and Jan 1 | Falling snow and rotating flakes |
| Valentine | Feb 14 | Floating hearts |
| StPatrick | Mar 17 | Swaying clovers |
| Easter | Gregorian Easter | Bouncing striped eggs |
| EarthDay | Apr 22 | Falling leaves |
| SummerSolstice | Jun 21 | A drifting row of suns |
| Halloween | Oct 31 | Bats with flapping wings |
| Christmas | Dec 24 and 25 | Hanging lights |

Use `HolidayDates` to change the schedule. Keys use month and day, such as `"12-30"`. Values are theme names or `false` to skip a date. `HolidayDecorations = false` hides the ornaments. Reduce motion keeps them still. Theme tokens are shared by all windows created from one library instance.

## Language

![The Interface page with the local Russian dictionary](localized.png)

English is the default. In the example, enter `ru` in **Appearance → Language** and choose **Apply language** for the bundled Russian captions. Enter `en` to return to English. Some animated samples and dynamic messages retain their source text.

For other language tags, Apply language requests translations of predefined English labels from the unofficial Google Translate endpoint. It can return rate limits or unavailable languages. Missing translations keep the original label. Language codes are never loaded from untrusted profiles. Profile data, keys, typed text and player lists are excluded from the request batch.

For a local translation, set `Translations` to a table indexed by language tag. Each entry maps an original English label to its localized text. `window:SetLanguage(code)` uses those dictionaries. Passing a second argument of `true` enables online translation for the labels in `TranslationKeys`. A custom `TranslationGet(url)` may return the JSON response body. Font coverage and right-to-left shaping depend on the Roblox client.
