# Motion

**Animations** opens on Texts. The category bar stays in view while scrolling. Interact with a tile directly or select its caption to open a larger version. A background caption applies the effect to the window. Choose **Appearance → Window background → None** to clear it.

![Three columns of live text effects in Roblox](motion.png)

## Primitive index

The six groups follow [Animate UI Primitives](https://animate-ui.com/docs/primitives). The seventh contains the requested [backgrounds](https://animate-ui.com/docs/backgrounds), excluding Fireworks. The port uses native Roblox controls and the shared motion scheduler.

| Group | Items | Names |
| --- | ---: | --- |
| Texts | 10 | Gradient Text, Highlight Text, Morphing Text, Rolling Text, Rotating Text, Shimmering Text, Sliding Text, Splitting Text, Swapping Text, Typing Text |
| Numbers | 3 | Counting Number, Scrolling Number, Sliding Number |
| Buttons | 8 | Button, Copy Button, Flip Button, GitHub Stars Button, Icon Button, Liquid Button, Ripple Button, Theme Toggler Button |
| Effects | 15 | Auto Height, Blur, Click, Effect, Fade, Highlight, Image Zoom, Magnetic, Particles, Scroll Fade, Shine, Slide, Theme Toggler, Tilt, Zoom |
| Animate UI | 9 | Avatar Group, Bottom Navigation, Cursor, GitHub Stars, Motion Grid, Page Transition, Pinned List, Scroll Progress, Spring |
| Components | 31 | Accordion, Alert Dialog, Carousel, Checkbox, Code Block, Collapsible, Combobox, Context Menu, Dialog, Drawer, Dropdown Menu, Hover Card, Input OTP, Menubar, Navigation Menu, Pagination, Popover, Preview Link Card, Progress, Questionnaire, Radio Group, Select, Sheet, Sidebar, Slider, Switch, Tabs, Toast, Toggle, Toggle Group, Tooltip |
| Backgrounds | 8 | Bubble, Glyph, Gradient, Gravity Stars, Hexagon, Hole, Stars, Topography |

Choose **Animations → Effects** to test pointer interactions and entrances. The draggable spring is under **Animate UI**. **Transitions** sets speed and reduced motion. **Tools** contains the gradient editor, contrast meter and other [interactive tools](extra-controls.md).

![Button previews in the Roblox client](buttons.png)

Flip swaps the two faces on hover. Liquid fills the button from below. Ripple follows the point of contact. The copy action only shows success when the clipboard provider succeeds. GitHub Stars reads the public repository count on request and never stars a repository. The example uses its own repository. The two theme togglers apply seasonal themes. The questionnaire applies layout and pointer preferences.

For scripts, `UI.Primitives` contains the list grouped by category. Use `tab:Primitive` with the exact `Primitive` label for an interactive scene. Named methods such as `tab:FlipButton`, `tab:LiquidButton`, `tab:GradientText` and `tab:CountingNumber` mount individual controls. An ordinary Button accepts Ripple, Liquid, Flip, Click, Particles, Shine, Magnetic or Tilt in `Effect`, and `false` to disable its extra effect.

## Text and numbers

Use `AnimatedText` for short labels and counters. Use `Background` for a panel or a separate layer behind your own content. Both share the window scheduler. Hidden tabs and clipped rows stop updating until visible. `UI:SetMotion(true)` shows a resting frame and disables movement.

```lua
local tab = window:Tab({ Title = "Motion", Columns = 2 })

local heading = tab:Left():AnimatedText({
    Effect = "Morphing",
    Value = { "Library", "Playlists", "Favorites" },
    TextSize = 23,
    Interval = 2,
    ReplayOnClick = true,
})

local field = tab:Right():Background({
    Value = "Topography",
    Title = "Move or tap here",
    Height = 146,
    Colors = { "Primary", "#80CBC4" },
    Density = 30,
})

tab:Right():Button({
    Title = "Change background",
    Callback = function()
        field:Set(if field:Get() == "Topography" then "GravityStars" else "Topography")
    end,
})
```

Controls accept `:Pause()`, `:Play()` and `:Replay()`. Set `Playing = false` to start at rest. `Speed` scales local playback, and `FPS` caps redraws. A visible background defaults to 36 FPS, or 24 for Topography. Text defaults to 60 FPS.

## Text

Pass a string, a list of strings, or a numeric target in `Value`. Use `Loop = false` to stop on the last item in a list. A single gradient or shimmer repeats by default. Change the current label with `heading:Set("Recently added")`.

| Effect | Behavior |
| --- | --- |
| Gradient | Rotates a color ramp over 50 seconds. |
| Highlight | Grows a colored swatch from the left over two seconds. |
| Morphing | Moves shared letters to the closest matching position. New letters enter after 80 ms. |
| Rolling | Sends each letter upward. Its replacement arrives 300 ms later. |
| Rotating | Cycles whole lines with a 300 ms vertical crossfade. |
| Shimmering | Sweeps a bright band across the text. |
| Sliding | Exchanges two lines with a 250 ms slide. |
| Splitting | Brings letters in from the right. Set `Distance` in pixels. |
| Swapping | Trades letter positions with a 40 ms stagger. |
| Typing | Reveals one grapheme every 100 ms. |
| Counting | Follows the latest number with a damped spring. Supports `Decimals`, `Prefix` and `Suffix`. |
| ScrollingNumber | Shows the previous and next digits on a vertical wheel. |
| SlidingNumber | Slides digits within a single clipped row. |

`Delay`, `Duration`, `Stagger` and `Interval` use seconds. Duration controls the transition per letter for staggered effects and the delay per grapheme for Typing. For counters, Duration scales spring settling time. Set `From` to choose the starting value.

```lua
local count = tab:Left():AnimatedText({
    Effect = "SlidingNumber",
    Value = 12,
    From = 0,
    TextSize = 26,
})
count:Set(18)
```

Digit wheels handle nonnegative integers. Signed, fractional or decorated numbers use the counting label. To preserve shaping, letter effects move Arabic, Hebrew, several Indic scripts and strings over 64 graphemes as one unit. Prefer a whole-line effect for long or mixed-direction text. `Font` accepts an `Enum.Font` value. `Colors` accepts theme tokens, hex values and Color3 values.

## Backgrounds

| Value | Interaction and options |
| --- | --- |
| Bubble | Six layered circles, one following the pointer. |
| Glyph | Moving light and tap waves across a grid. Set `Characters` and `FontSize`. |
| Gradient | A 15-second color sweep. |
| GravityStars | Particles accelerate toward the pointer. Set `RadiusOfInfluence` and `StarSize`. |
| Hexagon | Hover a cell or tap to send a wave through the grid. |
| Hole | Expanding rings and particles create depth. |
| Stars | Three layers drift at different speeds and respond to pointer position. |
| Topography | Moving contours rise near the pointer. Taps send a wave from the contact point. |

`Seed` fixes the starting arrangement. `Density` controls the particle, cell or contour budget where applicable. `Opacity` ranges from 0 to 1. Set `Interactive = false` to disable pointer input. For a full-size layer, use a parent without a list layout.

```lua
local backdrop = UI:Create("Background", container, {
    Value = "Stars",
    Size = UDim2.fromScale(1, 1),
    ZIndex = 0,
    Transparent = true,
    Density = 36,
    Opacity = 0.45,
    Interactive = false,
})
```

![Live background previews](backgrounds.png)

## Animation references

The timings, spring settings and transitions follow the [Animate UI primitives](https://animate-ui.com/docs/primitives) and [backgrounds](https://animate-ui.com/docs/backgrounds). See the [text sources](https://github.com/imskyleen/animate-ui/tree/43ac1f4d356eb0c2fd162a45d0b4e735a948a5fb/packages/react/src/primitives/texts) and [background registry](https://github.com/imskyleen/animate-ui/tree/43ac1f4d356eb0c2fd162a45d0b4e735a948a5fb/apps/v2/registry/backgrounds) for the reference revision.

Roblox renders the effects with TextLabel, UIGradient, Frame and Path2D. Vertical travel and opacity approximate browser 3D flips and blur. Bubble uses translucent circles for soft edges. Hole and Topography use native paths. The library loads no browser runtime or remote animation scripts.
