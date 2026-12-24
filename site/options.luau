-- Normalize source options, including tables assembled at runtime.
local function __polyOptions(kind, source, method, raw, extra)
    if type(raw) ~= "table" then
        if method == "Label" or method == "Text" then
            return {Title = "", Content = tostring(raw), Compact = true, Height = 38, Icon = extra}
        end
        return {Title = tostring(raw), Icon = extra}
    end
    local o = table.clone(raw)
    local names = {
        name="Title", title="Title", icon="Icon", description="Desc", desc="Desc", content="Content",
        callback="Callback", currentvalue="Value", value="Value", default="Default", flag="Flag",
        options="Values", values="Values", multi="Multi", multipleoptions="Multi", multiselection="Multi", multiselect="Multi", maxlength="MaxLength",
        suffix="Suffix", min="Min", max="Max", range="Range", increment="Increment", step="Step",
        placeholdertext="Placeholder", placeholder="Placeholder", currentkeybind="Value",
        currentoption="Value", duration="Duration", image="Icon", expanded="Expanded",
        theme="Theme", toggleuikeybind="ToggleKey", togglekey="ToggleKey", keysystem="KeySystem",
        keysettings="KeySettings", subtitle="Tag", text="Content", keybind="Value", color="Color", searchable="Searchable", disabled="Locked",
    }
    for k,v in raw do
        local dest = type(k) == "string" and names[string.lower(k)]
        if dest and o[dest] == nil then o[dest] = v end
    end
    if kind == "CreateWindow" then
        if o.KeySettings and o.KeySettings.SaveKey then
            o.KeySettings=table.clone(o.KeySettings)
            o.KeySettings.SaveKey=false
        end
        if o.Folder and not (o.configuration or o.ConfigurationSaving) then
            o.configuration = {customFolder=o.Folder, fileName="Default"}
        end
        if o.configuration and o.configuration.autoFlags == nil then
            o.configuration = table.clone(o.configuration)
            o.configuration.autoFlags = source == "Rayfield v2"
        end
        if o.ConfigurationSaving and o.ConfigurationSaving.autoFlags == nil then
            o.ConfigurationSaving = table.clone(o.ConfigurationSaving)
            o.ConfigurationSaving.autoFlags = false
        end
        if o.Theme == "Dark" or o.Theme == "Darker" then o.Theme = "Default" end
    elseif kind == "Keybind" then
        o.Value = o.Value or o.Key or o.key or o.Default
        local callback = o.Callback
        o.Callback = nil
        if o.HoldToInteract and callback then
            o.Mode = "Hold"
            o.OnPress = function() callback(true) end
            o.OnRelease = function() callback(false) end
        else
            o.OnPress = callback
        end
    elseif kind == "Dropdown" then
        if o.Value == nil then o.Value = o.Default end
        if not o.Multi and type(o.Value) == "table" then o.Value = o.Value[1] end
        if source == "Rayfield v1" and not o.Multi and o.Callback then
            local cb = o.Callback
            o.Callback = function(v) cb(if type(v)=="table" then v else {v}) end
        end
    elseif kind == "Slider" then
        if o.Range then o.Increment = o.Increment or o.Step end
        if o.Min and o.Max and not o.Range then o.Step = o.Step or o.Increment end
        if type(o.Value) == "table" and o.Value.Min then
            o.Min, o.Max, o.Step = o.Value.Min, o.Value.Max, o.Step or o.Value.Step
            o.Value = o.Value.Default
        end
    elseif kind == "Paragraph" then
        o.Content = o.Content or o.Desc or o.Text or o.text
    elseif kind == "Section" and o.Opened == nil and o.Expanded == nil then
        o.Opened = true
    end
    return o
end

