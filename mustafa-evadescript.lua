local Players,UserInputService,RunService,TweenService,TeleportService,HttpService,StarterGui=game:GetService("Players"),game:GetService("UserInputService"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("TeleportService"),game:GetService("HttpService"),game:GetService("StarterGui")
if game.CoreGui:FindFirstChild("EvadeMobile") then game.CoreGui:FindFirstChild("EvadeMobile"):Destroy() end
local player=Players.LocalPlayer
local settings={aj={e=false,p=50,d=0.1},sp={e=false,v=25},esp={e=false},ag={e=false}}

local gui=Instance.new("ScreenGui")
gui.Name="EvadeMobile"
gui.Parent=game.CoreGui
gui.ResetOnSpawn=false

local mf=Instance.new("Frame")
mf.Size=UDim2.new(0,300,0,400)
mf.Position=UDim2.new(0.5,-150,0.5,-200)
mf.AnchorPoint=Vector2.new(0.5,0.5)
mf.BackgroundColor3=Color3.fromRGB(30,30,40)
mf.BorderSizePixel=0
mf.Parent=gui

local fc=Instance.new("UICorner")
fc.CornerRadius=UDim.new(0.03,0)
fc.Parent=mf

local tb=Instance.new("Frame")
tb.Size=UDim2.new(1,0,0,40)
tb.Position=UDim2.new(0,0,0,0)
tb.BackgroundColor3=Color3.fromRGB(25,25,35)
tb.BorderSizePixel=0
tb.Parent=mf

local tc=Instance.new("UICorner")
tc.CornerRadius=UDim.new(0.03,0)
tc.Parent=tb

local tt=Instance.new("TextLabel")
tt.Size=UDim2.new(0.7,0,1,0)
tt.Position=UDim2.new(0.15,0,0,0)
tt.BackgroundTransparency=1
tt.Text="Evade Mobile"
tt.TextColor3=Color3.fromRGB(255,255,255)
tt.Font=Enum.Font.GothamBold
tt.TextSize=18
tt.Parent=tb

local cb=Instance.new("TextButton")
cb.Size=UDim2.new(0,40,0,40)
cb.Position=UDim2.new(1,-40,0,0)
cb.BackgroundTransparency=1
cb.Text="X"
cb.TextColor3=Color3.fromRGB(255,100,100)
cb.Font=Enum.Font.GothamBold
cb.TextSize=18
cb.Parent=tb

cb.MouseButton1Click:Connect(function() gui.Enabled=not gui.Enabled end)

local cf=Instance.new("ScrollingFrame")
cf.Size=UDim2.new(1,-20,1,-60)
cf.Position=UDim2.new(0,10,0,50)
cf.BackgroundTransparency=1
cf.BorderSizePixel=0
cf.ScrollBarThickness=4
cf.CanvasSize=UDim2.new(0,0,0,600)
cf.Parent=mf

local tabs={"Main","Move","Vision"}
local tabB,tabF={},{}

for i,tN in ipairs(tabs) do
local tBtn=Instance.new("TextButton")
tBtn.Size=UDim2.new(0.28,0,0,30)
tBtn.Position=UDim2.new(0.03+(i-1)*0.32,0,0,45)
tBtn.BackgroundColor3=Color3.fromRGB(40,40,50)
tBtn.Text=tN
tBtn.TextColor3=Color3.fromRGB(200,200,200)
tBtn.Font=Enum.Font.Gotham
tBtn.TextSize=14
tBtn.Parent=mf

local tCr=Instance.new("UICorner")
tCr.CornerRadius=UDim.new(0.1,0)
tCr.Parent=tBtn

local tFr=Instance.new("Frame")
tFr.Size=UDim2.new(1,-10,0,550)
tFr.Position=UDim2.new(0,5,0,80)
tFr.BackgroundTransparency=1
tFr.Visible=i==1
tFr.Parent=cf

tabB[tN]=tBtn
tabF[tN]=tFr

tBtn.MouseButton1Click:Connect(function()
for _,f in pairs(tabF) do f.Visible=false end
tFr.Visible=true
for _,b in pairs(tabB) do b.BackgroundColor3=Color3.fromRGB(40,40,50) end
tBtn.BackgroundColor3=Color3.fromRGB(60,60,80)
end)
end

function createCtrl(parent,title,yPos,cType,opt)
local cF=Instance.new("Frame")
cF.Size=UDim2.new(1,0,0,50)
cF.Position=UDim2.new(0,0,0,yPos)
cF.BackgroundTransparency=1
cF.Parent=parent

local tL=Instance.new("TextLabel")
tL.Size=UDim2.new(0.6,0,1,0)
tL.Position=UDim2.new(0,0,0,0)
tL.BackgroundTransparency=1
tL.Text=title
tL.TextColor3=Color3.fromRGB(255,255,255)
tL.Font=Enum.Font.Gotham
tL.TextSize=16
tL.TextXAlignment=Enum.TextXAlignment.Left
tL.Parent=cF

if cType=="Toggle" then
local ctrl=Instance.new("TextButton")
ctrl.Size=UDim2.new(0,40,0,20)
ctrl.Position=UDim2.new(1,-40,0.5,-10)
ctrl.BackgroundColor3=Color3.fromRGB(80,80,80)
ctrl.Text=""
ctrl.Parent=cF

local tCr=Instance.new("UICorner")
tCr.CornerRadius=UDim.new(0.5,0)
tCr.Parent=ctrl

local tDot=Instance.new("Frame")
tDot.Size=UDim2.new(0,16,0,16)
tDot.Position=UDim2.new(0,2,0,2)
tDot.BackgroundColor3=Color3.fromRGB(255,255,255)
tDot.Parent=ctrl

local dCr=Instance.new("UICorner")
dCr.CornerRadius=UDim.new(0.5,0)
dCr.Parent=tDot

ctrl.MouseButton1Click:Connect(function()
opt.value=not opt.value
if opt.value then
tDot.Position=UDim2.new(0,22,0,2)
ctrl.BackgroundColor3=Color3.fromRGB(0,200,100)
else
tDot.Position=UDim2.new(0,2,0,2)
ctrl.BackgroundColor3=Color3.fromRGB(80,80,80)
end
if opt.cb then opt.cb(opt.value) end
end)
if opt.value then
tDot.Position=UDim2.new(0,22,0,2)
ctrl.BackgroundColor3=Color3.fromRGB(0,200,100)
end
end
end

createCtrl(tabF["Main"],"Auto Jump",0,"Toggle",{value=settings.aj.e,cb=function(v) settings.aj.e=v showNotif(v and"Auto Jump ON"or"Auto Jump OFF") end})
createCtrl(tabF["Main"],"Jump Power",60,"Toggle",{value=settings.aj.p,cb=function(v) settings.aj.p=v end})
createCtrl(tabF["Move"],"Speed Hack",0,"Toggle",{value=settings.sp.e,cb=function(v) settings.sp.e=v if v and player.Character then player.Character.Humanoid.WalkSpeed=settings.sp.v else player.Character.Humanoid.WalkSpeed=16 end showNotif(v and"Speed ON"or"Speed OFF") end})
createCtrl(tabF["Vision"],"ESP Players",0,"Toggle",{value=settings.esp.e,cb=function(v) settings.esp.e=v if v then enableESP() else disableESP() end showNotif(v and"ESP ON"or"ESP OFF") end})

function showNotif(msg)
StarterGui:SetCore("SendNotification",{Title="Evade Mobile",Text=msg,Duration=3})
end

local dragging,dragInput,dragStart,startPos=false
mf.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.Touch then
dragging=true
dragStart=input.Position
startPos=mf.Position
input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
end
end)

mf.InputChanged:Connect(function(input) if input.UserInputType==Enum.UserInputType.Touch then dragInput=input end end)
UserInputService.InputChanged:Connect(function(input) if dragging and input==dragInput then local delta=input.Position-dragStart mf.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y) end end)

local espO={}
function enableESP()
for _,p in ipairs(Players:GetPlayers()) do
if p~=Players.LocalPlayer then
local char=p.Character or p.CharacterAdded:Wait()
if char then
local hl=Instance.new("Highlight")
hl.Name="ESP_"..p.Name
hl.Adornee=char
hl.FillColor=Color3.fromRGB(0,255,0)
hl.OutlineColor=Color3.fromRGB(255,255,255)
hl.FillTransparency=0.5
hl.Parent=char
espO[p.Name]=hl
end
end
end
end

function disableESP() for n,h in pairs(espO) do h:Destroy() end espO={} end

spawn(function()
while true do
if settings.aj.e and player.Character and player.Character:FindFirstChild("Humanoid") then
local h=player.Character.Humanoid
if h.FloorMaterial~=Enum.Material.Air then
h.JumpPower=settings.aj.p
h:ChangeState(Enum.HumanoidStateType.Jumping)
end
end
wait(settings.aj.d)
end
end)

spawn(function()
while true do
if settings.ag.e and player.Character then
local root=player.Character:FindFirstChild("HumanoidRootPart")
if root then
for _,e in ipairs(workspace:GetChildren()) do
if e.Name:find("Bot") or e.Name:find("Robot") then
local bRoot=e:FindFirstChild("HumanoidRootPart")
if bRoot and (root.Position-bRoot.Position).Magnitude<10 then
root.Velocity=Vector3.new(0,100,0)
showNotif("Escaped from bot!")
end
end
end
end
end
wait(0.1)
end
end)

player.CharacterAdded:Connect(function(char)
showNotif("Character loaded")
if settings.sp.e then wait(1) char:WaitForChild("Humanoid").WalkSpeed=settings.sp.v end
end)

showNotif("Evade Mobile loaded!")
