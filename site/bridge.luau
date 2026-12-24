-- Compatibility layer for Polymorph UI. The calling script keeps its event handlers.
local function __polyBridge(source, UI, normalize)
    local lib={Options={}, Toggles={}, Version="Polymorph", Unloaded=false}
    local win, unload, labels, managers, folders
    local extra = {}
    local function wrap(target,role,parent)
        local p={target=target, role=role, parent=parent}
        return setmetatable(p,{__index=function(self,key)
            if key=="Value" then return self:GetValue() end
            if key=="Transparency" then return target:GetTransparency() end
            if key=="ConfigManager" then return managers.SaveManager end
            if extra[key] then return extra[key] end
            local method=target[key]
            if type(method)=="function" then return function(_,...) return method(target,...) end end
            return method
        end})
    end
    local function section(owner,name)
        return wrap(owner:Section({Title=name,Opened=true}),"group")
    end
    function lib:CreateWindow(o)
        local opts=normalize("CreateWindow",source,"Window",o)
        opts.Theme=UI.Themes.get(opts.Theme or "MD3Dark") and opts.Theme or "Default"
        opts.ToggleKey=opts.ToggleKey or opts.MinimizeKey
        opts.Tag=opts.Tag or opts.SubTitle
        opts.configuration=opts.configuration or {customFolder="Migrated",fileName="Default",autoFlags=false,autoLoad=false,autoSave=false}
        opts.configuration.autoFlags=false
        opts.OnDestroy=function() self.Unloaded=true if unload then unload() end end
        win=UI:CreateWindow(opts)
        self.KeybindFrame=setmetatable({},{__newindex=function(_,k,v)
            if k=="Visible" then
                if not self.bindLabel then
                    local label=Instance.new("TextLabel")
                    label.BackgroundColor3=Color3.fromRGB(31,31,31)
                    label.TextColor3=Color3.new(1,1,1)
                    label.Font=Enum.Font.BuilderSans
                    label.TextSize=14 label.Position=UDim2.fromOffset(14,100)
                    label.AutomaticSize=Enum.AutomaticSize.XY
                    label.Parent=win.screen
                    self.bindLabel=label
                end
                self.bindLabel.Visible=v
                self:RefreshKeys()
            end
        end})
        if opts.AutoShow==false then win:Close() end
        return wrap(win,"window")
    end
    function lib:RefreshKeys()
        if not self.bindLabel then return end
        local lines={}
        for id,h in self.Options do
            if h.kind=="Keybind" then table.insert(lines,"  "..id.."   ["..tostring(h.Value).."]  ") end
        end
        table.sort(lines)
        self.bindLabel.Text=table.concat(lines,"\n")
    end
    function lib:Notify(o) return UI:Notify(normalize("Notify",source,"Notify",o)) end
    function lib:OnUnload(f) unload=f end
    function lib:Unload() return UI:Unload() end
    function lib:SetWatermarkVisibility(on)
        if not labels then
            labels=Instance.new("TextLabel")
            labels.BackgroundColor3=Color3.fromRGB(31,31,31)
            labels.TextColor3=Color3.new(1,1,1)
            labels.Font=Enum.Font.BuilderSans
            labels.TextSize=14 labels.Text=""
            labels.Position=UDim2.fromOffset(14,60)
            labels.Size=UDim2.fromOffset(305,30)
            labels.Parent=win.screen
        end
        labels.Visible=on
    end
    function lib:SetWatermark(text) if labels then labels.Text=text end end
    function extra:AddTab(v)
        local spec=if type(v)=="string" then {Title=v} else table.clone(v)
        if self.role=="tabbox" then return section(self.target,spec.Title) end
        if source=="Linoria" then spec.Columns=2 end
        local tab=win:Tab(spec)
        return wrap(tab,"tab")
    end
    function extra:AddLeftGroupbox(t) return section(self.target:Left(),t) end
    function extra:AddRightGroupbox(t) return section(self.target:Right(),t) end
    function extra:AddLeftTabbox() return wrap(self.target:Left(),"tabbox") end
    function extra:AddRightTabbox() return wrap(self.target:Right(),"tabbox") end
    function extra:AddDependencyBox()
        local box=section(self.target,"Options")
        return box
    end
    function extra:SetupDependencies(list)
        local h=self.target.Handle
        local function update()
            local visible=true
            for _,pair in list do if pair[1].Value~=pair[2] then visible=false end end
            h.Options.Visible=visible
            if h.Root then h.Root.Visible=visible end
        end
        for _,pair in list do pair[1]:OnChanged(update) end
        update()
    end
    local function array(items)
        local result={}
        for k,v in items do
            if type(k)=="number" then table.insert(result,v)
            elseif v then table.insert(result,k) end
        end
        return result
    end
    local function dictionary(items)
        local out={}
        for _,v in items do out[v]=true end
        return out
    end
    function extra:GetValue()
        local v=self.target:Get()
        if self.multi and type(v)=="table" then return dictionary(v) end
        return v
    end
    function extra:SetValue(v,mode)
        if self.kind=="Keybind" then
            if type(v)=="table" then mode=v[2] v=v[1] end
            if mode then self.target.Options.Controller.mode=mode end
            v=({MB1="MouseButton1",MB2="MouseButton2",MB3="MouseButton3"})[v] or v
        elseif self.multi and type(v)=="table" then v=array(v) end
        self.target:Set(v)
        return self
    end
    function extra:SetValueRGB(v,alpha)
        self:SetValue(v)
        if alpha~=nil then self.target:SetTransparency(alpha) end
        return self
    end
    function extra:OnChanged(f)
        return self.target.Changed:Connect(function() f(self:GetValue()) end)
    end
    function extra:GetState() return self.target.Options.Controller.on end
    function extra:OnClick(fn) self.click=fn end
    function extra:Dialog(o)
        local cfg=table.clone(o)
        cfg.Desc=cfg.Desc or cfg.Content
        return win:Dialog(cfg)
    end
    local function create(owner,kind,a,b)
        if owner.role=="control" then owner=owner.parent end
        local spec=if type(b)=="table" then table.clone(b) elseif type(a)=="table" then table.clone(a) else {Title=a}
        local flag=if type(b)=="table" then a else spec.Flag
        spec.Title=spec.Title or spec.Text or flag or kind
        spec.Callback=spec.Callback or spec.Func or (if type(b)=="function" then b else nil)
        if kind=="Label" then spec.Content=spec.Title spec.Title="" spec.Compact=true spec.Height=if b==true then 68 else 32 kind="Paragraph" end
        if kind=="Dropdown" and type(spec.Default)=="number" and spec.Values then spec.Default=spec.Values[spec.Default] end
        if spec.SpecialType=="Player" then kind="PlayerPicker" end
        if kind=="Slider" and spec.Rounding then spec.Step=10^(-spec.Rounding) end
        if kind=="Dropdown" and spec.Multi and spec.Default~=nil then
            spec.Default=if type(spec.Default)=="table" then array(spec.Default) else {spec.Default}
        end
        if kind=="Input" then spec.Placeholder=spec.Placeholder or spec.PlaceholderText end
        local opts=normalize(kind,source,kind,spec)
        opts.Flag=flag
        local proxy
        if kind=="Dropdown" and opts.Multi and source~="WindUI" and opts.Callback then
            local cb=opts.Callback
            opts.Callback=function(v) cb(dictionary(v)) end
        end
        if kind=="Keybind" then
            opts.Value=({MB1="MouseButton1",MB2="MouseButton2",MB3="MouseButton3"})[opts.Value] or opts.Value
            if source=="Linoria" and flag=="MenuKeybind" then
                opts.Action="Toggle"
                win:SetShortcut("Toggle",opts.Value)
            end
            local cb=opts.OnPress
            opts.OnPress=function(key,on)
                if cb then cb(on,key) end
                if proxy and proxy.click then proxy.click(on) end
            end
            opts.Callback=spec.ChangedCallback
        end
        local h=owner.target[kind](owner.target,opts)
        proxy=wrap(h,"control",owner)
        proxy.kind=kind
        proxy.multi=kind=="Dropdown" and opts.Multi and source~="WindUI"
        if flag then
            lib.Options[flag]=proxy
            if kind=="Keybind" then
                proxy:OnChanged(function() lib:RefreshKeys() end)
                lib:RefreshKeys()
            end
            if kind=="Toggle" then lib.Toggles[flag]=proxy end
        end
        return proxy
    end
    for _,k in {"Button","Slider","Input","Dropdown","Toggle","Colorpicker","Keybind","Label","Paragraph","Dividers","Space","ImageCard"} do
        extra["Add"..k]=function(self,a,b) return create(self,k,a,b) end
    end
    extra.AddColorPicker=extra.AddColorpicker
    extra.AddKeyPicker=extra.AddKeybind
    extra.AddDivider=extra.AddDividers
    folders={}
    managers={}
    for _,name in {"SaveManager","ThemeManager","InterfaceManager"} do
        local mgr={}
        managers[name]=mgr
        function mgr:SetLibrary(owner) assert(owner==lib,"Unexpected library") end
        function mgr:SetFolder(path) folders[name]=path:gsub("[^%w_-]","_"):sub(-40) end
        function mgr:IgnoreThemeSettings() self.IgnoreThemes=true end
        function mgr:SetIgnoreIndexes(ids)
            for _,id in ids do if win then win.ConfigManager.flags[id]=nil end end
        end
        function mgr:LoadAutoloadConfig() return win:Load(folders[name] or "Default") end
        function mgr:BuildConfigSection(tab)
            local target=section(tab.target,"Profiles")
            local profile=folders[name] or "Default"
            target:AddButton("Save profile",function() win:Save(profile) end)
            target:AddButton("Load profile",function() win:Load(profile) end)
        end
        function mgr:BuildInterfaceSection(tab)
            local target=section(tab.target,"Appearance")
            target:AddDropdown({Title="Theme",Values=UI.Themes.Presets,Callback=function(v) win:SetTheme(v) end})
        end
        mgr.ApplyToTab=mgr.BuildInterfaceSection
    end
    lib.Managers=managers
    return setmetatable(lib,{__newindex=function(self,key,v)
        if key=="ToggleKeybind" then
            local bind=v.target.Options.Controller
            if bind==win.shortcuts.Toggle then return end
            local function rebind()
                local keyName=bind.value
                bind:set("Unbound")
                win:SetShortcut("Toggle",keyName)
            end
            rebind()
        else rawset(self,key,v) end
    end})
end

