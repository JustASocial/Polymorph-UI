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
| `Cursor = "Arrow"`, `"Ring"` or `"Crosshair"` | Draw the pointer across the game viewport. `"System"` restores the native pointer. |
| `UnlockCursorWhenOpen = false` | Opt out of the default mouse unlock while the window is open. The example saves this setting with the profile. |
| `Font` | A name from `UI.Fonts`, or the corresponding Enum.Font item. The list comes from the current client and excludes Unknown. |
| `Background` | A named effect from [Backgrounds](effects.md). Use `window:SetBackground("None")` to remove it. |

Use `window:SetNavigationVisible(false)` to hide the rail or tab strip. Pass true to restore it. The header menu stays available in all three layouts.

Change the running window with `SetLayout`, `SetCursor`, `SetBackground` and `SetFont`. Hold and drag the title to move the window. After minimizing, drag the compact button. A movement of more than five pixels counts as a drag.

### First-person games

**Appearance → Text and pointer → Unlock cursor while open** is on by default. While the game holds the mouse, the custom cursor and trail are hidden. Holding the right mouse button lets the game handle camera movement. Releasing it frees the pointer again. Minimizing or unloading the last open window releases the override. The setting pauses on focus loss, in the Roblox menu and when switching to touch or a gamepad.

Call `window:SetUnlockCursorWhenOpen(false)` to disable the override at runtime. It changes Roblox mouse behavior and visibility only. Games with independent camera controls can still process mouse movement.

The filled Arrow pointer and other custom styles react to hover, left hold, right click and scrolling. Pass `States = false` to disable these reactions.

For a custom pointer, pass a table to `SetCursor`. Use `Style`, `Size` (12 to 128), `Color`, `Outline`, `OutlineWidth`, `Thickness`, `Dot`, `Gap` and `PressScale`. A `Hotspot` is a normalized Vector2 anchor and `Offset` is a Vector2 pixel offset. With `Style = "Image"`, supply `Image` as an asset ID or content URL, and optionally `ImageRectSize`, `ImageRectOffset` and `Transparency`. The system pointer stays enabled while the image loads. `Everywhere = false` limits the pointer to the panel and its minimized button.

![New Year theme with top navigation and the cursor unlock setting in Roblox](top.png)

## Holidays

With `Theme = "Default"`, the local calendar selects an effect on these dates. `AutoHolidays = false` disables the calendar. The **Holiday particles** switch controls the artwork independently of the colors. The scene uses the free space in the title bar and hides when less than 120 logical pixels remain. When Roblox cannot allocate an editable image, the scene uses icons from the bundled catalog. Manual themes remain selected across date changes. Use `window:SetAutoHolidays(false)` or `window:SetTheme("Halloween")` to change the current window.

| Theme | Date | Decoration |
| --- | --- | --- |
| NewYear | Dec 31 and Jan 1 | Snow over a moonlit ridge |
| Valentine | Feb 14 | Floating hearts with a pulsing center |
| StPatrick | Mar 17 | Clovers beneath a rainbow |
| Easter | Gregorian Easter | Bouncing striped eggs and a pastel rainbow |
| EarthDay | Apr 22 | Leaves orbiting a globe |
| SummerSolstice | Jun 21 | Sunrise over waves |
| Halloween | Oct 31 | Bats crossing a crescent moon |
| Christmas | Dec 24 and 25 | Swinging ornaments on a garland |

Use `HolidayDates` to change the schedule. Keys use month and day, such as `"12-30"`. Values are theme names or `false` to skip a date. `HolidayDecorations = false` hides the header, sidebar ornament, edge particles and click bursts. Reduce motion keeps them still. Theme tokens are shared by all windows created from one library instance.

## Pointers and trails

**Appearance** offers Arrow, Crosshair, Ring, Diamond, Orbit, Compass, Chevron, Spark, Pulse, Focus, Feather and Prism. The selected style follows the mouse across the viewport even when the window is minimized. Roblox menus, camera capture, touch and gamepad input pause it.

Choose Ribbon, Dots, Fireflies or Off under **Cursor trail**. Trails also work with the system cursor. Use `SetCursorTrail` for a live change or pass `CursorTrail` when creating a window. Pointer options include `TrailColor`, `TrailLength` (4–36 samples) and `TrailDuration` (0.06–1.2 seconds). Reduced motion disables trails and holiday click particles.

## Window size and tracks

Drag any corner to resize the window. The example starts at 956 × 584. **Scroll & layout** has Reset window size and Panel dividers. Window options include `Resizable`, `MinSize`, `MaxSize` and `Dividers`. Use `Resize(width, height)` or `SetDividers(true)` at runtime.

Select Wave in **Interaction** or **Sliders** to use an animated filled track. The empty section remains straight. Reduced motion freezes the wave.

## Header and sidebar

Use `HeaderActions` to place controls before the shortcut key. Each item takes a `Title`, `Icon`, `Color`, `Width` and `Callback(window)`. Add `Items` for a split menu, or supply `Build(host, window, scope)` to mount any control. Return a cleanup function or a control with a Destroy method. Overflow scrolls horizontally. `ShowShortcut = false` hides the shortcut button. The example uses `QuickSave` to append Save. Omit that option to leave it out. `SetHeaderActions` replaces the entire action list.

Choose **Interface → Sidebar widget** or use `SidebarWidget` and `SetWidget`. Server shows the game thumbnail, player count, capacity and latency. Profile shows the local avatar and names. Health follows the current character. Clock uses local time. Session measures time since the window opened. Performance shows frame timing. `SetTelemetry(false)` hides the widget.

## Shaders

![Lighting presets and the server widget in Roblox](shaders.png)

Choose one of 16 presets at a time. Light Snow, Winter and Blizzard increase snowfall and wind. Outdoor snow leaves temporary patches and footprints. Rain adds splashes. Embers adds rising sparks. These effects use a bounded pool and clear when switched off. **Restore game lighting** clears it. These are local Roblox lighting, atmosphere, cloud, particle and post-processing effects. The example starts with game lighting on every launch. The grading slider adjusts color correction, bloom, sun rays and weather strength. It leaves the time of day unchanged.

Use `SetShader(name, intensity)` with a name from `Polymorph.Shaders` and a strength from 0 to 1. `SetShader("Off")` and unloading the window release the effects. Restoration preserves properties changed by the game during the preview. Dynamic day cycles can override a preset. Graphics quality and the existing sky affect the result. Look north (negative Z) for Aurora and up for Meteor Shower. Reduced motion pauses the storm, fireflies and meteors.

## Language

![The Interface page with the local Russian dictionary](localized.png)

English is the default. In the example, enter `ru` in **Appearance → Language** and choose **Apply language** for the bundled Russian captions. Enter `en` to return to English. Some animated samples and dynamic messages retain their source text.

For other language tags, Apply language requests translations of predefined English labels from the unofficial Google Translate endpoint. It can return rate limits or unavailable languages. Missing translations keep the original label. Language codes are never loaded from untrusted profiles. Profile data, keys, typed text and player lists are excluded from the request batch.

For a local translation, set `Translations` to a table indexed by language tag. Each entry maps an original English label to its localized text. `window:SetLanguage(code)` uses those dictionaries. Passing a second argument of `true` enables online translation for the labels in `TranslationKeys`. A custom `TranslationGet(url)` may return the JSON response body. Font coverage and right-to-left shaping depend on the Roblox client.
