--!optimize 2
local Polymorph = assert(
    loadstring(game:HttpGet("https://raw.githubusercontent.com/JustASocial/Polymorph-UI/main/Polymorph.luau"))
)()
local window
local function fastSave()
    local ok, err = window:Save()
    window:Notify({ Title = if ok then "Profile saved" else tostring(err), Snackbar = true })
end
window = Polymorph:CreateWindow({
    configuration = {
        fileName = "Workspace",
        customFolder = "Showcase",
        autoLoad = true,
        autoSave = true,
        autoFlags = false,
        FireCallbacks = false,
    },
    Title = "Polymorph UI",
    Size = UDim2.fromOffset(894, 536),
    SidebarWidth = 182,
    ToggleKey = "RightShift",
    Telemetry = true,
    MeterLabel = "144 FPS target",
    SearchPlaceholder = "Search...",
    QuickSave = fastSave,
    QuickActions = {
        {
            Title = "Open profiles",
            Callback = function()
                window:SelectTab(4)
            end,
        },
        {
            Title = "Restore saved",
            Callback = function()
                local ok, err = window:Load()
                if not ok then window:Notify({ Title = tostring(err) }) end
            end,
        },
    },
})
local profiles = window.ConfigManager
local function toast(title, action)
    window:Notify({ Title = title, Snackbar = true, Action = action, Duration = 4 })
end
local function hint(title, text)
    window:Dialog({ Title = title, Desc = text, Buttons = { { Title = "Got it" } } })
end
local home =
    window:Tab({ Title = "Interface", Path = "Settings   /   Workspace", Icon = "gravity:layout-cells", Columns = 2 })
local motion =
    window:Tab({ Title = "Motion", Path = "Settings   /   Motion", Icon = "geist:sparkles", Columns = 2 })
local colors =
    window:Tab({ Title = "Colors", Path = "Settings   /   Colors", Icon = "gravity:brush", Columns = 2 })
local configs = window:Tab({
    Title = "Profiles",
    Path = "Settings   /   Profiles",
    Icon = "gravity:folder-open",
    Columns = 2,
    Save = false,
})
local help = window:Tab({ Title = "Shortcuts", Path = "Help", Icon = "gravity:keyboard" })

local layout = home:Card({ Title = "Window", Icon = "gravity:display", Height = 226, Gap = 7 })
local fps = layout:Toggle({
    Title = "Frame counter",
    Desc = "Show performance in the sidebar",
    Value = true,
    Compact = true,
    Height = 54,
    Flag = "fps",
    Callback = function(on)
        window:SetTelemetry(on)
    end,
})
local tips = layout:Toggle({
    Title = "Tooltips",
    Desc = "Show hints on hover",
    Value = true,
    Compact = true,
    Height = 52,
    Flag = "tips",
    Callback = function(on)
        window:SetTooltips(on)
    end,
})
local scale = layout:Slider({
    Title = "Window scale",
    Min = 75,
    Max = 125,
    Step = 5,
    Value = 100,
    Suffix = "%",
    Variant = "Wavy",
    Flag = "scale",
    Tooltip = "Scale all controls and text",
    Callback = function(v)
        window:SetScale(v / 100)
    end,
})
local location = home:Card({ Title = "Window position", Icon = "gravity:layout-columns", Height = 101, Gap = 6 })
local dock = location:SegmentedControl({
    Items = { "Left", "Center", "Right" },
    Value = "Center",
    Flag = "dock",
    Height = 46,
    Callback = function(v)
        window:Dock(({ ["Left"] = "Left", ["Right"] = "Right" })[v] or "Center")
    end,
})
local function restore()
    local before = profiles:Export()
    profiles:Reset()
    toast("Defaults restored", {
        Title = "Undo",
        Callback = function()
            profiles:Import(before)
        end,
    })
end
home:Button({
    Title = "Reset preferences",
    Icon = "gravity:arrow-rotate-left",
    Variant = "Elevated",
    Callback = restore,
    Height = 44,
    Radius = 14,
})
local function paintKey(key, value)
    local theme = table.clone(Polymorph.Themes.current)
    theme.Name = "Workspace"
    theme[key] = value
    Polymorph:AddTheme(theme)
    Polymorph:SetTheme(theme.Name)
end
local accent = home:Card({ Column = 2, Title = "Accent color", Icon = "gravity:bucket-paint", Height = 233 })
local pick = accent:Colorpicker({
    Title = "Buttons and switches",
    Flag = "primary",
    Value = Color3.fromHex("CEC0ED"),
    Callback = function(v)
        paintKey("Primary", v)
    end,
})
local presets = home:Card({ Column = 2, Title = "Color presets", Icon = "gravity:layers", Height = 166, Gap = 9 })
local schemes = {
    ["Lavender"] = { "CEC0ED", "534379", "80CBC4" },
    ["Mint"] = { "93DCCA", "245950", "91DBBE" },
    ["Peach"] = { "FFBF9E", "784534", "EFC598" },
    ["Sky"] = { "AFCFFA", "375176", "85C5E7" },
}
local scheme = presets:Dropdown({
    Values = { "Lavender", "Mint", "Peach", "Sky" },
    Value = "Lavender",
    Flag = "scheme",
    Icon = "drop",
    Searchable = false,
})
local accentPanel = colors:Card({ Title = "Selection", Height = 260 })
local tone = accentPanel:Colorpicker({
    Title = "Active navigation item",
    Flag = "tone",
    Value = Color3.fromHex("534379"),
    Callback = function(v)
        paintKey("Tonal", v)
    end,
})
local surfacePanel = colors:Card({ Column = 2, Title = "Surfaces", Height = 158, Icon = "gravity:layers" })
local surfaces = surfacePanel:Colorpicker({
    Title = "Card background",
    Inline = false,
    Flag = "surface",
    Value = Color3.fromHex("1E1D23"),
    Callback = function(v)
        paintKey("Card", v)
    end,
})
surfacePanel:Button({
    Title = "Reset background",
    Variant = "Elevated",
    Callback = function()
        surfaces:Set(Color3.fromHex("1E1D23"))
    end,
})
local function applyScheme(title)
    local values = schemes[title]
    if not values then return end
    pick:Set(Color3.fromHex(values[1]))
    tone:Set(Color3.fromHex(values[2]))
    paintKey("Mint", Color3.fromHex(values[3]))
end
scheme.Changed:Connect(applyScheme)
presets:Button({
    Title = "Edit colors",
    Icon = "controls",
    Variant = "Filled",
    Radius = 14,
    Height = 46,
    Callback = function()
        window:SelectTab(colors)
    end,
})

local transitions = motion:Card({ Title = "Transitions", Height = 246, Gap = 11 })
local reduced = transitions:Toggle({
    Title = "Reduce motion",
    Desc = "Keep fades and disable movement",
    Compact = true,
    Height = 55,
    Flag = "reduce",
    Value = Polymorph.Motion.reduced,
    Callback = function(on)
        Polymorph:SetMotion(on)
    end,
})
local speed = transitions:Slider({
    Title = "Animation speed",
    Suffix = "%",
    Value = 100,
    Min = 50,
    Max = 175,
    Step = 5,
    Variant = "Stepped",
    Flag = "speed",
    Callback = function(v)
        Polymorph:SetMotion(Polymorph.Motion.reduced, 100 / v)
    end,
})
transitions:Button({
    Title = "Preview transition",
    Variant = "Tonal",
    Height = 42,
    Callback = function()
        hint("Animation preview", "Adjust the speed or enable reduced motion, then open this dialog again.")
    end,
})
local wave = motion:Card({ Column = 2, Title = "Slider track", Height = 163, Icon = "gravity:display-pulse" })
local ribbon = wave:Toggle({
    Title = "Wavy slider",
    Desc = "Animate the scale control",
    Compact = true,
    Value = true,
    Flag = "wave",
})
local sample = wave:Progress({ Value = 65, Max = 100, Variant = "Wavy", Thickness = 7 })
local function setWave(on)
    if scale.control then scale.control:SetWaveEnabled(on) end
    if sample.control then sample.control:SetWaveEnabled(on) end
end
ribbon.Changed:Connect(setWave)
local function sync()
    window:SetScale(scale:Get() / 100)
    window:SetTelemetry(fps:Get())
    window:SetTooltips(tips:Get())
    dock.Options.Callback(dock:Get())
    Polymorph:SetMotion(reduced:Get(), 100 / speed:Get())
    setWave(ribbon:Get())
    paintKey("Primary", pick:Get())
    paintKey("Tonal", tone:Get())
    paintKey("Card", surfaces:Get())
    if schemes[scheme:Get()] then paintKey("Mint", Color3.fromHex(schemes[scheme:Get()][3])) end
end
profiles.Changed:Connect(function(action)
    if action == "import" or action == "reset" then sync() end
end)

local exchange = configs:Card({ Title = "Transfer settings", Icon = "gravity:copy", Height = 196, Gap = 12 })
exchange:Button({
    Title = "Export JSON",
    Icon = "copy",
    Radius = 14,
    Callback = function()
        window:Dialog({
            Title = "Press Ctrl + C to copy",
            Width = 470,
            PanelHeight = 269,
            Buttons = { { Title = "Close" } },
            Build = function(body, t)
                local field =
                    t.box(body, "Card", 14, UDim2.new(1, -32, 0, 146), UDim2.fromOffset(16, 54), "TextBox")
                field.MultiLine = true
                field.TextWrapped = true
                field.Text = profiles:Export()
                field:CaptureFocus()
                field.CursorPosition = #field.Text + 1
                field.SelectionStart = 1
            end,
        })
    end,
})
exchange:FileDropzone({
    Title = "Import JSON",
    Hint = "Paste a profile from the clipboard",
    Import = function(_, text)
        local ok, err = profiles:Import(text)
        assert(ok, err)
        toast("Profile applied")
    end,
})
if profiles.options.Provider or game:GetService("ReplicatedStorage"):FindFirstChild("PolymorphProfiles") then
    local saved =
        configs:Card({ Column = 2, Title = "Saved profiles", Height = 286, Icon = "gravity:folder-open" })
    local name = saved:Input({ Title = "Name", Value = "Workspace", MaxLength = 32, Copy = false })
    local target = saved:Input({ Placeholder = "New name", MaxLength = 32, Copy = false })
    local function report(ok, result)
        toast(if ok then "Done" else tostring(result))
    end
    saved:ConnectedButtonGroup({
        Items = {
            {
                Title = "Save",
                Callback = function()
                    report(profiles:Save(name:Get()))
                end,
            },
            {
                Title = "Load",
                Callback = function()
                    report(profiles:Load(name:Get()))
                end,
            },
        },
    })
    saved:ConnectedButtonGroup({
        Items = {
            {
                Title = "Rename",
                Callback = function()
                    report(profiles:Rename(name:Get(), target:Get()))
                end,
            },
            {
                Title = "Delete",
                Callback = function()
                    window:Dialog({
                        Title = "Delete profile?",
                        Desc = name:Get(),
                        Buttons = {
                            { Title = "Cancel" },
                            {
                                Title = "Delete",
                                Variant = "Destructive",
                                Callback = function()
                                    report(profiles:Delete(name:Get()))
                                end,
                            },
                        },
                    })
                end,
            },
        },
    })
else
    configs:Paragraph({
        Column = 2,
        Title = "Saving preferences",
        Content = "Export your settings to JSON and keep a copy. Use Import JSON to restore them on another device.",
    })
end
help:Paragraph({
    Title = "Two-column layouts",
    Content = "Interface shows controls in two columns. Both columns stack in narrow windows.",
})
help:Paragraph({
    Title = "Moving and searching",
    Content = "RightShift toggles the window. Ctrl + K opens search. Drag the title to move the window.",
})
help:Button({
    Title = "Open colors",
    Icon = "split",
    Callback = function()
        window:SelectTab(colors)
    end,
})
local gallery = (function()
    --!optimize 2
    return function(window, Polymorph)
        local players = game:GetService("Players")
        local catalog = window:Tab({
            Title = "Components",
            Save = false,
            Path = "Library   /   All controls",
            Icon = "gravity:boxes-3",
            Columns = 2,
        })
        local function notice(title, body)
            window:Notify({ Title = title, Content = body or "", Duration = 3 })
        end
        local function report(value)
            if type(value) == "table" then value = table.concat(value, ", ") end
            window:Notify({ Title = tostring(value), Snackbar = true, Duration = 2 })
        end
        local groups = 0
        local function category(title)
            groups += 1
            return catalog:Accordion({ Title = title, Gap = 10, Column = if groups % 2 == 1 then 1 else 2 })
        end
        local inputs = category("Inputs and selection")
        inputs:Input({ Title = "Profile name", Placeholder = "Name", MaxLength = 32, Prefix = "UI" })
        inputs:PasswordInput({ Title = "Masked field", Placeholder = "Type sample text", Copy = false })
        inputs:Error({
            Title = "Numeric input",
            Value = "sample",
            Validate = function(v)
                if not v:match("^%d+$") then return "Digits" end
            end,
        })
        inputs:SegmentedKeyInput({ Groups = 4, Digits = 4 })
        inputs:LuaTextarea({ Title = "Notes", Value = "local speed = 120" })
        inputs:SearchInput({
            Placeholder = "Filter options below",
            Callback = function(q)
                if inputs.list then
                    local filtered = {}
                    for _, word in { "Lavender", "Peach", "Mint", "Sky" } do
                        if word:find(q, 1, true) then table.insert(filtered, word) end
                    end
                    inputs.list:Refresh(filtered)
                end
            end,
        })
        inputs.list = inputs:Combobox({
            Title = "Multiple choices",
            Values = { "Lavender", "Peach", "Mint", "Sky" },
            Value = { "Mint" },
        })
        inputs:Dropdown({
            Title = "Status",
            Values = { { Title = "Available", Badge = "1.0x" }, { Title = "Locked", Locked = true, Badge = "VIP" } },
        })
        inputs:NumberStepper({ Value = 10, Min = 1, Max = 100 })
        inputs:Keybind({
            Title = "Notification hotkey",
            Value = "G",
            OnPress = function(key)
                report(key.Name)
            end,
        })
        inputs:Rating({ Title = "Rating", Value = 4 })
        inputs:DateTimePicker({})
        inputs:FileDropzone({
            Title = "Read JSON",
            Hint = "Check structure",
            Import = function(data)
                local fields = 0
                for _ in data do
                    fields += 1
                end
                report("Fields found · " .. fields)
            end,
        })
        local sliders = category("Switches and sliders")
        sliders:Toggle({ Title = "Switch", Value = true })
        sliders:Toggle({ Title = "Read only", Locked = true })
        sliders:CardCheckbox({ Title = "Checkbox", Desc = "Independent selection" })
        local radio = {}
        for _, v in { "First choice", "Second choice" } do
            sliders:CardRadio({ Title = v, Group = radio, Value = #radio == 0 and v == "First choice" })
        end
        for _, s in
            {
                { "Wavy", "Wave", 65 },
                { "Stepped", "Steps", 40 },
                { "Range", "Range", { 20, 72 } },
                { "CapsuleInset", "Numeric input", 62 },
                { "Bipolar", "Center zero", -30 },
            }
        do
            sliders:Slider({ Variant = s[1], Title = s[2], Value = s[3] })
        end
        sliders:BezierCurve({ Title = "Drag to bend the curve" })
        local actions = category("Buttons and states")
        for _, variant in { "Filled", "Tonal", "Elevated", "Outlined", "Text", "Destructive" } do
            actions:Button({
                Title = variant,
                Variant = variant,
                Callback = function()
                    report(variant)
                end,
            })
        end
        actions:Button({
            Title = "Measure profile size",
            Async = function()
                local result = window.ConfigManager:Export()
                report(#result .. " bytes")
                return true
            end,
            LoadingTitle = "Exporting",
            SuccessTitle = "Done",
        })
        actions:Button({ Title = "Locked", Locked = true })
        local tasks = {
            {
                Title = "Colors",
                Icon = "drop",
                Callback = function()
                    window:SelectTab(3)
                end,
            },
            {
                Title = "Profiles",
                Icon = "file",
                Callback = function()
                    window:SelectTab(4)
                end,
            },
            {
                Title = "Help",
                Icon = "info",
                Callback = function()
                    window:SelectTab(5)
                end,
            },
        }
        actions:SplitButton({
            Title = "Open settings",
            Items = tasks,
            Callback = function()
                window:SelectTab(1)
            end,
        })
        actions:ConnectedButtonGroup({ Items = tasks })
        actions:FABDock({ Items = tasks })
        actions:OpenButton({
            Title = "Open window",
            Callback = function()
                window:Open()
            end,
        })
        actions:TopbarTags({ Items = {
            { Title = "Primary", Color = "Tonal" },
            { Title = "Mint", Color = "Mint", TextColor = "Ink" },
        } })
        local nav = category("Navigation and tags")
        nav:HorizontalTabs({ Items = { { Title = "Brushes", Count = 4 }, "Textures", "Fill" }, Callback = report })
        nav:VerticalTabSection({ Title = "Tab group", Items = { "Overview", "Details" }, OnSelect = report })
        nav:SegmentedControl({ Items = { "Small", "Medium", "Large" }, Value = "Medium" })
        nav:ModeSwitcher({ Items = { "Day", "Night" } })
        nav:FilterChips({ Items = { "Text", "Color", "Size" }, Value = { "Text" } })
        local tags = nav:DismissibleTags({ Tags = { "Lavender", "Mint", "Sky" } })
        nav:Button({
            Title = "Restore tags",
            Callback = function()
                tags:Set({ "Lavender", "Mint", "Sky" })
            end,
        })
        nav:Stepper({ Items = { "Choose", "Verify", "Done" }, Value = 2 })
        nav:Breadcrumbs({ Items = { "Home", "Group", "Page" }, Callback = report })
        nav:Pagination({ Pages = 12, Value = 2 })
        nav:Dividers({ Title = "Keyboard shortcuts" })
        nav:Keycaps({ Items = { "Ctrl", "+", "K", "RightShift" } })
        local overlays = category("Menus, dialogs and keys")
        overlays:Colorpicker({ Title = "Choose color", Inline = false })
        overlays:CodeBlock({
            Title = "Example.luau",
            Code = 'local tab = window:Tab("Main")\ntab:Toggle({Title = "FPS"})',
        })
        overlays:Dialog({
            Trigger = "Dialog",
            Title = "Confirm selection",
            Desc = "Show a notification after confirming.",
            Buttons = { { Title = "Cancel" }, {
                Title = "Confirm",
                Callback = function()
                    report("Done")
                end,
            } },
        })
        overlays:KeySystem({
            Trigger = "Key system",
            Title = "Enter POLY",
            Steps = { "Key", "Verify", "Done" },
            VerifyTitle = "Verify",
            Verify = function(value)
                return value == "POLY", if value == "POLY" then "Done" else "Incorrect code"
            end,
            Callback = function()
                report("Code accepted")
            end,
        })
        overlays:Popup({
            Trigger = "Quick settings",
            Title = "Window",
            Items = { { Title = "Frame counter", Value = true }, { Title = "Tooltips", Value = true } },
            Callback = function(v)
                window:SetTelemetry(v["Frame counter"])
                window:SetTooltips(v["Tooltips"])
            end,
        })
        overlays:ContextMenu({ Trigger = "Context menu", Items = tasks })
        overlays:SlideOverDrawer({ Trigger = "Side sheet", Title = "Colors" })
        overlays:Tooltip({
            Trigger = "Rich tooltip",
            Title = "Switching tabs",
            Desc = "Pick a page from the sidebar.",
            Action = {
                Title = "Help",
                Callback = function()
                    window:SelectTab(5)
                end,
            },
        })
        overlays:Button({
            Title = "Hover for a hint",
            Tooltip = "Click to open help",
            Callback = function()
                window:SelectTab(5)
            end,
        })
        local alerts = category("Feedback and loading")
        alerts:Button({
            Title = "Show notification",
            Callback = function()
                notice("Notification", "Closes in three seconds")
            end,
        })
        alerts:Button({
            Title = "Show snackbar",
            Callback = function()
                report("Snackbar")
            end,
        })
        for _, variant in { "Info", "Success", "Warning", "Error" } do
            alerts:InlineAlert({ Title = variant, Variant = variant })
        end
        for _, variant in { "Wavy", "Linear", "Radial", "Arc", "Dots" } do
            alerts:Progress({ Variant = variant, Value = 72, Height = 78 })
        end
        local skeleton = alerts:Skeleton({})
        alerts:Toggle({
            Title = "Show loading skeleton",
            Value = true,
            Callback = function(v)
                skeleton:Set(v)
            end,
        })
        local content = category("Cards, avatars and data")
        content:Paragraph({ Title = "Using the library", Content = "Select a section title to collapse its contents." })
        content:Carousel({
            Items = {
                { Title = "Search", Desc = "Ctrl + K" },
                { Title = "Hide window", Desc = "RightShift" },
                { Title = "Open search", Desc = "Ctrl + K" },
            },
        })
        content:EmptyState({
            Title = "No profiles",
            Desc = "Go to Profiles to create one.",
            Action = {
                Title = "Open",
                Callback = function()
                    window:SelectTab(4)
                end,
            },
        })
        content:Avatar({ UserId = players.LocalPlayer.UserId, Title = players.LocalPlayer.DisplayName })
        local users = {}
        for _, p in players:GetPlayers() do
            table.insert(users, p.UserId)
        end
        content:AvatarGroup({ Users = users, Title = "In game" })
        content:Badges({ Items = { "Profile", "Theme", "Settings" } })
        local function buildCatalog()
            local rows, nodes = {}, {}
            for _, pack in { "geist", "gravity", "craft", "solar", "sfsymbols" } do
                local icons = Polymorph.Icons.List(pack)
                local children = {}
                for i, key in icons do
                    table.insert(rows, { pack, key, i })
                    table.insert(children, { Name = key })
                end
                table.insert(nodes, { Name = pack, Children = children })
            end
            content:DataTable({
                Columns = { "Pack", "Icon", "Index" },
                Rows = rows,
                OnSelect = function(row)
                    report(row[1] .. ":" .. row[2])
                end,
            })
            content:TreeView({
                Nodes = nodes,
                OnSelect = function(row)
                    report(row.Name)
                end,
            })
        end
        local original = content.Handle.Options.Build
        content.Handle.Options.Build = function(body, c)
            original(body, c)
            buildCatalog()
        end
        local section = catalog:Section({ Column = 2, Title = "Add your own icons" })
        section:CodeBlock({
            Code = 'Polymorph.Icons.AddIcons("custom", { logo = imageId })\nlocal tab = window:Tab({Title="Main", Icon="custom:logo"})',
        })
        return catalog
    end
end)()(window, Polymorph)

return window
