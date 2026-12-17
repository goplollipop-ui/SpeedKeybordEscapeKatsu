-- ================= [ ЧАСТЬ 1: CORE + 18 ТЕМ + ОКНО ] =================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local ParentGui = (gethui and gethui()) or LP:WaitForChild("PlayerGui")

if ParentGui:FindFirstChild("AuraSpeedHub") then
    ParentGui.AuraSpeedHub:Destroy()
end

local Hub = {}
Hub.Flags = {}
Hub.ThemeIndex = 1
Hub.Animations = true
Hub.WindowTrans = 0
Hub.UIObjects = {}

-- 18 уникальных тем
Hub.Themes = {
    {Name="Divine Gold & Blue", Bg1=Color3.fromRGB(12,22,48), Bg2=Color3.fromRGB(25,55,110), Accent=Color3.fromRGB(255,200,50), Accent2=Color3.fromRGB(60,160,255), Text=Color3.fromRGB(245,250,255), Stroke=Color3.fromRGB(255,210,80)},
    {Name="Midnight Cyan", Bg1=Color3.fromRGB(8,15,25), Bg2=Color3.fromRGB(15,45,65), Accent=Color3.fromRGB(0,240,255), Accent2=Color3.fromRGB(0,140,255), Text=Color3.fromRGB(230,250,255), Stroke=Color3.fromRGB(0,220,255)},
    {Name="Cyberpunk Neon", Bg1=Color3.fromRGB(20,5,35), Bg2=Color3.fromRGB(60,10,80), Accent=Color3.fromRGB(255,0,180), Accent2=Color3.fromRGB(0,255,220), Text=Color3.fromRGB(255,240,255), Stroke=Color3.fromRGB(255,0,200)},
    {Name="Crimson Blood", Bg1=Color3.fromRGB(18,5,5), Bg2=Color3.fromRGB(55,10,10), Accent=Color3.fromRGB(255,40,40), Accent2=Color3.fromRGB(255,120,80), Text=Color3.fromRGB(255,235,235), Stroke=Color3.fromRGB(255,60,60)},
    {Name="Aurora Borealis", Bg1=Color3.fromRGB(5,20,22), Bg2=Color3.fromRGB(15,55,50), Accent=Color3.fromRGB(50,255,170), Accent2=Color3.fromRGB(170,80,255), Text=Color3.fromRGB(235,255,245), Stroke=Color3.fromRGB(60,255,180)},
    {Name="Sunset Vibe", Bg1=Color3.fromRGB(25,10,35), Bg2=Color3.fromRGB(85,25,55), Accent=Color3.fromRGB(255,115,60), Accent2=Color3.fromRGB(255,60,150), Text=Color3.fromRGB(255,245,235), Stroke=Color3.fromRGB(255,130,70)},
    {Name="Emerald Matrix", Bg1=Color3.fromRGB(5,18,8), Bg2=Color3.fromRGB(10,45,20), Accent=Color3.fromRGB(50,255,80), Accent2=Color3.fromRGB(180,255,50), Text=Color3.fromRGB(235,255,235), Stroke=Color3.fromRGB(60,255,100)},
    {Name="Ice Frost", Bg1=Color3.fromRGB(12,22,38), Bg2=Color3.fromRGB(30,65,105), Accent=Color3.fromRGB(170,235,255), Accent2=Color3.fromRGB(90,160,255), Text=Color3.fromRGB(245,252,255), Stroke=Color3.fromRGB(200,240,255)},
    {Name="Sakura Dream", Bg1=Color3.fromRGB(28,12,24), Bg2=Color3.fromRGB(70,25,55), Accent=Color3.fromRGB(255,140,200), Accent2=Color3.fromRGB(255,190,230), Text=Color3.fromRGB(255,240,248), Stroke=Color3.fromRGB(255,150,210)},
    {Name="Toxic Acid", Bg1=Color3.fromRGB(15,18,8), Bg2=Color3.fromRGB(40,50,12), Accent=Color3.fromRGB(210,255,0), Accent2=Color3.fromRGB(0,255,120), Text=Color3.fromRGB(250,255,225), Stroke=Color3.fromRGB(220,255,40)},
    {Name="Royal Amethyst", Bg1=Color3.fromRGB(16,8,32), Bg2=Color3.fromRGB(45,20,85), Accent=Color3.fromRGB(165,70,255), Accent2=Color3.fromRGB(235,120,255), Text=Color3.fromRGB(248,240,255), Stroke=Color3.fromRGB(180,90,255)},
    {Name="Ocean Abyss", Bg1=Color3.fromRGB(5,18,28), Bg2=Color3.fromRGB(10,50,75), Accent=Color3.fromRGB(0,210,220), Accent2=Color3.fromRGB(0,120,255), Text=Color3.fromRGB(235,250,255), Stroke=Color3.fromRGB(0,220,240)},
    {Name="Lava Inferno", Bg1=Color3.fromRGB(22,8,4), Bg2=Color3.fromRGB(70,20,8), Accent=Color3.fromRGB(255,90,0), Accent2=Color3.fromRGB(255,200,0), Text=Color3.fromRGB(255,242,230), Stroke=Color3.fromRGB(255,110,20)},
    {Name="Cotton Candy", Bg1=Color3.fromRGB(25,18,40), Bg2=Color3.fromRGB(65,40,95), Accent=Color3.fromRGB(255,150,220), Accent2=Color3.fromRGB(130,200,255), Text=Color3.fromRGB(255,248,255), Stroke=Color3.fromRGB(255,170,230)},
    {Name="Monochrome Pro", Bg1=Color3.fromRGB(10,10,12), Bg2=Color3.fromRGB(32,32,36), Accent=Color3.fromRGB(240,240,245), Accent2=Color3.fromRGB(160,160,175), Text=Color3.fromRGB(255,255,255), Stroke=Color3.fromRGB(220,220,230)},
    {Name="Copper Bronze", Bg1=Color3.fromRGB(18,12,8), Bg2=Color3.fromRGB(52,32,16), Accent=Color3.fromRGB(230,145,70), Accent2=Color3.fromRGB(255,200,120), Text=Color3.fromRGB(255,245,235), Stroke=Color3.fromRGB(230,150,80)},
    {Name="Void Nebula", Bg1=Color3.fromRGB(8,4,18), Bg2=Color3.fromRGB(25,10,55), Accent=Color3.fromRGB(255,50,220), Accent2=Color3.fromRGB(80,160,255), Text=Color3.fromRGB(248,240,255), Stroke=Color3.fromRGB(240,70,230)},
    {Name="Jungle Emerald", Bg1=Color3.fromRGB(6,20,14), Bg2=Color3.fromRGB(15,55,35), Accent=Color3.fromRGB(255,215,60), Accent2=Color3.fromRGB(40,220,140), Text=Color3.fromRGB(242,255,245), Stroke=Color3.fromRGB(255,220,80)},
}

local function New(class, props, children)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do obj[k] = v end
    for _, c in ipairs(children or {}) do c.Parent = obj end
    return obj
end

local ScreenGui = New("ScreenGui", {
    Name = "AuraSpeedHub",
    Parent = ParentGui,
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    IgnoreGuiInset = true
})

local MainScale = New("UIScale", {Scale = 1, Parent = ScreenGui})

-- Плавающий кружок при сворачивании
local Orb = New("TextButton", {
    Name = "MinimizedOrb",
    Parent = ScreenGui,
    Size = UDim2.new(0, 52, 0, 52),
    Position = UDim2.new(0, 70, 0, 120),
    BackgroundColor3 = Color3.fromRGB(20, 45, 95),
    Text = "⚡",
    TextScaled = true,
    Font = Enum.Font.GothamBlack,
    TextColor3 = Color3.fromRGB(255, 210, 60),
    AutoButtonColor = false,
    Visible = false,
    ZIndex = 50
}, {
    New("UICorner", {CornerRadius = UDim.new(1, 0)}),
    New("UIGradient", {Rotation = 45, Color = ColorSequence.new(Color3.fromRGB(40,110,255), Color3.fromRGB(255,200,50))}),
    New("UIStroke", {Thickness = 2.5, Color = Color3.fromRGB(255,210,80), Transparency = 0.1}),
    New("TextLabel", {
        Name = "Badge",
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(1, -8, 0, -4),
        BackgroundColor3 = Color3.fromRGB(255, 190, 40),
        Text = "★",
        TextColor3 = Color3.fromRGB(20,20,30),
        TextScaled = true,
        ZIndex = 51
    }, {New("UICorner", {CornerRadius = UDim.new(1, 0)})})
})

-- Окно
local Window = New("Frame", {
    Name = "Window",
    Parent = ScreenGui,
    Size = UDim2.new(0, 430, 0, 305),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(12, 22, 48),
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Visible = true,
    ZIndex = 10
}, {
    New("UICorner", {CornerRadius = UDim.new(0, 16)}),
    New("UIGradient", {Name = "BgGrad", Rotation = 135, Color = ColorSequence.new(Color3.fromRGB(12,22,48), Color3.fromRGB(25,55,110))}),
    New("UIStroke", {Name="MainStroke", Thickness = 2, Color = Color3.fromRGB(255,200,50), Transparency = 0.15})
})

local Glow = New("ImageLabel", {
    Parent = Window,
    Size = UDim2.new(1.15, 0, 1.15, 0),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundTransparency = 1,
    Image = "rbxassetid://5028857084",
    ImageColor3 = Color3.fromRGB(60, 150, 255),
    ImageTransparency = 0.82,
    ZIndex = 0
})

local TopBar = New("Frame", {
    Name = "TopBar",
    Parent = Window,
    Size = UDim2.new(1, 0, 0, 42),
    BackgroundTransparency = 1,
    ZIndex = 12
})

New("TextLabel", {
    Parent = TopBar,
    Size = UDim2.new(0, 190, 1, 0),
    Position = UDim2.new(0, 14, 0, 0),
    BackgroundTransparency = 1,
    Text = "⚡ AURA SPEED HUB",
    Font = Enum.Font.GothamBlack,
    TextSize = 14,
    TextColor3 = Color3.fromRGB(255, 220, 90),
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 13
})

local MinBtn = New("TextButton", {
    Parent = TopBar,
    Size = UDim2.new(0, 28, 0, 28),
    Position = UDim2.new(1, -38, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(255, 70, 90),
    Text = "—",
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextColor3 = Color3.fromRGB(255,255,255),
    ZIndex = 14
}, {New("UICorner", {CornerRadius = UDim.new(0, 8)})})

local TabBar = New("Frame", {
    Parent = Window,
    Size = UDim2.new(1, -20, 0, 34),
    Position = UDim2.new(0, 10, 0, 44),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 0.55,
    ZIndex = 12
}, {
    New("UICorner", {CornerRadius = UDim.new(0, 10)}),
    New("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    })
})

local Pages = New("Frame", {
    Parent = Window,
    Size = UDim2.new(1, -20, 1, -86),
    Position = UDim2.new(0, 10, 0, 82),
    BackgroundTransparency = 1,
    ZIndex = 11
})

Hub.Window = Window
Hub.Orb = Orb
Hub.Pages = Pages
Hub.TabBar = TabBar
Hub.ScreenGui = ScreenGui

function Hub.Tween(obj, time, props, style, dir)
    if not Hub.Animations then time = 0 end
    local t = TweenService:Create(obj, TweenInfo.new(time or 0.22, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

function Hub.MakePage(name)
    local p = New("ScrollingFrame", {
        Name = name,
        Parent = Pages,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
        ZIndex = 11
    }, {
        New("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}),
        New("UIPadding", {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 14),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 4)
        })
    })
    Hub.UIObjects[#Hub.UIObjects+1] = p
    return p
end

function Hub.MakeSection(parent, title)
    local f = New("Frame", {
        Parent = parent,
        Size = UDim2.new(1, -6, 0, 24),
        BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren()
    })
    New("TextLabel", {
        Parent = f, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        Text = "✦ " .. title, Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = Color3.fromRGB(255, 215, 80), TextXAlignment = Enum.TextXAlignment.Left
    })
    return f
end

function Hub.MakeButton(parent, text, callback)
    local b = New("TextButton", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 32),
        BackgroundColor3 = Color3.fromRGB(30, 65, 130),
        Text = text, Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = Color3.fromRGB(255,255,255), AutoButtonColor = false,
        LayoutOrder = #parent:GetChildren()
    }, {
        New("UICorner", {CornerRadius = UDim.new(0, 8)}),
        New("UIGradient", {Rotation=0, Color=ColorSequence.new(Color3.fromRGB(35,80,170), Color3.fromRGB(20,45,100))}),
        New("UIStroke", {Thickness=1, Color=Color3.fromRGB(255,200,50), Transparency=0.35})
    })
    b.MouseButton1Click:Connect(function()
        Hub.Tween(b, 0.07, {Size = UDim2.new(0.97, -6, 0, 30)}, Enum.EasingStyle.Back)
        task.delay(0.09, function() Hub.Tween(b, 0.14, {Size = UDim2.new(1, -6, 0, 32)}) end)
        if callback then pcall(callback) end
    end)
    Hub.UIObjects[#Hub.UIObjects+1] = b
    return b
end

function Hub.MakeToggle(parent, text, default, callback)
    local row = New("Frame", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 32),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.55,
        LayoutOrder = #parent:GetChildren()
    }, {
        New("UICorner", {CornerRadius = UDim.new(0, 8)}),
        New("UIStroke", {Thickness=1, Color=Color3.fromRGB(255,210,80), Transparency=0.75})
    })
    New("TextLabel", {
        Parent = row, Size = UDim2.new(1, -58, 1, 0), Position = UDim2.new(0, 10, 0, 0),
        BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamMedium, TextSize = 12,
        TextColor3 = Color3.fromRGB(235,245,255), TextXAlignment = Enum.TextXAlignment.Left
    })
    local sw = New("Frame", {
        Parent = row, Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, -48, 0.5, -10),
        BackgroundColor3 = Color3.fromRGB(50,60,80)
    }, {New("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local knob = New("Frame", {
        Parent = sw, Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = Color3.fromRGB(255,255,255)
    }, {New("UICorner", {CornerRadius = UDim.new(1, 0)})})

    local state = default or false
    local function update()
        Hub.Tween(sw, 0.16, {BackgroundColor3 = state and Color3.fromRGB(45,160,255) or Color3.fromRGB(50,60,80)})
        Hub.Tween(knob, 0.16, {Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)})
    end
    local btn = New("TextButton", {Parent=row, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text=""})
    btn.MouseButton1Click:Connect(function()
        state = not state
        update()
        if callback then pcall(callback, state) end
    end)
    update()
    Hub.UIObjects[#Hub.UIObjects+1] = row
    return {Row=row, Toggle=sw}
end

function Hub.MakeSlider(parent, text, min, max, default, callback)
    local row = New("Frame", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 44),
        BackgroundColor3 = Color3.fromRGB(0,0,0), BackgroundTransparency = 0.55,
        LayoutOrder = #parent:GetChildren()
    }, {
        New("UICorner", {CornerRadius = UDim.new(0, 8)}),
        New("UIStroke", {Thickness=1, Color=Color3.fromRGB(80,170,255), Transparency=0.75})
    })
    local lbl = New("TextLabel", {
        Parent = row, Size = UDim2.new(1, -20, 0, 18), Position = UDim2.new(0, 10, 0, 3),
        BackgroundTransparency = 1, Text = text .. ": " .. tostring(default),
        Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = Color3.fromRGB(235,245,255),
        TextXAlignment = Enum.TextXAlignment.Left
    })
    local bar = New("Frame", {
        Parent = row, Size = UDim2.new(1, -20, 0, 8), Position = UDim2.new(0, 10, 0, 26),
        BackgroundColor3 = Color3.fromRGB(35,45,65), BorderSizePixel = 0
    }, {New("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local fill = New("Frame", {
        Parent = bar, Size = UDim2.new((default-min)/(max-min), 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255,200,50), BorderSizePixel = 0
    }, {
        New("UICorner", {CornerRadius = UDim.new(1, 0)}),
        New("UIGradient", {Color = ColorSequence.new(Color3.fromRGB(50,150,255), Color3.fromRGB(255,210,60))})
    })
    local val = default
    local dragging = false
    local function setFromX(x)
        local pos = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        val = math.floor(min + (max - min) * pos + 0.5)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        lbl.Text = text .. ": " .. tostring(val)
        if callback then pcall(callback, val) end
    end
    bar.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(inp.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            setFromX(inp.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    Hub.UIObjects[#Hub.UIObjects+1] = row
    return row
end

local function MakeDraggable(frame, dragArea)
    local dragging, dragStart, startPos = false, nil, nil
    dragArea.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

MakeDraggable(Window, TopBar)
MakeDraggable(Orb, Orb)

local function SetMinimized(min)
    if min then
        Hub.Tween(Window, 0.22, {Size = UDim2.new(0, 60, 0, 40), BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.delay(0.2, function()
            Window.Visible = false
            Orb.Visible = true
            Orb.Size = UDim2.new(0, 16, 0, 16)
            Hub.Tween(Orb, 0.25, {Size = UDim2.new(0, 52, 0, 52)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end)
    else
        Orb.Visible = false
        Window.Visible = true
        Window.Size = UDim2.new(0, 80, 0, 50)
        Hub.Tween(Window, 0.28, {Size = UDim2.new(0, 430, 0, 305), BackgroundTransparency = Hub.WindowTrans or 0}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end
end
Hub.SetMinimized = SetMinimized
MinBtn.MouseButton1Click:Connect(function() SetMinimized(true) end)
Orb.MouseButton1Click:Connect(function() SetMinimized(false) end)
-- ================= [ ЧАСТЬ 2: MAIN + ФУНКЦИИ ] =================
local MainPage = Hub.MakePage("Main")
Hub.MainPage = MainPage

Hub.State = {
    SpeedEnabled = false,
    SpeedValue = 120,
    JumpEnabled = false,
    JumpValue = 150,
    FlyEnabled = false,
    FlySpeed = 65,
    GodMode = false,
    Noclip = false,
    AutoTreadmill = false,
    AntiAfk = true,
    PlusOneBtn = false,
    EscPlusOne = true
}

local function GetChar() return LP.Character end
local function GetHum() local c = GetChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function GetHRP() local c = GetChar(); return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso")) end

-- Полёт
local flyBV, flyBG, flyUp, flyDown, lastFlyHrp = nil, nil, false, false, nil

local FlyControls = New("Frame", {
    Parent = Hub.ScreenGui,
    Size = UDim2.new(0, 62, 0, 130),
    Position = UDim2.new(0, 16, 0.5, -65),
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 40
}, {
    New("UIListLayout", {Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center})
})

local UpBtn = New("TextButton", {
    Parent = FlyControls, Size = UDim2.new(1,0,0,36), BackgroundColor3 = Color3.fromRGB(40,110,255),
    Text = "▲ UP", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.fromRGB(255,255,255)
}, {New("UICorner", {CornerRadius = UDim.new(0, 8)})})

local DnBtn = New("TextButton", {
    Parent = FlyControls, Size = UDim2.new(1,0,0,36), BackgroundColor3 = Color3.fromRGB(255,170,40),
    Text = "▼ DN", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.fromRGB(20,20,20)
}, {New("UICorner", {CornerRadius = UDim.new(0, 8)})})

UpBtn.MouseButton1Down:Connect(function() flyUp = true end)
UpBtn.MouseButton1Up:Connect(function() flyUp = false end)
DnBtn.MouseButton1Down:Connect(function() flyDown = true end)
DnBtn.MouseButton1Up:Connect(function() flyDown = false end)

function Hub.SetupFly(on)
    Hub.State.FlyEnabled = on
    local hrp = GetHRP()
    if on and hrp then
        if flyBV then flyBV:Destroy() end
        if flyBG then flyBG:Destroy() end
        flyBV = Instance.new("BodyVelocity", hrp)
        flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyBV.Velocity = Vector3.zero
        flyBG = Instance.new("BodyGyro", hrp)
        flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        flyBG.P = 1e4
        lastFlyHrp = hrp
    else
        if flyBV then flyBV:Destroy() end
        if flyBG then flyBG:Destroy() end
        flyBV, flyBG, lastFlyHrp = nil, nil, nil
    end
end

-- Клик по игровым кнопкам (Беговая дорожка, +скорость, чекбокс кастомной скорости)
function Hub.ClickGameButtons(onlyTreadmill)
    local count = 0
    for _, obj in ipairs(ParentGui:GetDescendants()) do
        if obj:IsA("TextButton") or obj:IsA("ImageButton") then
            if not obj:IsDescendantOf(Hub.ScreenGui) and obj.Active and obj.Visible then
                local txt = ((obj:IsA("TextButton") and obj.Text) or "") .. " " .. obj.Name
                local low = txt:lower()
                local match = false
                if onlyTreadmill then
                    match = low:find("беговая") or low:find("treadmill")
                else
                    match = low:find("беговая") or low:find("treadmill") or low:find("+150") or low:find("+1 млн") or low:find("+10 млн") or low:find("пользовательск")
                end
                if match then
                    pcall(function()
                        if firetouchinterest then
                            firetouchinterest(obj, 0)
                            task.wait(0.03)
                            firetouchinterest(obj, 1)
                        end
                        obj:Activated()
                    end)
                    count += 1
                end
            end
        end
    end
    -- Также жмём ProximityPrompt и ClickDetector в Workspace
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") then
            local n = (obj.ObjectText .. " " .. obj.ActionText .. " " .. obj.Name):lower()
            if (not onlyTreadmill and (n:find("speed") or n:find("скорост") or n:find("treadmill") or n:find("беговая"))) or onlyTreadmill then
                pcall(function()
                    if fireproximityprompt then fireproximityprompt(obj) end
                end)
                count += 1
            end
        elseif obj:IsA("ClickDetector") then
            pcall(function()
                if fireclickdetector then fireclickdetector(obj) end
            end)
        end
    end
    return count
end

Hub.MakeSection(MainPage, "Движение и Скорость")

Hub.MakeToggle(MainPage, "Кастомная скорость", false, function(v)
    Hub.State.SpeedEnabled = v
    local hum = GetHum()
    if hum then hum.WalkSpeed = v and Hub.State.SpeedValue or 16 end
end)

Hub.MakeSlider(MainPage, "Скорость (WalkSpeed)", 20, 1500, 120, function(v)
    Hub.State.SpeedValue = v
    if Hub.State.SpeedEnabled then
        local hum = GetHum()
        if hum then hum.WalkSpeed = v end
    end
end)

Hub.MakeToggle(MainPage, "Кастомный прыжок", false, function(v)
    Hub.State.JumpEnabled = v
end)

Hub.MakeSlider(MainPage, "Сила прыжка (JumpPower)", 50, 1000, 150, function(v)
    Hub.State.JumpValue = v
end)

Hub.MakeToggle(MainPage, "Полёт (Fly) + Кнопки UP/DN", false, function(v)
    Hub.SetupFly(v)
    FlyControls.Visible = v
end)

Hub.MakeSlider(MainPage, "Скорость полёта", 20, 300, 65, function(v)
    Hub.State.FlySpeed = v
end)

Hub.MakeToggle(MainPage, "Бессмертие (GodMode)", false, function(v)
    Hub.State.GodMode = v
end)

Hub.MakeToggle(MainPage, "Noclip (проход сквозь стены)", false, function(v)
    Hub.State.Noclip = v
    local char = GetChar()
    if char then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = not v end
        end
    end
end)

Hub.MakeSection(MainPage, "Беговые дорожки и +1 Speed")

Hub.MakeButton(MainPage, "🏃 Активировать беговые дорожки и кнопки скорости", function()
    local c = Hub.ClickGameButtons(false)
    if Hub.Notify then Hub.Notify("Нажато кнопок/промптов: " .. tostring(c)) end
end)

Hub.MakeToggle(MainPage, "Авто-фарм кнопок скорости/дорожек", false, function(v)
    Hub.State.AutoTreadmill = v
end)

Hub.MakeToggle(MainPage, "Кнопка +1 SPEED на экране", false, function(v)
    Hub.State.PlusOneBtn = v
    if Hub.PlusBtn then Hub.PlusBtn.Visible = v end
end)

Hub.MakeToggle(MainPage, "Escape = +1 Скорость (ПК)", true, function(v)
    Hub.State.EscPlusOne = v
end)

UserInputService.InputBegan:Connect(function(inp, gp)
    if gp then return end
    if inp.KeyCode == Enum.KeyCode.Escape and Hub.State.EscPlusOne then
        Hub.State.SpeedEnabled = true
        Hub.State.SpeedValue += 1
        local hum = GetHum()
        if hum then hum.WalkSpeed = Hub.State.SpeedValue end
    end
end)

Hub.MakeButton(MainPage, "🔄 Респавн персонажа (Reset)", function()
    local hum = GetHum()
    if hum then hum.Health = 0 end
end)
-- ================= [ ЧАСТЬ 3: VISUALS + АУРА ] =================
local VisPage = Hub.MakePage("Visuals")
Hub.VisPage = VisPage

Hub.AuraCfg = {
    Enabled = true,
    PrimaryColor = Color3.fromRGB(255, 205, 45),   -- Золото
    SecondaryColor = Color3.fromRGB(55, 160, 255), -- Синий
    Size = 2.2,
    Density = 45,
    LightRange = 18,
    TrailEnabled = true
}

Hub.Vis = {
    Fullbright = false,
    Bloom = true,
    AuraOtherPlayers = false,
    WorldDust = false
}

local function BuildAuraOnCharacter(char)
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
    if not hrp then return end

    -- Чистим старые элементы ауры
    local oldFolder = char:FindFirstChild("AuraSpeedVFX")
    if oldFolder then oldFolder:Destroy() end
    for _, obj in ipairs(hrp:GetChildren()) do
        if obj.Name == "AuraAtt" or obj.Name == "AuraLight" or obj.Name == "AuraTrail" then
            obj:Destroy()
        end
    end
    if not Hub.AuraCfg.Enabled then return end

    local folder = Instance.new("Folder")
    folder.Name = "AuraSpeedVFX"
    folder.Parent = char

    local hl = Instance.new("Highlight")
    hl.Name = "AuraHighlight"
    hl.Parent = folder
    hl.FillTransparency = 0.72
    hl.FillColor = Hub.AuraCfg.SecondaryColor
    hl.OutlineColor = Hub.AuraCfg.PrimaryColor
    hl.OutlineSize = 2
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    local light = Instance.new("PointLight")
    light.Name = "AuraLight"
    light.Parent = hrp
    light.Color = Hub.AuraCfg.PrimaryColor:Lerp(Hub.AuraCfg.SecondaryColor, 0.5)
    light.Range = Hub.AuraCfg.LightRange
    light.Brightness = 3.5
    light.Shadows = false

    local att = Instance.new("Attachment")
    att.Name = "AuraAtt"
    att.Parent = hrp

    local pGold = Instance.new("ParticleEmitter", att)
    pGold.Name = "GoldParticles"
    pGold.Color = ColorSequence.new(Hub.AuraCfg.PrimaryColor)
    pGold.LightEmission = 1
    pGold.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2 * Hub.AuraCfg.Size),
        NumberSequenceKeypoint.new(0.5, 0.85 * Hub.AuraCfg.Size),
        NumberSequenceKeypoint.new(1, 0)
    })
    pGold.Rate = Hub.AuraCfg.Density
    pGold.Lifetime = NumberRange.new(0.5, 1.1)
    pGold.Speed = NumberRange.new(3, 9)
    pGold.SpreadAngle = Vector2.new(180, 180)
    pGold.Texture = "rbxassetid://243660364"
    pGold.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(1, 1)
    })

    local pBlue = Instance.new("ParticleEmitter", att)
    pBlue.Name = "BlueParticles"
    pBlue.Color = ColorSequence.new(Hub.AuraCfg.SecondaryColor)
    pBlue.LightEmission = 1
    pBlue.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.25 * Hub.AuraCfg.Size),
        NumberSequenceKeypoint.new(0.6, 0.9 * Hub.AuraCfg.Size),
        NumberSequenceKeypoint.new(1, 0)
    })
    pBlue.Rate = Hub.AuraCfg.Density
    pBlue.Lifetime = NumberRange.new(0.6, 1.3)
    pBlue.Speed = NumberRange.new(2, 7)
    pBlue.SpreadAngle = Vector2.new(180, 180)
    pBlue.Texture = "rbxassetid://243660364"
    pBlue.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.25),
        NumberSequenceKeypoint.new(1, 1)
    })

    if Hub.AuraCfg.TrailEnabled then
        local a0 = Instance.new("Attachment", hrp); a0.Position = Vector3.new(0, 0.7, 0)
        local a1 = Instance.new("Attachment", hrp); a1.Position = Vector3.new(0, -0.7, 0)
        local tr = Instance.new("Trail", hrp)
        tr.Name = "AuraTrail"
        tr.Attachment0 = a0
        tr.Attachment1 = a1
        tr.Lifetime = 0.45
        tr.LightEmission = 1
        tr.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Hub.AuraCfg.PrimaryColor),
            ColorSequenceKeypoint.new(1, Hub.AuraCfg.SecondaryColor)
        })
        tr.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(1, 1)
        })
    end
end

function Hub.RefreshAura()
    local char = GetChar()
    if char then BuildAuraOnCharacter(char) end
    if Hub.Vis.AuraOtherPlayers then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                BuildAuraOnCharacter(plr.Character)
            end
        end
    end
end

Hub.MakeSection(VisPage, "Сине-Золотое Свечение (как на скрине)")

Hub.MakeToggle(VisPage, "Включить ауру (Синяя + Золотая)", true, function(v)
    Hub.AuraCfg.Enabled = v
    Hub.RefreshAura()
end)

local ColorPresets = {
    {"Золото + Синий (Скрин)", Color3.fromRGB(255,205,45), Color3.fromRGB(55,160,255)},
    {"Неон Розовый + Циан", Color3.fromRGB(255,50,200), Color3.fromRGB(0,245,255)},
    {"Огонь + Багровый", Color3.fromRGB(255,180,0), Color3.fromRGB(255,40,20)},
    {"Изумруд + Бирюза", Color3.fromRGB(70,255,120), Color3.fromRGB(0,200,220)},
    {"Фиолет + Магента", Color3.fromRGB(180,80,255), Color3.fromRGB(255,60,180)},
    {"Белый + Голубой", Color3.fromRGB(255,255,255), Color3.fromRGB(90,180,255)},
}
for _, cp in ipairs(ColorPresets) do
    Hub.MakeButton(VisPage, "🎨 Пресет: " .. cp[1], function()
        Hub.AuraCfg.PrimaryColor = cp[2]
        Hub.AuraCfg.SecondaryColor = cp[3]
        Hub.RefreshAura()
        if Hub.Notify then Hub.Notify("Цвет ауры: " .. cp[1]) end
    end)
end

-- RGB Основной (золотой)
Hub.MakeSlider(VisPage, "Основной цвет (Золото) R", 0, 255, 255, function(v)
    local c = Hub.AuraCfg.PrimaryColor
    Hub.AuraCfg.PrimaryColor = Color3.fromRGB(v, math.floor(c.G*255), math.floor(c.B*255))
    Hub.RefreshAura()
end)
Hub.MakeSlider(VisPage, "Основной цвет (Золото) G", 0, 255, 205, function(v)
    local c = Hub.AuraCfg.PrimaryColor
    Hub.AuraCfg.PrimaryColor = Color3.fromRGB(math.floor(c.R*255), v, math.floor(c.B*255))
    Hub.RefreshAura()
end)
Hub.MakeSlider(VisPage, "Основной цвет (Золото) B", 0, 255, 45, function(v)
    local c = Hub.AuraCfg.PrimaryColor
    Hub.AuraCfg.PrimaryColor = Color3.fromRGB(math.floor(c.R*255), math.floor(c.G*255), v)
    Hub.RefreshAura()
end)

-- RGB Второй (синий)
Hub.MakeSlider(VisPage, "Второй цвет (Синий) R", 0, 255, 55, function(v)
    local c = Hub.AuraCfg.SecondaryColor
    Hub.AuraCfg.SecondaryColor = Color3.fromRGB(v, math.floor(c.G*255), math.floor(c.B*255))
    Hub.RefreshAura()
end)
Hub.MakeSlider(VisPage, "Второй цвет (Синий) G", 0, 255, 160, function(v)
    local c = Hub.AuraCfg.SecondaryColor
    Hub.AuraCfg.SecondaryColor = Color3.fromRGB(math.floor(c.R*255), v, math.floor(c.B*255))
    Hub.RefreshAura()
end)
Hub.MakeSlider(VisPage, "Второй цвет (Синий) B", 0, 255, 255, function(v)
    local c = Hub.AuraCfg.SecondaryColor
    Hub.AuraCfg.SecondaryColor = Color3.fromRGB(math.floor(c.R*255), math.floor(c.G*255), v)
    Hub.RefreshAura()
end)

Hub.MakeSlider(VisPage, "Размер частиц / ауры", 0.5, 5, 2.2, function(v)
    Hub.AuraCfg.Size = v
    Hub.RefreshAura()
end)

Hub.MakeSlider(VisPage, "Плотность частиц", 10, 150, 45, function(v)
    Hub.AuraCfg.Density = v
    Hub.RefreshAura()
end)

Hub.MakeSlider(VisPage, "Радиус свечения (Light)", 5, 45, 18, function(v)
    Hub.AuraCfg.LightRange = v
    Hub.RefreshAura()
end)

Hub.MakeToggle(VisPage, "Шлейф (Trail) золото-синий", true, function(v)
    Hub.AuraCfg.TrailEnabled = v
    Hub.RefreshAura()
end)

Hub.MakeSection(VisPage, "Освещение, Небо и Эффекты мира")

Hub.MakeToggle(VisPage, "Fullbright (яркий мир)", false, function(v)
    Hub.Vis.Fullbright = v
    if v then
        Lighting.Ambient = Color3.fromRGB(255,255,255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255,255,255)
        Lighting.Brightness = 2
    else
        Lighting.Ambient = Color3.fromRGB(70,70,70)
        Lighting.OutdoorAmbient = Color3.fromRGB(128,128,128)
        Lighting.Brightness = 1
    end
end)

local bloom = Instance.new("BloomEffect", Lighting)
bloom.Intensity = 1.2
bloom.Size = 24
bloom.Threshold = 0.85
bloom.Enabled = true

local cc = Instance.new("ColorCorrectionEffect", Lighting)
cc.Saturation = 0.25
cc.Contrast = 0.15

Hub.MakeToggle(VisPage, "Bloom / Неоновое свечение мира", true, function(v)
    bloom.Enabled = v
end)

Hub.MakeToggle(VisPage, "Аура на других игроках", false, function(v)
    Hub.Vis.AuraOtherPlayers = v
    Hub.RefreshAura()
end)

Hub.MakeToggle(VisPage, "Сине-золотая пыль вокруг", false, function(v)
    Hub.Vis.WorldDust = v
    local cam = Workspace.CurrentCamera
    local old = cam:FindFirstChild("HubWorldDustAtt")
    if old then old:Destroy() end
    if v then
        local att = Instance.new("Attachment", cam)
        att.Name = "HubWorldDustAtt"
        local p = Instance.new("ParticleEmitter", att)
        p.Rate = 35
        p.Lifetime = NumberRange.new(1.5, 3)
        p.Speed = NumberRange.new(1, 3)
        p.Size = NumberSequence.new(0.25)
        p.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255,205,45)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(60,160,255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255,255,255))
        })
        p.LightEmission = 1
        p.Texture = "rbxassetid://243660364"
    end
end)
-- ================= [ ЧАСТЬ 4: THEME + SETTINGS + LOOP ] =================
local ThemePage = Hub.MakePage("Theme")
local SettingsPage = Hub.MakePage("Settings")

function Hub.ApplyTheme(idx)
    Hub.ThemeIndex = idx
    local th = Hub.Themes[idx]
    local bgGrad = Window:FindFirstChild("BgGrad")
    if bgGrad then bgGrad.Color = ColorSequence.new(th.Bg1, th.Bg2) end
    local stroke = Window:FindFirstChild("MainStroke")
    if stroke then stroke.Color = th.Stroke end
    Glow.ImageColor3 = th.Accent2
    Orb.BackgroundColor3 = th.Bg2
    Orb.TextColor3 = th.Accent
    Orb.UIStroke.Color = th.Stroke
    local orbGrad = Orb:FindFirstChildOfClass("UIGradient")
    if orbGrad then orbGrad.Color = ColorSequence.new(th.Accent2, th.Accent) end

    for _, obj in ipairs(Hub.UIObjects) do
        if obj:IsA("Frame") or obj:IsA("TextButton") then
            local g = obj:FindFirstChildOfClass("UIGradient")
            if g and obj ~= Orb and obj.BackgroundTransparency < 0.9 and obj:FindFirstChildOfClass("UIStroke") then
                g.Color = ColorSequence.new(th.Bg2, th.Bg1)
            end
            local st = obj:FindFirstChildOfClass("UIStroke")
            if st then st.Color = th.Stroke end
        end
    end
end

Hub.MakeSection(ThemePage, "18 Уникальных тем с анимацией градиента")
for i, th in ipairs(Hub.Themes) do
    local card = New("TextButton", {
        Parent = ThemePage,
        Size = UDim2.new(1, -6, 0, 34),
        BackgroundColor3 = th.Bg2,
        Text = "  " .. i .. ". " .. th.Name,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = th.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
        LayoutOrder = i + 50
    }, {
        New("UICorner", {CornerRadius = UDim.new(0, 8)}),
        New("UIGradient", {Rotation=45, Color = ColorSequence.new(th.Bg1, th.Bg2)}),
        New("UIStroke", {Thickness=1.5, Color = th.Accent})
    })
    New("Frame", {
        Parent = card, Size = UDim2.new(0, 26, 0, 14), Position = UDim2.new(1, -66, 0.5, -7),
        BackgroundColor3 = th.Accent, BorderSizePixel = 0
    }, {New("UICorner", {CornerRadius = UDim.new(1, 0)})})
    New("Frame", {
        Parent = card, Size = UDim2.new(0, 26, 0, 14), Position = UDim2.new(1, -36, 0.5, -7),
        BackgroundColor3 = th.Accent2, BorderSizePixel = 0
    }, {New("UICorner", {CornerRadius = UDim.new(1, 0)})})

    card.MouseButton1Click:Connect(function()
        Hub.ApplyTheme(i)
        if Hub.Notify then Hub.Notify("Тема: " .. th.Name) end
    end)
    Hub.UIObjects[#Hub.UIObjects+1] = card
end

Hub.MakeSection(SettingsPage, "Настройки интерфейса и меню")

Hub.MakeSlider(SettingsPage, "Масштаб меню (UI Scale %)", 70, 130, 100, function(v)
    MainScale.Scale = v / 100
end)

Hub.MakeSlider(SettingsPage, "Прозрачность фона меню (%)", 0, 50, 0, function(v)
    Hub.WindowTrans = v / 100
    Window.BackgroundTransparency = Hub.WindowTrans
end)

Hub.MakeSlider(SettingsPage, "Размер плавающего кружка", 36, 80, 52, function(v)
    Orb.Size = UDim2.new(0, v, 0, v)
end)

Hub.MakeToggle(SettingsPage, "Плавные анимации (вкл/выкл)", true, function(v)
    Hub.Animations = v
end)

Hub.MakeToggle(SettingsPage, "Anti-AFK (защита от кика)", true, function(v)
    Hub.State.AntiAfk = v
end)

Hub.MakeButton(SettingsPage, "🗑 Удалить / Выгрузить скрипт", function()
    ScreenGui:Destroy()
end)

-- Экранная кнопка +1 SPEED
Hub.PlusBtn = New("TextButton", {
    Parent = Hub.ScreenGui,
    Size = UDim2.new(0, 74, 0, 74),
    Position = UDim2.new(1, -94, 0.5, 40),
    BackgroundColor3 = Color3.fromRGB(255, 195, 40),
    Text = "+1\nSPEED",
    Font = Enum.Font.GothamBlack,
    TextSize = 14,
    TextColor3 = Color3.fromRGB(15, 25, 45),
    Visible = false,
    ZIndex = 45
}, {
    New("UICorner", {CornerRadius = UDim.new(1, 0)}),
    New("UIStroke", {Thickness=2, Color=Color3.fromRGB(50,160,255)})
})
Hub.PlusBtn.MouseButton1Click:Connect(function()
    Hub.State.SpeedEnabled = true
    Hub.State.SpeedValue += 1
    local hum = GetHum()
    if hum then hum.WalkSpeed = Hub.State.SpeedValue end
end)

function Hub.Notify(msg)
    local n = New("TextLabel", {
        Parent = ScreenGui,
        Size = UDim2.new(0, 260, 0, 34),
        Position = UDim2.new(0.5, -130, 0, 20),
        BackgroundColor3 = Color3.fromRGB(15, 30, 65),
        Text = "⚡ " .. tostring(msg),
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(255, 220, 80),
        ZIndex = 100
    }, {
        New("UICorner", {CornerRadius = UDim.new(0, 10)}),
        New("UIStroke", {Thickness=1.5, Color=Color3.fromRGB(55,160,255)})
    })
    task.delay(2, function()
        Hub.Tween(n, 0.3, {BackgroundTransparency = 1, TextTransparency = 1})
        task.wait(0.3)
        n:Destroy()
    end)
end

local TabNames = {"Main", "Visuals", "Theme", "Settings"}
local TabMap = {Main = MainPage, Visuals = VisPage, Theme = ThemePage, Settings = SettingsPage}
local TabBtns = {}

local function SelectTab(name)
    for n, page in pairs(TabMap) do
        page.Visible = (n == name)
    end
    for n, btn in pairs(TabBtns) do
        local th = Hub.Themes[Hub.ThemeIndex]
        Hub.Tween(btn, 0.15, {
            BackgroundColor3 = (n == name) and th.Accent or Color3.fromRGB(25, 35, 55),
            TextColor3 = (n == name) and Color3.fromRGB(15, 20, 35) or Color3.fromRGB(220, 235, 255)
        })
    end
end

for _, tname in ipairs(TabNames) do
    local b = New("TextButton", {
        Parent = TabBar,
        Size = UDim2.new(0, 92, 0, 26),
        BackgroundColor3 = Color3.fromRGB(25, 35, 55),
        Text = tname,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(220, 235, 255),
        AutoButtonColor = false,
        ZIndex = 13
    }, {New("UICorner", {CornerRadius = UDim.new(0, 7)})})
    b.MouseButton1Click:Connect(function() SelectTab(tname) end)
    TabBtns[tname] = b
end

SelectTab("Main")
Hub.ApplyTheme(1)

-- Главный цикл
task.spawn(function()
    while ScreenGui.Parent do
        task.wait(0.1)
        local char = GetChar()
        local hum = GetHum()
        local hrp = GetHRP()

        if Hub.State.SpeedEnabled and hum then
            hum.WalkSpeed = Hub.State.SpeedValue
        end
        if Hub.State.JumpEnabled and hum then
            hum.UseJumpPower = true
            hum.JumpPower = Hub.State.JumpValue
        end
        if Hub.State.GodMode and hum then
            hum.MaxHealth = 1e9
            hum.Health = 1e9
        end
        if Hub.State.Noclip and char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end

        -- Полёт (с пересозданием при респавне)
        if Hub.State.FlyEnabled and hrp then
            if lastFlyHrp ~= hrp or not flyBV then
                Hub.SetupFly(true)
            end
            local cam = Workspace.CurrentCamera
            local moveDir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += cam.CFrame.RightVector end
            if flyUp or UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0,1,0) end
            if flyDown or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir -= Vector3.new(0,1,0) end
            if flyBV and flyBG then
                flyBV.Velocity = moveDir.Magnitude > 0 and (moveDir.Unit * Hub.State.FlySpeed) or Vector3.zero
                flyBG.CFrame = cam.CFrame
            end
        end

        if Hub.State.AutoTreadmill then
            Hub.ClickGameButtons(false)
        end

        if Hub.Animations then
            local bgGrad = Window:FindFirstChild("BgGrad")
            if bgGrad then bgGrad.Rotation = (bgGrad.Rotation + 0.35) % 360 end
        end

        if Orb.Visible then
            local s = 52 + math.sin(tick() * 3) * 2
            Orb.Size = UDim2.new(0, s, 0, s)
        end
    end
end)

task.spawn(function()
    task.wait(0.5)
    Hub.RefreshAura()
end)
Hub.Notify("Aura Speed Hub загружен!")