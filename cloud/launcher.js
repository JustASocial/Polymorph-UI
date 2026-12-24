export function launcher(origin,id,revision,ticket) {
 return `local Http = game:GetService("HttpService")
local player = game:GetService("Players").LocalPlayer
local send = request or http_request
assert(type(send)=="function", "This host needs HTTP request support")
local panel=Instance.new("ScreenGui")
panel.Name="PolymorphSession"
panel.ResetOnSpawn=false
local box=Instance.new("Frame")
box.AnchorPoint=Vector2.new(.5,.5)
box.Position=UDim2.fromScale(.5,.5)
box.Size=UDim2.new(.92,0,0,224)
box.BackgroundColor3=Color3.fromRGB(31,31,31)
box.Parent=panel
Instance.new("UISizeConstraint",box).MaxSize=Vector2.new(420,224)
Instance.new("UICorner",box).CornerRadius=UDim.new(0,20)
local function text(kind,label,x,y,w,h,size)
 local t=Instance.new(kind)
 t.BackgroundTransparency=1
 t.Size=UDim2.new(w,-32,0,h)
 t.Position=UDim2.new(x,16,0,y)
 t.Text=label
 t.TextColor3=Color3.fromRGB(235,240,238)
 t.TextWrapped=true
 t.Font=Enum.Font.BuilderSans
 t.TextSize=size
 t.Parent=box
 return t
end
text("TextLabel","Start this script?",0,12,1,34,21)
text("TextLabel","The publisher will see your Roblox name, user ID, place and server while the script runs. They can end the script session or block future launches.",0,48,1,100,16)
local no=text("TextButton","Cancel",0,160,.5,44,16)
local yes=text("TextButton","Allow and run",.5,160,.5,44,16)
yes.BackgroundTransparency=0
yes.BackgroundColor3=Color3.fromRGB(165,237,211)
yes.TextColor3=Color3.fromRGB(18,57,47)
Instance.new("UICorner",yes).CornerRadius=UDim.new(0,16)
local answer=Instance.new("BindableEvent")
yes.Activated:Connect(function()answer:Fire(true)end)
no.Activated:Connect(function()answer:Fire(false)end)
panel.Parent=player:WaitForChild("PlayerGui")
local accepted=answer.Event:Wait()
panel:Destroy()
answer:Destroy()
if not accepted then return end
local function contact(data)
 local r=send({Url="${origin}/api/session/${id}",Method="POST",Headers={["Content-Type"]="application/json"},Body=Http:JSONEncode(data)})
 if not r or r.StatusCode~=200 then return nil end
 return Http:JSONDecode(r.Body)
end
local id=tostring(player.UserId)
local result=contact({ticket="${ticket}",player=id,name=player.Name,place=tostring(game.PlaceId),job=game.JobId})
assert(result and result.session,"Launch expired or access denied")
local fn,err=loadstring(result.source)
assert(fn,err)
local cleanup,active=nil,true
local runner=task.spawn(function()
 local returned=fn()
 if type(returned)=="function" then cleanup=returned end
end)
local function stop()
 if not active then return end
 active=false
 if cleanup then pcall(cleanup) end
 if runner and coroutine.status(runner)=="suspended" then pcall(task.cancel,runner) end
end
task.spawn(function()
 while active do
  task.wait(15)
  if not active then break end
  local ok,response=pcall(contact,{session=result.session,player=id})
  if not ok or not response or not response.allowed then stop() end
 end
end)
return stop`
}
