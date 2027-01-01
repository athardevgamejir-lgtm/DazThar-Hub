-- ═══ DazThar V1.0 — PART 1/4 ═══
if not game:IsLoaded() then game.Loaded:Wait() end
task.wait(0.3)

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace        = game:GetService("Workspace")
local Lighting         = game:GetService("Lighting")
local Debris           = game:GetService("Debris")
local SoundService     = game:GetService("SoundService")

local LP = Players.LocalPlayer

local GuiParent = (function()
    local ok, hui = pcall(function() return gethui() end)
    if ok and hui then return hui end
    local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok2 and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end)()

if GuiParent:FindFirstChild("DazThar") then
    GuiParent["DazThar"]:Destroy()
end

local C = {
    Bg=Color3.fromRGB(16,16,20), Panel=Color3.fromRGB(24,24,30),
    Card=Color3.fromRGB(32,32,40), Element=Color3.fromRGB(42,42,54),
    Hover=Color3.fromRGB(56,56,70), Gold=Color3.fromRGB(255,205,60),
    Text=Color3.fromRGB(240,240,245), Dim=Color3.fromRGB(140,140,156),
    Border=Color3.fromRGB(50,50,62),
}

local S = {
    Tycoon=false, Intensity=2,
    AutoFarm=false, KillAura=false,
    FruitESP=false,
    SpeedOn=false, SpeedVal=16,
}

local function corner(p,r)
    local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r or 8); c.Parent=p; return c
end
local function stroke(p,c,t)
    local s=Instance.new("UIStroke"); s.Color=c or C.Border; s.Thickness=t or 1; s.Parent=p; return s
end
local function getChar() return LP.Character end
local function getHRP()
    local c=getChar(); return c and c:FindFirstChild("HumanoidRootPart")
end
local function getHum()
    local c=getChar(); return c and c:FindFirstChildOfClass("Humanoid")
end
-- ═══ DazThar V1.0 — PART 2/4 ═══
local Screen = Instance.new("ScreenGui")
Screen.Name = "DazThar"
Screen.ResetOnSpawn = false
Screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Screen.IgnoreGuiInset = true
Screen.DisplayOrder = 999999
Screen.Parent = GuiParent

local Blur = Instance.new("BlurEffect")
Blur.Size = 12
Blur.Parent = Lighting

local Root = Instance.new("Frame")
Root.Size = UDim2.new(0,580,0,480)
Root.Position = UDim2.new(0.5,-290,0.5,-240)
Root.BackgroundColor3 = C.Bg
Root.BorderSizePixel = 0
Root.Active = true
Root.Draggable = true
Root.Parent = Screen
corner(Root,14); stroke(Root,C.Border,1)

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1,0,0,56)
TitleBar.BackgroundTransparency = 1
TitleBar.Parent = Root

local TitleLbl = Instance.new("TextLabel")
TitleLbl.Size = UDim2.new(0.7,0,0,24)
TitleLbl.Position = UDim2.new(0,18,0,10)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text = "DazThar"
TitleLbl.Font = Enum.Font.GothamBold
TitleLbl.TextSize = 18
TitleLbl.TextColor3 = C.Text
TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
TitleLbl.Parent = TitleBar

local SubLbl = Instance.new("TextLabel")
SubLbl.Size = UDim2.new(0.7,0,0,14)
SubLbl.Position = UDim2.new(0,18,0,32)
SubLbl.BackgroundTransparency = 1
SubLbl.Text = "Blox Fruits • Tycoon Edition  •  V 1.0"
SubLbl.Font = Enum.Font.Gotham
SubLbl.TextSize = 11
SubLbl.TextColor3 = C.Gold
SubLbl.TextXAlignment = Enum.TextXAlignment.Left
SubLbl.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0,28,0,28)
CloseBtn.Position = UDim2.new(1,-40,0,14)
CloseBtn.BackgroundColor3 = C.Element
CloseBtn.Text = "×"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 20
CloseBtn.TextColor3 = C.Text
CloseBtn.AutoButtonColor = false
CloseBtn.Parent = TitleBar
corner(CloseBtn,8)
CloseBtn.MouseButton1Click:Connect(function()
    Screen:Destroy(); Blur:Destroy()
end)

local DivLine = Instance.new("Frame")
DivLine.Size = UDim2.new(1,0,0,1)
DivLine.Position = UDim2.new(0,0,0,56)
DivLine.BackgroundColor3 = C.Border
DivLine.BorderSizePixel = 0
DivLine.Parent = Root

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0,140,1,-56)
Sidebar.Position = UDim2.new(0,0,0,56)
Sidebar.BackgroundColor3 = C.Panel
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Root

local SideList = Instance.new("UIListLayout")
SideList.SortOrder = Enum.SortOrder.LayoutOrder
SideList.Padding = UDim.new(0,6)
SideList.Parent = Sidebar

local SidePad = Instance.new("UIPadding")
SidePad.PaddingTop = UDim.new(0,12)
SidePad.PaddingLeft = UDim.new(0,8)
SidePad.PaddingRight = UDim.new(0,8)
SidePad.Parent = Sidebar

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1,-140,1,-56)
Content.Position = UDim2.new(0,140,0,56)
Content.BackgroundTransparency = 1
Content.Parent = Root

local Tabs = {}

local function makeTab(name,icon)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,0,0,36)
    btn.BackgroundColor3 = C.Element
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Parent = Sidebar
    corner(btn,8)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,-20,1,0)
    lbl.Position = UDim2.new(0,12,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = icon .. "  " .. name
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 13
    lbl.TextColor3 = C.Dim
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = btn

    local ind = Instance.new("Frame")
    ind.Size = UDim2.new(0,3,0,18)
    ind.Position = UDim2.new(0,0,0.5,-9)
    ind.BackgroundColor3 = C.Gold
    ind.BorderSizePixel = 0
    ind.Visible = false
    ind.Parent = btn
    corner(ind,2)

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1,0,1,0)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = C.Gold
    scroll.CanvasSize = UDim2.new(0,0,0,0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.Visible = false
    scroll.Parent = Content

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0,14)
    pad.PaddingBottom = UDim.new(0,14)
    pad.PaddingLeft = UDim.new(0,14)
    pad.PaddingRight = UDim.new(0,14)
    pad.Parent = scroll

    local list = Instance.new("UIListLayout")
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Padding = UDim.new(0,8)
    list.Parent = scroll

    local tab = {btn=btn, scroll=scroll, ind=ind, lbl=lbl}
    btn.MouseButton1Click:Connect(function()
        for _,t in pairs(Tabs) do
            t.scroll.Visible = false
            t.ind.Visible = false
            t.lbl.TextColor3 = C.Dim
            t.btn.BackgroundTransparency = 1
        end
        scroll.Visible = true
        ind.Visible = true
        lbl.TextColor3 = C.Text
        btn.BackgroundTransparency = 0
    end)

    Tabs[name] = tab
end

local function container(n) return Tabs[n].scroll end
-- ═══ DazThar V1.0 — PART 3/4 ═══
local function section(tab,text)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1,0,0,32)
    f.BackgroundColor3 = C.Card
    f.BorderSizePixel = 0
    f.Parent = container(tab)
    corner(f,8)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-20,1,0)
    l.Position = UDim2.new(0,12,0,0)
    l.BackgroundTransparency = 1
    l.Text = text
    l.Font = Enum.Font.GothamBold
    l.TextSize = 12
    l.TextColor3 = C.Gold
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = f
end

local function toggle(tab,name,desc,default,cb)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1,0,0,50)
    f.BackgroundColor3 = C.Card
    f.BorderSizePixel = 0
    f.Parent = container(tab)
    corner(f,8)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-80,0,20)
    l.Position = UDim2.new(0,12,0,6)
    l.BackgroundTransparency = 1
    l.Text = name
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 13
    l.TextColor3 = C.Text
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = f

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1,-80,0,14)
    sub.Position = UDim2.new(0,12,0,26)
    sub.BackgroundTransparency = 1
    sub.Text = desc or ""
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 10
    sub.TextColor3 = C.Dim
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = f

    local sw = Instance.new("TextButton")
    sw.Size = UDim2.new(0,42,0,22)
    sw.Position = UDim2.new(1,-54,0.5,-11)
    sw.BackgroundColor3 = C.Element
    sw.Text = ""
    sw.AutoButtonColor = false
    sw.Parent = f
    corner(sw,11)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0,16,0,16)
    knob.Position = UDim2.new(0,3,0.5,-8)
    knob.BackgroundColor3 = C.Text
    knob.BorderSizePixel = 0
    knob.Parent = sw
    corner(knob,8)

    local on = default or false
    local function apply()
        if on then
            TweenService:Create(knob,TweenInfo.new(0.15),{Position=UDim2.new(1,-19,0.5,-8)}):Play()
            TweenService:Create(sw,TweenInfo.new(0.15),{BackgroundColor3=C.Gold}):Play()
        else
            TweenService:Create(knob,TweenInfo.new(0.15),{Position=UDim2.new(0,3,0.5,-8)}):Play()
            TweenService:Create(sw,TweenInfo.new(0.15),{BackgroundColor3=C.Element}):Play()
        end
    end
    apply()
    sw.MouseButton1Click:Connect(function()
        on = not on
        apply()
        if cb then pcall(cb,on) end
    end)
end

local function button(tab,name,desc,cb)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,0,0,50)
    b.BackgroundColor3 = C.Card
    b.Text = ""
    b.AutoButtonColor = false
    b.Parent = container(tab)
    corner(b,8)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-20,0,20)
    l.Position = UDim2.new(0,12,0,6)
    l.BackgroundTransparency = 1
    l.Text = name
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 13
    l.TextColor3 = C.Text
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = b

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1,-20,0,14)
    sub.Position = UDim2.new(0,12,0,26)
    sub.BackgroundTransparency = 1
    sub.Text = desc or ""
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 10
    sub.TextColor3 = C.Dim
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = b

    b.MouseEnter:Connect(function()
        TweenService:Create(b,TweenInfo.new(0.1),{BackgroundColor3=C.Hover}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b,TweenInfo.new(0.1),{BackgroundColor3=C.Card}):Play()
    end)
    b.MouseButton1Click:Connect(function()
        if cb then pcall(cb) end
    end)
end

local function slider(tab,name,min,max,default,cb)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1,0,0,62)
    f.BackgroundColor3 = C.Card
    f.BorderSizePixel = 0
    f.Parent = container(tab)
    corner(f,8)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(0.7,0,0,18)
    l.Position = UDim2.new(0,12,0,8)
    l.BackgroundTransparency = 1
    l.Text = name
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 13
    l.TextColor3 = C.Text
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = f

    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(0.3,-12,0,18)
    val.Position = UDim2.new(0.7,0,0,8)
    val.BackgroundTransparency = 1
    val.Text = tostring(default)
    val.Font = Enum.Font.GothamBold
    val.TextSize = 13
    val.TextColor3 = C.Gold
    val.TextXAlignment = Enum.TextXAlignment.Right
    val.Parent = f

    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1,-24,0,6)
    track.Position = UDim2.new(0,12,0,38)
    track.BackgroundColor3 = C.Element
    track.Text = ""
    track.AutoButtonColor = false
    track.Parent = f
    corner(track,3)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default-min)/(max-min),0,1,0)
    fill.BackgroundColor3 = C.Gold
    fill.BorderSizePixel = 0
    fill.Parent = track
    corner(fill,3)

    local dragging = false
    local function upd(mx)
        local rel = math.clamp((mx-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)
        local v = math.floor(min+(max-min)*rel)
        fill.Size = UDim2.new(rel,0,1,0)
        val.Text = tostring(v)
        if cb then pcall(cb,v) end
    end

    track.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            dragging=true; upd(i.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
            upd(i.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            dragging=false
        end
    end)
end

local NotifParent = Instance.new("Frame")
NotifParent.Size = UDim2.new(0,300,1,0)
NotifParent.Position = UDim2.new(1,-310,0,0)
NotifParent.BackgroundTransparency = 1
NotifParent.Parent = Screen

local NotifList = Instance.new("UIListLayout")
NotifList.SortOrder = Enum.SortOrder.LayoutOrder
NotifList.VerticalAlignment = Enum.VerticalAlignment.Bottom
NotifList.Padding = UDim.new(0,8)
NotifList.Parent = NotifParent

local function notify(title,content,dur)
    dur = dur or 4
    local n = Instance.new("Frame")
    n.Size = UDim2.new(1,0,0,62)
    n.BackgroundColor3 = C.Card
    n.BorderSizePixel = 0
    n.Parent = NotifParent
    corner(n,10); stroke(n,C.Gold,1)

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0,3,1,-16)
    bar.Position = UDim2.new(0,8,0,8)
    bar.BackgroundColor3 = C.Gold
    bar.BorderSizePixel = 0
    bar.Parent = n
    corner(bar,2)

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1,-28,0,20)
    t.Position = UDim2.new(0,18,0,8)
    t.BackgroundTransparency = 1
    t.Text = title
    t.Font = Enum.Font.GothamBold
    t.TextSize = 13
    t.TextColor3 = C.Text
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = n

    local c = Instance.new("TextLabel")
    c.Size = UDim2.new(1,-28,0,26)
    c.Position = UDim2.new(0,18,0,28)
    c.BackgroundTransparency = 1
    c.Text = content
    c.Font = Enum.Font.Gotham
    c.TextSize = 11
    c.TextColor3 = C.Dim
    c.TextWrapped = true
    c.TextXAlignment = Enum.TextXAlignment.Left
    c.TextYAlignment = Enum.TextYAlignment.Top
    c.Parent = n

    n.Position = UDim2.new(0,380,0,0)
    TweenService:Create(n,TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=UDim2.new(0,0,0,0)}):Play()
    task.delay(dur,function()
        if n and n.Parent then
            TweenService:Create(n,TweenInfo.new(0.25),{Position=UDim2.new(0,380,0,0)}):Play()
            task.wait(0.25)
            if n and n.Parent then n:Destroy() end
        end
    end)
end
-- ═══ DazThar V1.0 — PART 4/4 ═══
makeTab("Home","🏠")
makeTab("Tycoon","💰")
makeTab("Farm","⚔️")
makeTab("Misc","⚙️")

Tabs["Home"].btn.MouseButton1Click:Fire()

local TycoonFolder = Workspace:FindFirstChild("DazThar_FX")
if TycoonFolder then TycoonFolder:Destroy() end
TycoonFolder = Instance.new("Folder")
TycoonFolder.Name = "DazThar_FX"
TycoonFolder.Parent = Workspace

local CoinSound = Instance.new("Sound")
CoinSound.SoundId = "rbxassetid://5537247022"
CoinSound.Volume = 0.35
CoinSound.Parent = SoundService

local Tint = Instance.new("ColorCorrectionEffect")
Tint.Name = "DazThar_Tint"
Tint.Enabled = false
Tint.Parent = Lighting

local function spawnBill()
    local hrp = getHRP(); if not hrp then return end
    local bill = Instance.new("Part")
    bill.Name = "DazTharBill"
    bill.Size = Vector3.new(0.8,0.4,0.05)
    bill.Position = hrp.Position + Vector3.new(math.random(-7,7),math.random(3,9),math.random(-7,7))
    bill.CFrame = CFrame.new(bill.Position) * CFrame.Angles(math.random()*6,math.random()*6,math.random()*6)
    bill.Anchored = false
    bill.CanCollide = false
    bill.Massless = true
    bill.Material = Enum.Material.Neon
    bill.Color = Color3.fromRGB(60,220,110)
    bill.Parent = TycoonFolder

    local bf = Instance.new("BodyForce")
    bf.Force = Vector3.new(0,35,0)
    bf.Parent = bill

    local spin = Instance.new("BodyAngularVelocity")
    spin.AngularVelocity = Vector3.new(math.random(-6,6),math.random(-6,6),math.random(-6,6))
    spin.Parent = bill

    Debris:AddItem(bill,3)
end

local function spawnMoneyText()
    local hrp = getHRP(); if not hrp then return end
    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.new(0,70,0,30)
    bb.StudsOffset = Vector3.new(math.random(-5,5),math.random(3,7),math.random(-5,5))
    bb.Adornee = hrp
    bb.AlwaysOnTop = true
    bb.Parent = hrp

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,0,1,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "+$" .. math.random(50,999)
    lbl.Font = Enum.Font.GothamBlack
    lbl.TextSize = 22
    lbl.TextColor3 = Color3.fromRGB(90,220,130)
    lbl.TextStrokeTransparency = 0.3
    lbl.TextStrokeColor3 = Color3.fromRGB(0,0,0)
    lbl.Parent = bb

    local startOff = bb.StudsOffset
    TweenService:Create(bb,TweenInfo.new(1.4,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{StudsOffset=startOff+Vector3.new(0,5,0)}):Play()
    TweenService:Create(lbl,TweenInfo.new(1.4),{TextTransparency=1}):Play()
    Debris:AddItem(bb,1.5)
end

local function spawnBuilding(offset,col)
    local hrp = getHRP(); if not hrp then return end
    local h = math.random(5,9)
    local b = Instance.new("Part")
    b.Name = "DazTharBuilding"
    b.Size = Vector3.new(4,h,4)
    b.Position = hrp.Position + offset + Vector3.new(0,h/2,0)
    b.Anchored = true
    b.CanCollide = false
    b.Material = Enum.Material.SmoothPlastic
    b.Color = col or Color3.fromRGB(255,205,60)
    b.Parent = TycoonFolder

    local trim = Instance.new("Part")
    trim.Size = Vector3.new(4.2,0.3,4.2)
    trim.Position = b.Position + Vector3.new(0,h/2,0)
    trim.Anchored = true
    trim.CanCollide = false
    trim.Material = Enum.Material.Neon
    trim.Color = C.Gold
    trim.Parent = TycoonFolder

    local light = Instance.new("PointLight")
    light.Color = C.Gold
    light.Range = 14
    light.Brightness = 3
    light.Parent = b
    return b
end

local OrbitParts = {}
local OrbitConn = nil

local function startOrbit()
    if OrbitConn then OrbitConn:Disconnect() end
    for _,p in ipairs(OrbitParts) do
        if p and p.Parent then p:Destroy() end
    end
    OrbitParts = {}

    for i=1,6 do
        local p = Instance.new("Part")
        p.Name = "DazTharOrbit"
        p.Size = Vector3.new(0.7,0.7,0.7)
        p.Anchored = true
        p.CanCollide = false
        p.Material = Enum.Material.Neon
        p.Color = C.Gold
        p.Parent = TycoonFolder
        table.insert(OrbitParts,p)
    end

    local startT = tick()
    OrbitConn = RunService.Heartbeat:Connect(function()
        local hrp = getHRP(); if not hrp then return end
        local t = tick() - startT
        for i,p in ipairs(OrbitParts) do
            if p and p.Parent then
                local ang = t*2 + (i-1)*(math.pi*2/6)
                local pos = hrp.Position + Vector3.new(math.cos(ang)*6,math.sin(t*3)*1.5+2.5,math.sin(ang)*6)
                p.CFrame = CFrame.new(pos) * CFrame.Angles(t*2,t*3,t)
            end
        end
    end)
end

local function stopOrbit()
    if OrbitConn then OrbitConn:Disconnect(); OrbitConn = nil end
    for _,p in ipairs(OrbitParts) do
        if p and p.Parent then p:Destroy() end
    end
    OrbitParts = {}
end

task.spawn(function()
    while task.wait(1) do
        if S.Tycoon then
            for i=1,S.Intensity*2 do spawnBill() end
            if math.random()<0.6 then spawnMoneyText() end
            if math.random()<0.3 then pcall(function() CoinSound:Play() end) end
        end
    end
end)

section("Home","🎯 Welcome to DazThar")
button("Home","About This Script","DazThar — Blox Fruits Tycoon Edition V 1.0",function()
    notify("DazThar","Blox Fruits Tycoon Edition V 1.0 loaded. Buka tab Tycoon untuk efek utama. RightShift untuk minimize.",5)
end)

section("Home","📊 Quick Info")
button("Home","My Stats","Show HP & position",function()
    local hrp = getHRP(); local hum = getHum()
    if hrp and hum then
        notify("DazThar • Stats","HP: "..math.floor(hum.Health).."\nPos: "..math.floor(hrp.Position.X)..", "..math.floor(hrp.Position.Y)..", "..math.floor(hrp.Position.Z),5)
    else
        notify("DazThar • Error","Character not ready",3)
    end
end)

button("Home","Toggle GUI (RightShift)","Hide/show window",function()
    Root.Visible = not Root.Visible
end)

section("Tycoon","💰 DazThar Tycoon Mode")
toggle("Tycoon","Activate Tycoon Mode","Money rain + buildings + neon orbit + tint",false,function(v)
    S.Tycoon = v
    if v then
        Tint.Enabled = true
        Tint.TintColor = Color3.fromRGB(255,240,200)
        Tint.Brightness = 0.05
        Tint.Contrast = 0.15
        Tint.Saturation = 0.2

        startOrbit()

        local hrp = getHRP()
        if hrp then
            for i=1,6 do
                local ang = (i/6)*math.pi*2
                local off = Vector3.new(math.cos(ang)*11,0,math.sin(ang)*11)
                spawnBuilding(off,Color3.fromRGB(100+i*20,200,220))
            end
        end
        notify("💰 DazThar Tycoon","The empire awakens!",4)
    else
        Tint.Enabled = false
        stopOrbit()
        for _,ch in ipairs(TycoonFolder:GetChildren()) do ch:Destroy() end
        notify("DazThar Tycoon","Deactivated",2)
    end
end)

slider("Tycoon","Intensity",1,5,2,function(v) S.Intensity = v end)

section("Tycoon","🏛 Manual Spawns")
button("Tycoon","Spawn 6 Buildings","Mini base around player",function()
    local hrp = getHRP(); if not hrp then return end
    for i=1,6 do
        local ang = (i/6)*math.pi*2
        local off = Vector3.new(math.cos(ang)*11,0,math.sin(ang)*11)
        local col = Color3.fromRGB(math.random(100,255),math.random(100,255),math.random(100,255))
        spawnBuilding(off,col)
    end
    notify("🏛 DazThar Buildings","6 spawned!",2)
end)

button("Tycoon","Money Storm (30 coins)","Burst of falling bills",function()
    for i=1,30 do spawnBill(); task.wait(0.03) end
    pcall(function() CoinSound:Play() end)
    notify("💸 Money Storm","30 coins launched!",2)
end)

button("Tycoon","Clear All Effects","Remove all tycoon parts",function()
    for _,ch in ipairs(TycoonFolder:GetChildren()) do ch:Destroy() end
    stopOrbit()
    notify("🧹 DazThar Cleanup","All effects removed",2)
end)

local NPC_NAMES = {"Bandit","Monkey","Gorilla","Pirate","Brute","Desert Bandit","Snow Bandit","Sky Bandit","Frog","Marine","Militant","Raider","Mercenary"}

local function findNPC()
    local hrp = getHRP(); if not hrp then return nil end
    local best, dist = nil, math.huge
    for _,v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
            if v ~= getChar() and v.Humanoid.Health > 0 then
                for _,n in ipairs(NPC_NAMES) do
                    if v.Name:lower():find(n:lower()) then
                        local d = (v.HumanoidRootPart.Position - hrp.Position).Magnitude
                        if d < dist and d < 1500 then best, dist = v, d end
                        break
                    end
                end
            end
        end
    end
    return best
end

local function attack()
    local c = getChar(); if not c then return end
    local t = c:FindFirstChildOfClass("Tool")
    if t then t:Activate() end
end

section("Farm","⚔ DazThar Combat")
toggle("Farm","Auto Farm NPC","Teleport & attack nearest NPC",false,function(v) S.AutoFarm = v end)
toggle("Farm","Kill Aura","Attack nearby enemies",false,function(v) S.KillAura = v end)

task.spawn(function()
    while task.wait(0.5) do
        if S.AutoFarm then
            local npc = findNPC()
            if npc and npc.HumanoidRootPart then
                local hrp = getHRP()
                if hrp then
                    hrp.CFrame = hrp.CFrame:Lerp(CFrame.new(npc.HumanoidRootPart.Position+Vector3.new(0,5,0)),0.4)
                    attack()
                end
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.3) do
        if S.KillAura then
            local hrp = getHRP()
            if hrp then
                for _,v in ipairs(Workspace:GetDescendants()) do
                    if v:IsA("Model") and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
                        if v ~= getChar() and v.Humanoid.Health > 0 then
                            if (v.HumanoidRootPart.Position-hrp.Position).Magnitude <= 80 then attack() end
                        end
                    end
                end
            end
        end
    end
end)

section("Misc","🏃 Player")
toggle("Misc","Walk Speed Override","Modify WalkSpeed (client-side)",false,function(v)
    S.SpeedOn = v
    local hum = getHum()
    if hum then hum.WalkSpeed = v and S.SpeedVal or 16 end
end)

slider("Misc","Speed Value",16,300,16,function(v)
    S.SpeedVal = v
    if S.SpeedOn then
        local hum = getHum()
        if hum then hum.WalkSpeed = v end
    end
end)

LP.CharacterAdded:Connect(function(char)
    task.wait(1)
    if S.SpeedOn then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = S.SpeedVal end
    end
end)

section("Misc","🌴 Teleport")
local ISLANDS = {
    {"Starter Island", Vector3.new(1071,10,1460)},
    {"Marine Fortress", Vector3.new(-5037,20,4328)},
    {"Middle Town", Vector3.new(-655,7,1210)},
    {"Jungle", Vector3.new(-1450,15,85)},
    {"Pirate Village", Vector3.new(-2825,8,5900)},
    {"Desert", Vector3.new(-2150,20,-2000)},
    {"Frozen Village", Vector3.new(-1550,20,-4500)},
    {"Skylands", Vector3.new(1450,30,-3000)},
    {"Prison", Vector3.new(2200,15,-1100)},
}

for _,isl in ipairs(ISLANDS) do
    button("Misc","TP: "..isl[1],"Teleport to "..isl[1],function()
        local hrp = getHRP()
        if hrp then
            hrp.CFrame = CFrame.new(isl[2])
            notify("DazThar Teleport","→ "..isl[1],2)
        end
    end)
end

section("Misc","🍎 ESP")
toggle("Misc","Fruit ESP","Highlight fruits on map",false,function(v)
    S.FruitESP = v
    if v then
        for _,obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                local ok,isFruit = pcall(function()
                    return obj:GetAttribute("IsFruit") or (obj:FindFirstChild("Fruit")~=nil) or obj.Name:lower():find("fruit")
                end)
                if ok and isFruit then
                    local h = Instance.new("Highlight")
                    h.Name = "DazTharFruitESP"
                    h.FillColor = C.Gold
                    h.OutlineColor = C.Gold
                    h.FillTransparency = 0.6
                    h.OutlineTransparency = 0
                    h.Adornee = obj
                    h.Parent = obj
                end
            end
        end
    else
        for _,obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("Highlight") and obj.Name == "DazTharFruitESP" then
                obj:Destroy()
            end
        end
    end
end)

section("Misc","🛠 Actions")
button("Misc","Reset Character","Respawn character",function()
    local hum = getHum()
    if hum then hum.Health = 0 end
end)

button("Misc","Destroy GUI + Effects","Full cleanup of DazThar",function()
    if TycoonFolder then TycoonFolder:Destroy() end
    if Tint then Tint:Destroy() end
    if Blur then Blur:Destroy() end
    Screen:Destroy()
end)

UserInputService.InputBegan:Connect(function(input,gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        Root.Visible = not Root.Visible
    end
end)

notify("DazThar — Blox Fruits Tycoon Edition V 1.0","Loaded! Buka tab Tycoon untuk efek utama. RightShift = minimize.",6)
