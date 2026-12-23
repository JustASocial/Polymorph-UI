local unlock = getModule("Core.MouseOverride")
local date = getModule("Core.HolidayDate")
local shape = getModule("Core.SeasonShape")
local presets = getModule("Themes.Palettes")
local seen = {}
for _, row in presets do
    assert(not seen[row[1]] and not seen[row[2]])
    for i = 2, 4 do
        assert(string.match(row[i], "^%x%x%x%x%x%x$"))
    end
    seen[row[1]] = true
    seen[row[2]] = true
end
assert(#presets == 30)
local days = 0
for year = 2000, 2399 do
    local events = {}
    for month = 1, 12 do
        local leap = year % 4 == 0 and (year % 100 ~= 0 or year % 400 == 0)
        local last = ({ 31, if leap then 29 else 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 })[month]
        for day = 1, last do
            local d = { year = year, month = month, day = day }
            local tag = date(d)
            if tag then
                events[tag] = (events[tag] or 0) + 1
                local key = string.format("%02d-%02d", month, day)
                assert(not date(d, { [key] = false }))
                assert(date(d, { [key] = "Test" }) == "Test")
            end
            days += 1
        end
    end
    assert(events.NewYear == 2 and events.Christmas == 2 and events.Halloween == 1 and events.Valentine == 1)
    assert(events.Easter == 1 and events.StPatrick == 1 and events.SummerSolstice == 1)
    assert(events.EarthDay == 1 or date({ year = year, month = 4, day = 22 }) == "Easter")
end
local keys =
    { "NewYear", "Valentine", "StPatrick", "Easter", "EarthDay", "SummerSolstice", "Halloween", "Christmas" }
for _, name in keys do
    local count = 0
    for y = 0, 55 do
        for x = 0, 55 do
            local a = shape(name, (x - 27.5) / 28, (y - 27.5) / 28)
            assert(a >= 0 and a <= 1)
            if a > 0 then
                count += 1
            end
        end
    end
    assert(count > 128 and count < 2500, name)
end
assert(days == 146097)
local fit = getModule("Core.SceneLayout")
local layouts = 0
for width = 240, 1400, 10 do
    for _, actions in { 456, 222, 302, 84, 172 } do
        for left = 48, 540, 12 do
            local visible, scale, center = fit(width, left, actions)
            if visible then
                assert(center - scale * 120 >= left and center + scale * 120 <= width - actions)
            else
                assert(width - actions - left < 120)
            end
            layouts += 1
        end
    end
end
local cases = 0
for _, mode in { "Default", "LockCenter", "LockCurrentPosition" } do
    for _, visible in { true, false } do
        for _, camera in { false, "LockCenter", "LockCurrentPosition" } do
            for _, custom in { true, false } do
                local input = { MouseBehavior = mode, MouseIconEnabled = visible }
                local signal = getModule("Core.Signal")
                input.InputEnded = signal.new()
                local changes = { MouseBehavior = signal.new(), MouseIconEnabled = signal.new() }
                function input:GetPropertyChangedSignal(k)
                    return changes[k]
                end
                function input:IsMouseButtonPressed(k)
                    assert(k == "RMB")
                    return self.dragging
                end
                local override
                local enable = unlock(input, "Default", "RMB", function()
                    return override
                end)
                local a, b = {}, {}
                for i = 1, 100 do
                    input.MouseBehavior = mode
                    input.MouseIconEnabled = visible
                    enable(a, true)
                    enable(a, true)
                    enable(b, true)
                    assert(input.MouseBehavior == "Default" and input.MouseIconEnabled)
                    if custom then
                        override = { visible = true }
                        function override:SetAttribute(_, v)
                            self.visible = v
                        end
                        function override:GetAttribute(_)
                            return self.visible
                        end
                        input.MouseIconEnabled = false
                    end
                    if camera then input.MouseBehavior = camera end
                    input.dragging = true
                    input.MouseBehavior = "LockCurrentPosition"
                    changes.MouseBehavior:Fire()
                    assert(input.MouseBehavior == "LockCurrentPosition")
                    input.MouseBehavior = camera or "Default"
                    input.dragging = false
                    input.InputEnded:Fire({ UserInputType = "RMB" })
                    changes.MouseBehavior:Fire()
                    if not visible and not custom then
                        input.MouseIconEnabled = false
                        changes.MouseIconEnabled:Fire()
                    end
                    assert(input.MouseBehavior == "Default" and input.MouseIconEnabled == not custom)
                    enable(a, false)
                    enable(a, false)
                    assert(changes.MouseBehavior.head)
                    enable(b, false)
                    assert(
                        not changes.MouseBehavior.head
                            and not changes.MouseIconEnabled.head
                            and not input.InputEnded.head
                            and input.MouseBehavior == (camera or mode)
                    )
                    if custom then
                        input.MouseIconEnabled = override.visible
                        override = nil
                    end
                    assert(input.MouseIconEnabled == visible)
                    cases += 1
                end
            end
        end
    end
end
print(
    "Passed",
    layouts,
    "header layouts",
    cases,
    "mouse cycles",
    days,
    "calendar checks",
    #keys * 56 * 56,
    "alpha samples",
    #presets,
    "presets"
)

local slider = getModule("Core.SliderMath")
local samples = 0
for _, bounds in { { -100, 100, 1 }, { 0, 1, 0.05 }, { 0, 10, 3 }, { 75, 125, 5 }, { -4.1, -0.2, 0.03 } } do
    local low, high, step = table.unpack(bounds)
    assert(slider.snap(low, low, high, step) == low)
    assert(slider.snap(high, low, high, step) == high)
    local previous = low
    for i = -100, 1100 do
        local v = slider.snap(low + (high - low) * i / 1000, low, high, step)
        assert(v >= previous and v <= high and slider.snap(v, low, high, step) == v)
        previous = v
        for _, raw in { v - step, v, v + step } do
            local snapped = slider.snap(raw, low, high, step)
            local picked, waiting = slider.separate(v, snapped, 1)
            assert(waiting == (snapped == v))
            assert(picked == (if snapped > v then 2 else 1))
            samples += 1
        end
    end
end
print("Slider checks passed", samples)
