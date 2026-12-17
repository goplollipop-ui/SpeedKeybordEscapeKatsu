-- ================= CHUNK 1 =================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local ParentGui = (gethui and gethui()) or LP:WaitForChild("PlayerGui")
if ParentGui:FindFirstChild("AuraSpeedHub") then ParentGui.AuraSpeedHub:Destroy() end

local Hub = {}
Hub.Role = setmetatable({}, {__mode = "k"})
Hub.TogglesRefresh = {}
Hub.Blobs = {}
Hub.Animations = true
Hub.WindowTrans = 0
Hub.OrbSize = 52
Hub.ThemeIndex = 1
Hub.Alive = true
Hub.ActiveTab = "Main"

local function New(class, props, children)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    for _, c in ipairs(children or {}) do c.Parent = o end
    return o
end
local function Reg(o, role) Hub.Role[o] = role; return o end
local function C(r, g, b) return Color3.fromRGB(r, g, b) end

function Hub.NextOrder(parent)
    local m = 0
    for _, c in ipairs(parent:GetChildren()) do
        if c:IsA("GuiObject") and c.LayoutOrder > m then m = c.LayoutOrder end
    end
    return m + 1
end

function Hub.Tween(obj, time, props, style, dir)
    if not Hub.Animations then time = 0 end
    local tw = TweenService:Create(obj, TweenInfo.new(time or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function T(name, b1, b2, ac, ac2, st, tx, sb, pc, pt, style, pat, corner, sw, gs, light, rainbow, blobs)
    return {Name=name, Bg1=b1, Bg2=b2, Accent=ac, Accent2=ac2, Stroke=st, Text=tx, SubText=sb,
        PanelColor=pc, PanelTrans=pt, Style=style, Pattern=pat, Corner=corner, StrokeW=sw,
        GradientSpeed=gs, Light=light or false, Rainbow=rainbow or false, Blobs=blobs}
end

Hub.Themes = {
    T("Divine Gold & Blue", C(10,18,40), C(22,52,105), C(255,200,50), C(55,160,255), C(255,210,80), C(245,250,255), C(160,200,240), C(0,0,0), 0.5, "glass", "stars", 16, 2, 0.35, false, false, {C(255,190,40),C(50,150,255),C(255,230,150)}),
    T("Cyberpunk Neon", C(18,4,32), C(55,8,75), C(255,0,180), C(0,245,220), C(255,40,200), C(255,240,255), C(220,170,245), C(5,0,15), 0.45, "neon", "lines", 6, 3, 0.7, false, false, {C(255,0,180),C(0,245,220),C(120,0,255)}),
    T("Void Nebula", C(6,3,16), C(22,8,50), C(255,70,220), C(90,160,255), C(200,80,255), C(248,240,255), C(180,160,225), C(0,0,0), 0.5, "glass", "stars", 18, 2, 0.25, false, false, {C(160,40,255),C(60,120,255),C(255,80,200)}),
    T("Emerald Matrix", C(3,14,6), C(8,38,16), C(60,255,90), C(190,255,60), C(70,255,110), C(235,255,235), C(150,215,160), C(0,8,2), 0.45, "cyber", "dots", 4, 2, 0.5, false, false, {C(40,255,80),C(150,255,40),C(0,180,60)}),
    T("Ice Frost", C(14,26,44), C(36,74,118), C(190,240,255), C(90,170,255), C(210,245,255), C(245,252,255), C(180,215,240), C(0,10,25), 0.5, "glass", "dots", 16, 2, 0.3, false, false, {C(170,235,255),C(80,150,255),C(230,250,255)}),
    T("Lava Inferno", C(20,6,3), C(64,16,6), C(255,90,0), C(255,200,0), C(255,110,20), C(255,242,230), C(230,170,130), C(10,2,0), 0.45, "neon", "lines", 8, 2.5, 0.6, false, false, {C(255,70,0),C(255,190,0),C(200,20,0)}),
    T("Sakura Dream", C(30,16,28), C(78,32,62), C(255,150,205), C(255,200,235), C(255,160,215), C(255,242,250), C(230,180,205), C(20,8,18), 0.5, "pastel", "stars", 18, 2, 0.3, false, false, {C(255,130,190),C(255,190,230),C(220,120,180)}),
    T("Monochrome Pro", C(8,8,10), C(28,28,32), C(240,240,245), C(165,165,175), C(210,210,220), C(255,255,255), C(175,175,185), C(0,0,0), 0.55, "minimal", "none", 6, 1.5, 0.2, false, false, {C(220,220,230),C(120,120,130),C(255,255,255)}),
    T("Sunset Vibe", C(26,12,36), C(88,28,58), C(255,120,60), C(255,65,155), C(255,140,80), C(255,246,238), C(235,180,190), C(15,5,20), 0.5, "pastel", "none", 16, 2, 0.4, false, false, {C(255,110,50),C(255,60,150),C(255,180,90)}),
    T("Aurora Borealis", C(4,18,20), C(14,52,48), C(55,255,175), C(175,85,255), C(70,255,190), C(235,255,246), C(150,225,195), C(0,10,10), 0.5, "glass", "stars", 16, 2, 0.3, false, false, {C(50,255,170),C(170,80,255),C(60,220,210)}),
    T("Ocean Abyss", C(4,16,26), C(8,46,70), C(0,215,225), C(0,125,255), C(0,220,240), C(235,250,255), C(140,200,225), C(0,8,15), 0.5, "glass", "dots", 16, 2, 0.3, false, false, {C(0,200,220),C(0,110,255),C(60,240,255)}),
    T("Crimson Blood", C(16,4,4), C(52,8,8), C(255,45,45), C(255,125,85), C(255,65,65), C(255,238,238), C(215,145,145), C(8,0,0), 0.5, "dark", "lines", 10, 2, 0.45, false, false, {C(255,30,30),C(255,110,70),C(150,0,0)}),
    T("Toxic Acid", C(12,15,6), C(36,46,10), C(215,255,0), C(0,255,130), C(225,255,40), C(250,255,228), C(195,210,135), C(5,8,0), 0.45, "cyber", "lines", 5, 2.5, 0.55, false, false, {C(200,255,0),C(0,255,120),C(120,200,0)}),
    T("Royal Amethyst", C(14,7,30), C(42,18,80), C(175,80,255), C(240,125,255), C(190,100,255), C(248,240,255), C(195,165,230), C(8,2,20), 0.5, "glass", "stars", 16, 2, 0.3, false, false, {C(160,60,255),C(235,110,255),C(100,40,200)}),
    T("Cotton Candy", C(30,22,46), C(72,46,104), C(255,155,225), C(135,205,255), C(255,175,235), C(255,248,255), C(215,190,240), C(20,12,35), 0.5, "pastel", "stars", 20, 2, 0.3, false, false, {C(255,140,220),C(125,200,255),C(255,200,240)}),
    T("Copper Bronze", C(16,10,7), C(48,28,14), C(235,150,75), C(255,205,125), C(235,155,85), C(255,246,236), C(210,175,145), C(8,4,2), 0.5, "glass", "none", 12, 2, 0.35, false, false, {C(220,135,60),C(255,195,110),C(150,85,40)}),
    T("Jungle Emerald", C(5,18,13), C(14,50,32), C(255,220,65), C(45,225,145), C(255,225,85), C(242,255,246), C(160,215,180), C(0,10,5), 0.5, "glass", "dots", 16, 2, 0.3, false, false, {C(250,210,50),C(35,210,130),C(180,255,90)}),
    T("Midnight Cyan", C(6,12,20), C(12,38,58), C(0,240,255), C(0,145,255), C(0,225,255), C(230,250,255), C(135,195,215), C(0,5,12), 0.45, "neon", "lines", 8, 2.5, 0.5, false, false, {C(0,230,255),C(0,130,255),C(60,255,230)}),
    T("Rainbow Prism", C(8,6,14), C(26,18,40), C(255,80,80), C(80,160,255), C(255,255,255), C(255,255,255), C(200,200,215), C(0,0,0), 0.5, "neon", "stars", 14, 2.5, 0.8, false, true, {C(255,60,60),C(60,160,255),C(160,255,80)}),
    T("Glass White", C(236,240,247), C(208,218,232), C(55,115,220), C(95,165,255), C(120,150,200), C(28,34,48), C(85,95,115), C(255,255,255), 0.55, "glass", "none", 16, 2, 0.3, true, false, {C(255,255,255),C(150,190,255),C(200,215,240)}),
}

local ScreenGui = New("ScreenGui", {Name="AuraSpeedHub", Parent=ParentGui, ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling, IgnoreGuiInset=true})
Hub.ScreenGui = ScreenGui

local Orb = New("TextButton", {
    Name="Orb", Parent=ScreenGui, Size=UDim2.new(0,52,0,52), Position=UDim2.new(0,70,0,120),
    BackgroundColor3=C(22,52,105), Text="⚡", TextScaled=true, Font=Enum.Font.GothamBlack,
    TextColor3=C(255,200,50), AutoButtonColor=false, Visible=false, ZIndex=50
})
local OrbCorner = New("UICorner", {CornerRadius=UDim.new(1,0), Parent=Orb})
local OrbGrad = New("UIGradient", {Rotation=45, Color=ColorSequence.new(C(55,160,255), C(255,200,50)), Parent=Orb})
local OrbStroke = New("UIStroke", {Thickness=2.5, Color=C(255,210,80), Transparency=0.1, Parent=Orb})
Hub.OrbGrad, Hub.OrbStroke = OrbGrad, OrbStroke

local Window = New("Frame", {
    Name="Window", Parent=ScreenGui, Size=UDim2.new(0,430,0,310), Position=UDim2.new(0.5,0,0.5,0),
    AnchorPoint=Vector2.new(0.5,0.5), BackgroundColor3=C(10,18,40), BorderSizePixel=0,
    ClipsDescendants=true, Visible=true, ZIndex=10
})
local WinScale = New("UIScale", {Scale=1, Parent=Window})
local WinCorner = New("UICorner", {CornerRadius=UDim.new(0,16), Parent=Window})
local WinGrad = New("UIGradient", {Name="BgGrad", Rotation=135, Color=ColorSequence.new(C(10,18,40), C(22,52,105)), Parent=Window})
local WinStroke = New("UIStroke", {Name="MainStroke", Thickness=2, Color=C(255,210,80), Transparency=0.15, Parent=Window})
Hub.WinScale, Hub.WinCorner, Hub.WinGrad, Hub.WinStroke = WinScale, WinCorner, WinGrad, WinStroke

local Glow = New("ImageLabel", {
    Parent=Window, Size=UDim2.new(1.2,0,1.2,0), Position=UDim2.new(0.5,0,0.5,0), AnchorPoint=Vector2.new(0.5,0.5),
    BackgroundTransparency=1, Image="rbxassetid://5028857084", ImageColor3=C(55,160,255), ImageTransparency=0.85, ZIndex=0
})
Hub.Glow = Glow

local BlobLayer = New("Frame", {Parent=Window, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, ZIndex=1, ClipsDescendants=true})
local PatternLayer = New("Frame", {Parent=Window, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, ZIndex=2, ClipsDescendants=true})
Hub.BlobLayer, Hub.PatternLayer = BlobLayer, PatternLayer

for i = 1, 5 do
    local sz = 180 + i * 24
    local img = New("ImageLabel", {
        Parent=BlobLayer, Size=UDim2.new(0,sz,0,sz), AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.new(0.5,0,0.5,0), BackgroundTransparency=1,
        Image="rbxassetid://5028857084", ImageTransparency=0.35, ImageColor3=C(255,200,50), ZIndex=1
    })
    Hub.Blobs[i] = {img=img, phase=i*1.37, sx=0.22+(i%3)*0.07, sy=0.20+(i%2)*0.09, ax=0.20+(i*0.05), ay=0.16+(i*0.04)}
end

local TopBar = New("Frame", {Name="TopBar", Parent=Window, Size=UDim2.new(1,0,0,42), BackgroundTransparency=1, ZIndex=12})
local TitleLabel = New("TextLabel", {
    Parent=TopBar, Size=UDim2.new(0,220,1,0), Position=UDim2.new(0,14,0,0), BackgroundTransparency=1,
    Text="⚡ AURA SPEED HUB", Font=Enum.Font.GothamBlack, TextSize=14, TextColor3=C(255,220,90),
    TextXAlignment=Enum.TextXAlignment.Left, ZIndex=13
})
Reg(TitleLabel, "accenttext")

local MinBtn = New("TextButton", {
    Parent=TopBar, Size=UDim2.new(0,28,0,28), Position=UDim2.new(1,-38,0.5,-14),
    BackgroundColor3=C(255,70,90), Text="—", Font=Enum.Font.GothamBold, TextSize=16,
    TextColor3=C(255,255,255), ZIndex=14
})
New("UICorner", {CornerRadius=UDim.new(0,8), Parent=MinBtn})

local TabBar = New("Frame", {
    Parent=Window, Size=UDim2.new(1,-20,0,34), Position=UDim2.new(0,10,0,44),
    BackgroundColor3=C(0,0,0), BackgroundTransparency=0.55, ZIndex=12
})
New("UICorner", {CornerRadius=UDim.new(0,10), Parent=TabBar})
New("UIListLayout", {Parent=TabBar, FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Center, VerticalAlignment=Enum.VerticalAlignment.Center, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder})
Hub.TabBar = TabBar

local Pages = New("Frame", {Parent=Window, Size=UDim2.new(1,-20,1,-86), Position=UDim2.new(0,10,0,82), BackgroundTransparency=1, ZIndex=11})
Hub.Pages = Pages

function Hub.MakePage(name)
    local p = New("ScrollingFrame", {
        Name=name, Parent=Pages, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, BorderSizePixel=0,
        ScrollBarThickness=3, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y,
        Visible=false, ZIndex=11
    })
    New("UIListLayout", {Parent=p, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder})
    New("UIPadding", {Parent=p, PaddingTop=UDim.new(0,4), PaddingBottom=UDim.new(0,14), PaddingLeft=UDim.new(0,2), PaddingRight=UDim.new(0,4)})
    return p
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

function Hub.SetMinimized(min)
    if min then
        Hub.Tween(Window, 0.2, {Size=UDim2.new(0,40,0,36), BackgroundTransparency=1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.delay(Hub.Animations and 0.18 or 0, function()
            Window.Visible = false
            Orb.Visible = true
            Orb.Size = UDim2.new(0,16,0,16)
            Hub.Tween(Orb, 0.22, {Size=UDim2.new(0,Hub.OrbSize,0,Hub.OrbSize)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end)
    else
        Orb.Visible = false
        Window.Visible = true
        Window.Size = UDim2.new(0,90,0,60)
        Hub.Tween(Window, 0.25, {Size=UDim2.new(0,430,0,310), BackgroundTransparency=Hub.WindowTrans}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end
end
MinBtn.MouseButton1Click:Connect(function() Hub.SetMinimized(true) end)
Orb.MouseButton1Click:Connect(function() Hub.SetMinimized(false) end)
-- ================= CHUNK 2 =================
function Hub.MakeSection(parent, title)
    local f = New("Frame", {Parent=parent, Size=UDim2.new(1,-6,0,24), BackgroundTransparency=1, LayoutOrder=Hub.NextOrder(parent)})
    local lbl = New("TextLabel", {Parent=f, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="✦ "..title, Font=Enum.Font.GothamBold, TextSize=12, TextColor3=C(255,215,80), TextXAlignment=Enum.TextXAlignment.Left})
    Reg(lbl, "section")
    return f
end

function Hub.MakeButton(parent, text, callback)
    local b = New("TextButton", {Parent=parent, Size=UDim2.new(1,-6,0,34), BackgroundColor3=C(30,65,130), Text="", AutoButtonColor=false, LayoutOrder=Hub.NextOrder(parent)})
    New("UICorner", {CornerRadius=UDim.new(0,9), Parent=b})
    local g = New("UIGradient", {Rotation=0, Color=ColorSequence.new(C(35,80,170), C(20,45,100)), Parent=b})
    local st = New("UIStroke", {Thickness=1, Color=C(255,200,50), Transparency=0.35, Parent=b})
    local lbl = New("TextLabel", {Parent=b, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text=text, Font=Enum.Font.GothamBold, TextSize=13, TextColor3=C(255,255,255)})
    Reg(b, "buttonbg"); Reg(lbl, "buttontext")
    b.MouseButton1Click:Connect(function()
        Hub.Tween(b, 0.07, {Size=UDim2.new(0.97,-6,0,31)}, Enum.EasingStyle.Back)
        task.delay(0.09, function() Hub.Tween(b, 0.14, {Size=UDim2.new(1,-6,0,34)}) end)
        if callback then pcall(callback) end
    end)
    return b
end

function Hub.MakeToggle(parent, text, default, callback)
    local row = New("Frame", {Parent=parent, Size=UDim2.new(1,-6,0,32), BackgroundColor3=C(0,0,0), BackgroundTransparency=0.55, LayoutOrder=Hub.NextOrder(parent)})
    New("UICorner", {CornerRadius=UDim.new(0,8), Parent=row})
    local st = New("UIStroke", {Thickness=1, Color=C(255,210,80), Transparency=0.75, Parent=row})
    local lbl = New("TextLabel", {Parent=row, Size=UDim2.new(1,-58,1,0), Position=UDim2.new(0,10,0,0), BackgroundTransparency=1, Text=text, Font=Enum.Font.GothamMedium, TextSize=12, TextColor3=C(235,245,255), TextXAlignment=Enum.TextXAlignment.Left})
    local sw = New("Frame", {Parent=row, Size=UDim2.new(0,40,0,20), Position=UDim2.new(1,-48,0.5,-10), BackgroundColor3=C(50,60,80)})
    New("UICorner", {CornerRadius=UDim.new(1,0), Parent=sw})
    local knob = New("Frame", {Parent=sw, Size=UDim2.new(0,16,0,16), Position=UDim2.new(0,2,0.5,-8), BackgroundColor3=C(255,255,255)})
    New("UICorner", {CornerRadius=UDim.new(1,0), Parent=knob})
    Reg(row, "panel"); Reg(st, "panelstroke"); Reg(lbl, "text")

    local state = default or false
    local function update()
        local th = Hub.CurrentTheme or Hub.Themes[1]
        Hub.Tween(sw, 0.15, {BackgroundColor3 = state and th.Accent2 or (th.Light and C(190,198,212) or C(50,60,80))})
        Hub.Tween(knob, 0.15, {Position = state and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8)})
    end
    table.insert(Hub.TogglesRefresh, update)
    local btn = New("TextButton", {Parent=row, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text=""})
    btn.MouseButton1Click:Connect(function()
        state = not state
        update()
        if callback then pcall(callback, state) end
    end)
    update()
    return row
end

function Hub.MakeSlider(parent, text, min, max, default, callback)
    local row = New("Frame", {Parent=parent, Size=UDim2.new(1,-6,0,44), BackgroundColor3=C(0,0,0), BackgroundTransparency=0.55, LayoutOrder=Hub.NextOrder(parent)})
    New("UICorner", {CornerRadius=UDim.new(0,8), Parent=row})
    local st = New("UIStroke", {Thickness=1, Color=C(80,170,255), Transparency=0.75, Parent=row})
    local lbl = New("TextLabel", {Parent=row, Size=UDim2.new(1,-20,0,18), Position=UDim2.new(0,10,0,3), BackgroundTransparency=1, Text=text..": "..tostring(default), Font=Enum.Font.GothamMedium, TextSize=12, TextColor3=C(235,245,255), TextXAlignment=Enum.TextXAlignment.Left})
    local bar = New("Frame", {Parent=row, Size=UDim2.new(1,-20,0,8), Position=UDim2.new(0,10,0,26), BackgroundColor3=C(35,45,65), BorderSizePixel=0})
    New("UICorner", {CornerRadius=UDim.new(1,0), Parent=bar})
    local fill = New("Frame", {Parent=bar, Size=UDim2.new((default-min)/(max-min),0,1,0), BackgroundColor3=C(255,200,50), BorderSizePixel=0})
    New("UICorner", {CornerRadius=UDim.new(1,0), Parent=fill})
    New("UIGradient", {Parent=fill, Color=ColorSequence.new(C(50,150,255), C(255,210,60))})
    Reg(row, "panel"); Reg(st, "panelstroke"); Reg(lbl, "text"); Reg(bar, "sliderbg"); Reg(fill, "sliderfill")

    local val = default
    local function setVal(v, silent)
        v = math.clamp(math.floor(v + 0.5), min, max)
        val = v
        local pos = (v - min) / (max - min)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        lbl.Text = text..": "..tostring(v)
        if not silent and callback then pcall(callback, v) end
    end
    local dragging = false
    local function fromX(x)
        local pos = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        setVal(min + (max - min) * pos)
    end
    bar.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true; fromX(inp.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            fromX(inp.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
    return {Row=row, Set=setVal, Get=function() return val end}
end

function Hub.Notify(msg)
    local n = New("TextLabel", {
        Parent=ScreenGui, Size=UDim2.new(0,260,0,34), Position=UDim2.new(0.5,-130,0,20),
        BackgroundColor3=C(15,30,65), Text="⚡ "..tostring(msg), Font=Enum.Font.GothamBold,
        TextSize=13, TextColor3=C(255,220,80), ZIndex=100
    })
    New("UICorner", {CornerRadius=UDim.new(0,10), Parent=n})
    New("UIStroke", {Thickness=1.5, Color=C(55,160,255), Parent=n})
    task.delay(2, function()
        Hub.Tween(n, 0.3, {BackgroundTransparency=1, TextTransparency=1})
        task.wait(0.32)
        n:Destroy()
    end)
end

local function GetChar() return LP.Character end
local function GetHum() local c = LP.Character; return c and c:FindFirstChildOfClass("Humanoid") end
local function GetHRP() local c = LP.Character; return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso")) end
Hub.GetChar, Hub.GetHum, Hub.GetHRP = GetChar, GetHum, GetHRP

Hub.State = {
    SpeedEnabled=false, SpeedValue=100,
    JumpEnabled=false, JumpValue=120,
    InfJump=false,
    FlyEnabled=false, FlySpeed=70,
    GodMode=false, Noclip=false, AntiAfk=true
}

-- Fly controls (джойстик + кнопки)
local flyGui = New("Frame", {Parent=ScreenGui, Size=UDim2.new(0,64,0,132), Position=UDim2.new(0.82,0,0.35,0), AnchorPoint=Vector2.new(0.5,0.5), BackgroundTransparency=1, Visible=false, ZIndex=40})
New("UIListLayout", {Parent=flyGui, Padding=UDim.new(0,6), VerticalAlignment=Enum.VerticalAlignment.Center})
local upBtn = New("TextButton", {Parent=flyGui, Size=UDim2.new(1,0,0,40), BackgroundColor3=C(50,140,255), Text="▲", Font=Enum.Font.GothamBlack, TextSize=20, TextColor3=C(255,255,255), AutoButtonColor=false, ZIndex=41})
New("UICorner", {CornerRadius=UDim.new(0,10), Parent=upBtn})
local dnBtn = New("TextButton", {Parent=flyGui, Size=UDim2.new(1,0,0,40), BackgroundColor3=C(255,170,40), Text="▼", Font=Enum.Font.GothamBlack, TextSize=20, TextColor3=C(20,20,25), AutoButtonColor=false, ZIndex=41})
New("UICorner", {CornerRadius=UDim.new(0,10), Parent=dnBtn})

local flyUp, flyDown = false, false
upBtn.MouseButton1Down:Connect(function() flyUp = true end)
upBtn.MouseButton1Up:Connect(function() flyUp = false end)
upBtn.MouseLeave:Connect(function() flyUp = false end)
dnBtn.MouseButton1Down:Connect(function() flyDown = true end)
dnBtn.MouseButton1Up:Connect(function() flyDown = false end)
dnBtn.MouseLeave:Connect(function() flyDown = false end)

local flyBV, flyBG = nil, nil

function Hub.SetFly(on)
    Hub.State.FlyEnabled = on
    local hum, hrp = GetHum(), GetHRP()
    if on and hum and hrp then
        if flyBV then flyBV:Destroy() end
        if flyBG then flyBG:Destroy() end
        flyBV = New("BodyVelocity", {Parent=hrp, MaxForce=Vector3.new(1e6,1e6,1e6), Velocity=Vector3.zero, P=1250})
        flyBG = New("BodyGyro", {Parent=hrp, MaxTorque=Vector3.new(1e6,1e6,1e6), P=1e4, D=500, CFrame=hrp.CFrame})
        hum.WalkSpeed = 0
        hum.AutoRotate = false
        flyGui.Visible = true
    else
        if flyBV then flyBV:Destroy() end
        if flyBG then flyBG:Destroy() end
        flyBV, flyBG = nil, nil
        if hum then
            hum.AutoRotate = true
            hum.WalkSpeed = (Hub.State.SpeedEnabled and Hub.State.SpeedValue) or 16
        end
        flyGui.Visible = false
    end
end

function Hub.UpdateFly()
    if not Hub.State.FlyEnabled then return end
    local hum, hrp = GetHum(), GetHRP()
    if not hum or not hrp then return end
    if not flyBV or flyBV.Parent ~= hrp then
        Hub.SetFly(true)
    end
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local dir = hum.MoveDirection
    local vert = 0
    if flyUp or UserInputService:IsKeyDown(Enum.KeyCode.Space) then vert += 1 end
    if flyDown or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then vert -= 1 end
    local vel = (dir * Hub.State.FlySpeed) + Vector3.new(0, vert * Hub.State.FlySpeed, 0)
    if flyBV then flyBV.Velocity = vel end
    if flyBG then flyBG.CFrame = CFrame.new(hrp.Position, hrp.Position + cam.CFrame.LookVector) end
end

UserInputService.JumpRequest:Connect(function()
    if Hub.State.InfJump and not Hub.State.FlyEnabled then
        local hum, hrp = GetHum(), GetHRP()
        if hum and hrp and hum.Health > 0 then
            hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, 55, hrp.AssemblyLinearVelocity.Z)
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

LP.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if Hub.State.SpeedEnabled and not Hub.State.FlyEnabled then hum.WalkSpeed = Hub.State.SpeedValue end
    if Hub.State.JumpEnabled then hum.UseJumpPower = true; hum.JumpPower = Hub.State.JumpValue end
    if Hub.State.FlyEnabled then task.wait(0.1); Hub.SetFly(true) end
end)

local MainPage = Hub.MakePage("Main")

Hub.MakeSection(MainPage, "Движение")
Hub.MakeToggle(MainPage, "Спидхак (кастомная скорость)", false, function(v)
    Hub.State.SpeedEnabled = v
    if not v then
        local hum = GetHum()
        if hum and not Hub.State.FlyEnabled then hum.WalkSpeed = 16 end
        local hrp = GetHRP()
        if hrp then local vel = hrp.AssemblyLinearVelocity; hrp.AssemblyLinearVelocity = Vector3.new(0, vel.Y, 0) end
    end
end)
Hub.MakeSlider(MainPage, "Скорость (WalkSpeed)", 16, 600, 100, function(v)
    Hub.State.SpeedValue = v
    if Hub.State.SpeedEnabled and not Hub.State.FlyEnabled then
        local hum = GetHum(); if hum then hum.WalkSpeed = v end
    end
end)
Hub.MakeToggle(MainPage, "Бесконечный прыжок (Infinite Jump)", false, function(v) Hub.State.InfJump = v end)
Hub.MakeToggle(MainPage, "Кастомная сила прыжка", false, function(v)
    Hub.State.JumpEnabled = v
    local hum = GetHum()
    if hum then
        if v then hum.UseJumpPower = true; hum.JumpPower = Hub.State.JumpValue else hum.JumpPower = 50 end
    end
end)
Hub.MakeSlider(MainPage, "Сила прыжка (JumpPower)", 50, 500, 120, function(v)
    Hub.State.JumpValue = v
    if Hub.State.JumpEnabled then local hum = GetHum(); if hum then hum.UseJumpPower = true; hum.JumpPower = v end end
end)
Hub.MakeToggle(MainPage, "Полёт (Fly) — управление джойстиком", false, function(v) Hub.SetFly(v) end)
Hub.MakeSlider(MainPage, "Скорость полёта", 20, 300, 70, function(v) Hub.State.FlySpeed = v end)
Hub.MakeToggle(MainPage, "Бессмертие (GodMode)", false, function(v) Hub.State.GodMode = v end)
Hub.MakeToggle(MainPage, "Noclip (сквозь стены)", false, function(v)
    Hub.State.Noclip = v
    if not v then
        local char = GetChar()
        if char then for _, p in ipairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = true end end end
    end
end)

Hub.MakeSection(MainPage, "Утилиты")
Hub.MakeToggle(MainPage, "Anti-AFK", true, function(v) Hub.State.AntiAfk = v end)
Hub.MakeButton(MainPage, "Сбросить персонажа (Reset)", function()
    local hum = GetHum(); if hum then hum.Health = 0 end
end)
-- ================= CHUNK 3 =================
Hub.VisCfg = {
    Aura=true,
    Color1=C(255,205,50),
    Color2=C(55,160,255),
    Size=2.2, Density=40, LightRange=18,
    Trail=true, Highlight=true,
    Rainbow=false, Others=false, WorldDust=false
}
Hub.VisState = {Fullbright=false, Bloom=true, Saturation=0, Contrast=0}
Hub.AuraSig = ""
local AURA_NAME = "AuraVFX_Hub"

local function DestroyAura(plr)
    local char = plr.Character
    if not char then return end
    local f = char:FindFirstChild(AURA_NAME)
    if f then f:Destroy() end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        for _, n in ipairs({"AuraAttach","AuraLight","AuraTrailA0","AuraTrailA1","AuraTrail"}) do
            local o = hrp:FindFirstChild(n); if o then o:Destroy() end
        end
    end
end
Hub.DestroyAura = DestroyAura

local function BuildAura(plr, c1, c2)
    local char = plr.Character; if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
    if not hrp then return end
    DestroyAura(plr)
    if not Hub.VisCfg.Aura then return end
    local folder = New("Folder", {Name=AURA_NAME, Parent=char})
    if Hub.VisCfg.Highlight then
        New("Highlight", {Name="AuraHL", Parent=folder, FillTransparency=0.72, FillColor=c2, OutlineColor=c1, OutlineSize=2, DepthMode=Enum.HighlightDepthMode.AlwaysOnTop})
    end
    New("PointLight", {Name="AuraLight", Parent=hrp, Color=c1:Lerp(c2,0.5), Range=Hub.VisCfg.LightRange, Brightness=4, Shadows=false})
    local att = New("Attachment", {Name="AuraAttach", Parent=hrp})
    local function emitter(name, color, mul)
        New("ParticleEmitter", {
            Name=name, Parent=att, Color=ColorSequence.new(color), LightEmission=1,
            Size=NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.15*Hub.VisCfg.Size*mul),
                NumberSequenceKeypoint.new(0.5, 0.75*Hub.VisCfg.Size*mul),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Rate=Hub.VisCfg.Density, Lifetime=NumberRange.new(0.45,1.05), Speed=NumberRange.new(2.5,7.5),
            SpreadAngle=Vector2.new(180,180), Acceleration=Vector3.new(0,1.5,0), Drag=1.5,
            Texture="rbxassetid://243660364",
            Transparency=NumberSequence.new({
                NumberSequenceKeypoint.new(0,0.15),
                NumberSequenceKeypoint.new(0.7,0.6),
                NumberSequenceKeypoint.new(1,1)
            })
        })
    end
    emitter("Gold", c1, 1)
    emitter("Blue", c2, 1.15)
    if Hub.VisCfg.Trail then
        local a0 = New("Attachment", {Name="AuraTrailA0", Parent=hrp, Position=Vector3.new(0,0.8,0)})
        local a1 = New("Attachment", {Name="AuraTrailA1", Parent=hrp, Position=Vector3.new(0,-0.8,0)})
        New("Trail", {
            Name="AuraTrail", Parent=hrp, Attachment0=a0, Attachment1=a1, Lifetime=0.4, LightEmission=1,
            Color=ColorSequence.new({ColorSequenceKeypoint.new(0,c1), ColorSequenceKeypoint.new(1,c2)}),
            Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.2), NumberSequenceKeypoint.new(1,1)}),
            WidthScale=NumberSequence.new(1)
        })
    end
end

local function UpdateAuraColors(plr, c1, c2)
    local char = plr.Character; if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
    local f = char:FindFirstChild(AURA_NAME)
    if f then
        local hl = f:FindFirstChild("AuraHL")
        if hl then hl.FillColor = c2; hl.OutlineColor = c1 end
    end
    local light = hrp:FindFirstChild("AuraLight")
    if light then light.Color = c1:Lerp(c2,0.5); light.Range = Hub.VisCfg.LightRange end
    local att = hrp:FindFirstChild("AuraAttach")
    if att then
        local g = att:FindFirstChild("Gold"); if g then g.Color = ColorSequence.new(c1); g.Rate = Hub.VisCfg.Density end
        local b = att:FindFirstChild("Blue"); if b then b.Color = ColorSequence.new(c2); b.Rate = Hub.VisCfg.Density end
    end
    local tr = hrp:FindFirstChild("AuraTrail")
    if tr then tr.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,c1), ColorSequenceKeypoint.new(1,c2)}) end
end

function Hub.UpdateAura()
    local c1, c2 = Hub.VisCfg.Color1, Hub.VisCfg.Color2
    local rainbow = Hub.VisCfg.Rainbow
    if rainbow then
        local t = tick()
        c1 = Color3.fromHSV((t*0.12)%1, 0.85, 1)
        c2 = Color3.fromHSV((t*0.12+0.35)%1, 0.85, 1)
    end
    local csig = rainbow and "rb" or (tostring(c1)..tostring(c2))
    local sig = tostring(Hub.VisCfg.Aura).."|"..tostring(Hub.VisCfg.Size).."|"..tostring(Hub.VisCfg.Density).."|"..tostring(Hub.VisCfg.LightRange).."|"..tostring(Hub.VisCfg.Trail).."|"..tostring(Hub.VisCfg.Highlight).."|"..tostring(Hub.VisCfg.Others).."|"..csig
    if sig ~= Hub.AuraSig then
        Hub.AuraSig = sig
        if Hub.VisCfg.Aura then BuildAura(LP, c1, c2) else DestroyAura(LP) end
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP then
                if Hub.VisCfg.Aura and Hub.VisCfg.Others then BuildAura(plr, c1, c2) else DestroyAura(plr) end
            end
        end
    else
        if Hub.VisCfg.Aura then
            local char = LP.Character
            if char and not char:FindFirstChild(AURA_NAME) then
                BuildAura(LP, c1, c2)
            elseif rainbow then
                UpdateAuraColors(LP, c1, c2)
                if Hub.VisCfg.Others then
                    for _, plr in ipairs(Players:GetPlayers()) do
                        if plr ~= LP then UpdateAuraColors(plr, c1, c2) end
                    end
                end
            end
            if Hub.VisCfg.Others then
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LP and plr.Character and not plr.Character:FindFirstChild(AURA_NAME) then
                        BuildAura(plr, c1, c2)
                    end
                end
            end
        end
    end

    local cam = Workspace.CurrentCamera
    local dust = cam and cam:FindFirstChild("HubDust")
    if Hub.VisCfg.WorldDust and cam then
        if not dust then
            local att = New("Attachment", {Name="HubDust", Parent=cam})
            New("ParticleEmitter", {
                Name="Dust", Parent=att, Rate=28, Lifetime=NumberRange.new(1.8,3.5), Speed=NumberRange.new(1,3),
                SpreadAngle=Vector2.new(180,180),
                Size=NumberSequence.new({NumberSequenceKeypoint.new(0,0.15), NumberSequenceKeypoint.new(0.5,0.35), NumberSequenceKeypoint.new(1,0)}),
                LightEmission=1, Texture="rbxassetid://243660364",
                Color=ColorSequence.new({ColorSequenceKeypoint.new(0,c1), ColorSequenceKeypoint.new(0.5,c2), ColorSequenceKeypoint.new(1,c1)}),
                Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.2), NumberSequenceKeypoint.new(1,1)})
            })
        else
            local em = dust:FindFirstChild("Dust")
            if em then em.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,c1), ColorSequenceKeypoint.new(0.5,c2), ColorSequenceKeypoint.new(1,c1)}) end
        end
    elseif dust then
        dust:Destroy()
    end
end

function Hub.RefreshAura() Hub.AuraSig = "" end

-- Освещение
local orig = {Ambient=Lighting.Ambient, OutdoorAmbient=Lighting.OutdoorAmbient, Brightness=Lighting.Brightness, ClockTime=Lighting.ClockTime}
Hub.OrigLighting = orig
local bloom = New("BloomEffect", {Parent=Lighting, Intensity=1.1, Size=24, Threshold=0.85, Enabled=true})
local cc = New("ColorCorrectionEffect", {Parent=Lighting, Brightness=0, Contrast=0, Saturation=0, Enabled=true})
Hub.Bloom, Hub.CC = bloom, cc

local function ApplyFullbright()
    if Hub.VisState.Fullbright then
        Lighting.Ambient = C(255,255,255)
        Lighting.OutdoorAmbient = C(255,255,255)
        Lighting.Brightness = 2
    else
        Lighting.Ambient = orig.Ambient
        Lighting.OutdoorAmbient = orig.OutdoorAmbient
        Lighting.Brightness = orig.Brightness
    end
end

local function ApplyPreset(name)
    if name == "Default" then
        Lighting.Ambient = orig.Ambient; Lighting.OutdoorAmbient = orig.OutdoorAmbient
        Lighting.Brightness = orig.Brightness; Lighting.ClockTime = orig.ClockTime
        cc.Saturation = 0; cc.Contrast = 0; cc.Brightness = 0
        bloom.Intensity = 1.1; bloom.Size = 24; bloom.Threshold = 0.85
    elseif name == "Neon" then
        Lighting.Ambient = C(20,25,60); Lighting.OutdoorAmbient = C(35,45,110); Lighting.Brightness = 1.2
        cc.Saturation = 0.35; cc.Contrast = 0.15; bloom.Intensity = 2.4; bloom.Size = 30; bloom.Threshold = 0.7
    elseif name == "Dark" then
        Lighting.Ambient = C(5,5,10); Lighting.OutdoorAmbient = C(15,15,30); Lighting.Brightness = 0.2
        cc.Saturation = 0.1; cc.Contrast = 0.25; bloom.Intensity = 0.8; bloom.Size = 18; bloom.Threshold = 0.95
    elseif name == "Sunset" then
        Lighting.Ambient = C(120,70,60); Lighting.OutdoorAmbient = C(180,100,70); Lighting.Brightness = 1.4
        Lighting.ClockTime = 17.4
        cc.Saturation = 0.25; cc.Contrast = 0.1; bloom.Intensity = 1.6; bloom.Size = 26; bloom.Threshold = 0.8
    elseif name == "Bright" then
        Lighting.Ambient = C(190,195,210); Lighting.OutdoorAmbient = C(220,225,235); Lighting.Brightness = 3
        cc.Saturation = 0.1; cc.Contrast = 0; bloom.Intensity = 0.9; bloom.Size = 20; bloom.Threshold = 0.9
    end
    cc.Enabled = true
    bloom.Enabled = Hub.VisState.Bloom
end

local VisPage = Hub.MakePage("Visuals")

Hub.MakeSection(VisPage, "Аура персонажа (сине-золотая)")
Hub.MakeToggle(VisPage, "Включить ауру", true, function(v) Hub.VisCfg.Aura = v; Hub.RefreshAura() end)
Hub.MakeToggle(VisPage, "Радужный перелив ауры", false, function(v) Hub.VisCfg.Rainbow = v; Hub.RefreshAura() end)
Hub.MakeToggle(VisPage, "Highlight (контур свечения)", true, function(v) Hub.VisCfg.Highlight = v; Hub.RefreshAura() end)
Hub.MakeToggle(VisPage, "Trail (шлейф)", true, function(v) Hub.VisCfg.Trail = v; Hub.RefreshAura() end)

Hub.ColorHandles = {}
local function ApplyAuraPreset(c1, c2, name)
    Hub.VisCfg.Color1 = c1; Hub.VisCfg.Color2 = c2
    local hs = Hub.ColorHandles
    if hs[1] then
        hs[1]:Set(math.floor(c1.R*255), true); hs[2]:Set(math.floor(c1.G*255), true); hs[3]:Set(math.floor(c1.B*255), true)
        hs[4]:Set(math.floor(c2.R*255), true); hs[5]:Set(math.floor(c2.G*255), true); hs[6]:Set(math.floor(c2.B*255), true)
    end
    Hub.RefreshAura()
    Hub.Notify("Цвет ауры: "..name)
end

local AuraPresets = {
    {"Золото + Синий (Скрин)", C(255,205,45), C(55,160,255)},
    {"Неон Розовый + Циан", C(255,50,200), C(0,245,255)},
    {"Огонь + Багровый", C(255,180,0), C(255,40,20)},
    {"Изумруд + Бирюза", C(70,255,120), C(0,200,220)},
    {"Фиолет + Магента", C(180,80,255), C(255,60,180)},
    {"Белый + Голубой", C(255,255,255), C(90,180,255)},
}
for _, cp in ipairs(AuraPresets) do
    Hub.MakeButton(VisPage, "🎨 Пресет: "..cp[1], function() ApplyAuraPreset(cp[2], cp[3], cp[1]) end)
end

Hub.ColorHandles[1] = Hub.MakeSlider(VisPage, "Основной (Золото) R", 0, 255, 255, function(v)
    local c = Hub.VisCfg.Color1
    Hub.VisCfg.Color1 = C(v, math.floor(c.G*255), math.floor(c.B*255)); Hub.RefreshAura()
end)
Hub.ColorHandles[2] = Hub.MakeSlider(VisPage, "Основной (Золото) G", 0, 255, 205, function(v)
    local c = Hub.VisCfg.Color1
    Hub.VisCfg.Color1 = C(math.floor(c.R*255), v, math.floor(c.B*255)); Hub.RefreshAura()
end)
Hub.ColorHandles[3] = Hub.MakeSlider(VisPage, "Основной (Золото) B", 0, 255, 45, function(v)
    local c = Hub.VisCfg.Color1
    Hub.VisCfg.Color1 = C(math.floor(c.R*255), math.floor(c.G*255), v); Hub.RefreshAura()
end)
Hub.ColorHandles[4] = Hub.MakeSlider(VisPage, "Второй (Синий) R", 0, 255, 55, function(v)
    local c = Hub.VisCfg.Color2
    Hub.VisCfg.Color2 = C(v, math.floor(c.G*255), math.floor(c.B*255)); Hub.RefreshAura()
end)
Hub.ColorHandles[5] = Hub.MakeSlider(VisPage, "Второй (Синий) G", 0, 255, 160, function(v)
    local c = Hub.VisCfg.Color2
    Hub.VisCfg.Color2 = C(math.floor(c.R*255), v, math.floor(c.B*255)); Hub.RefreshAura()
end)
Hub.ColorHandles[6] = Hub.MakeSlider(VisPage, "Второй (Синий) B", 0, 255, 255, function(v)
    local c = Hub.VisCfg.Color2
    Hub.VisCfg.Color2 = C(math.floor(c.R*255), math.floor(c.G*255), v); Hub.RefreshAura()
end)

Hub.MakeSlider(VisPage, "Размер частиц / ауры", 0.5, 5, 2.2, function(v) Hub.VisCfg.Size = v; Hub.RefreshAura() end)
Hub.MakeSlider(VisPage, "Плотность частиц", 10, 150, 40, function(v) Hub.VisCfg.Density = v; Hub.RefreshAura() end)
Hub.MakeSlider(VisPage, "Радиус света (PointLight)", 5, 45, 18, function(v) Hub.VisCfg.LightRange = v; Hub.RefreshAura() end)
Hub.MakeToggle(VisPage, "Аура на других игроках", false, function(v) Hub.VisCfg.Others = v; Hub.RefreshAura() end)

Hub.MakeSection(VisPage, "Мир, свет и эффекты")
Hub.MakeToggle(VisPage, "Пыль вокруг камеры (цвет ауры)", false, function(v) Hub.VisCfg.WorldDust = v; Hub.RefreshAura() end)
Hub.MakeToggle(VisPage, "Bloom (неоновое свечение)", true, function(v) Hub.VisState.Bloom = v; bloom.Enabled = v end)
Hub.MakeToggle(VisPage, "Fullbright (яркий мир)", false, function(v) Hub.VisState.Fullbright = v; ApplyFullbright() end)
Hub.MakeSlider(VisPage, "Насыщенность (Saturation)", -100, 100, 0, function(v) Hub.VisState.Saturation = v; cc.Saturation = v / 100 end)
Hub.MakeSlider(VisPage, "Контраст (Contrast)", -100, 100, 0, function(v) Hub.VisState.Contrast = v; cc.Contrast = v / 100 end)

Hub.MakeButton(VisPage, "🌆 Пресет света: Default", function() ApplyPreset("Default"); Hub.Notify("Свет: Default") end)
Hub.MakeButton(VisPage, "🌆 Пресет света: Neon", function() ApplyPreset("Neon"); Hub.Notify("Свет: Neon") end)
Hub.MakeButton(VisPage, "🌆 Пресет света: Dark", function() ApplyPreset("Dark"); Hub.Notify("Свет: Dark") end)
Hub.MakeButton(VisPage, "🌆 Пресет света: Sunset", function() ApplyPreset("Sunset"); Hub.Notify("Свет: Sunset") end)
Hub.MakeButton(VisPage, "🌆 Пресет света: Bright", function() ApplyPreset("Bright"); Hub.Notify("Свет: Bright") end)
-- ================= CHUNK 4 =================
local ThemePage = Hub.MakePage("Theme")
local SettingsPage = Hub.MakePage("Settings")

function Hub.RebuildPattern()
    local layer = Hub.PatternLayer
    layer:ClearAllChildren()
    local th = Hub.CurrentTheme; if not th then return end
    local pat = th.Pattern
    if pat == "none" then return end
    if pat == "dots" then
        local cols, rows = 9, 6
        for x = 0, cols-1 do
            for y = 0, rows-1 do
                local d = New("Frame", {Parent=layer, Size=UDim2.new(0,4,0,4), Position=UDim2.new((x+0.5)/cols,-2,(y+0.5)/rows,-2), BackgroundColor3=th.Accent, BackgroundTransparency=0.82, BorderSizePixel=0})
                New("UICorner", {CornerRadius=UDim.new(1,0), Parent=d})
            end
        end
    elseif pat == "lines" then
        for i = 0, 12 do
            New("Frame", {
                Parent=layer, Size=UDim2.new(0,1600,0,1), AnchorPoint=Vector2.new(0.5,0.5),
                Position=UDim2.new(-0.3 + i*0.11, 0, 1.3 - i*0.11, 0),
                BackgroundColor3=th.Accent, BackgroundTransparency=0.86, BorderSizePixel=0, Rotation=45
            })
        end
    elseif pat == "stars" then
        local rng = Random.new(1337)
        for i = 1, 16 do
            local trans = rng:NextNumber(0.15, 0.6)
            local lbl = New("TextLabel", {
                Parent=layer, Size=UDim2.new(0,14,0,14),
                Position=UDim2.new(rng:NextNumber(0,0.95), 8, rng:NextNumber(0,0.9), 8),
                BackgroundTransparency=1, Text=(i % 2 == 0) and "✦" or "✧",
                Font=Enum.Font.GothamBold, TextScaled=true,
                TextColor3=(i % 3 == 0) and th.Accent or th.Accent2,
                TextTransparency=trans, Rotation=rng:NextNumber(-40,40)
            })
            lbl:SetAttribute("Phase", rng:NextNumber(0, 6.28))
            lbl:SetAttribute("BaseTrans", trans)
        end
    end
end

Hub.ThemeCards = {}
function Hub.ApplyTheme(idx)
    Hub.ThemeIndex = idx
    local th = Hub.Themes[idx]
    Hub.CurrentTheme = th
    Window.BackgroundColor3 = th.Bg1
    Window.BackgroundTransparency = Hub.WindowTrans
    WinGrad.Color = ColorSequence.new(th.Bg1, th.Bg2)
    WinStroke.Color = th.Stroke
    WinStroke.Thickness = th.StrokeW
    WinCorner.CornerRadius = UDim.new(0, th.Corner)
    Glow.ImageColor3 = th.Accent2
    TitleLabel.TextColor3 = th.Accent
    MinBtn.BackgroundColor3 = th.Light and C(220,70,80) or C(255,70,90)
    TabBar.BackgroundColor3 = th.Light and C(210,220,235) or C(0,0,0)
    Orb.BackgroundColor3 = th.Bg2
    Orb.TextColor3 = th.Accent
    OrbStroke.Color = th.Stroke
    OrbGrad.Color = ColorSequence.new(th.Accent2, th.Accent)

    for obj, role in pairs(Hub.Role) do
        if obj and obj.Parent then
            if role == "panel" then
                obj.BackgroundColor3 = th.PanelColor
                obj.BackgroundTransparency = th.PanelTrans
            elseif role == "panelstroke" then
                obj.Color = th.Stroke
            elseif role == "text" then
                obj.TextColor3 = th.Text
            elseif role == "section" or role == "accenttext" then
                obj.TextColor3 = th.Accent
            elseif role == "sliderfill" then
                local g = obj:FindFirstChildOfClass("UIGradient")
                if g then g.Color = ColorSequence.new(th.Accent2, th.Accent) end
            elseif role == "sliderbg" then
                obj.BackgroundColor3 = th.Light and C(212,220,234) or C(35,45,65)
            elseif role == "buttonbg" then
                local g = obj:FindFirstChildOfClass("UIGradient")
                if g then g.Color = ColorSequence.new(th.Accent2, th.Accent2:Lerp(th.Bg1, 0.35)) end
                local s = obj:FindFirstChildOfClass("UIStroke")
                if s then s.Color = th.Stroke end
            elseif role == "buttontext" then
                obj.TextColor3 = th.Light and C(15,20,35) or C(255,255,255)
            end
        end
    end

    for i, b in ipairs(Hub.Blobs) do b.img.ImageColor3 = th.Blobs[(i-1)%3+1] end
    Hub.RebuildPattern()
    for _, fn in ipairs(Hub.TogglesRefresh) do pcall(fn) end
    if Hub.ThemeCards then
        for i, data in ipairs(Hub.ThemeCards) do
            data.Stroke.Transparency = (i == idx) and 0 or 0.6
            data.Stroke.Thickness = (i == idx) and 2.5 or 1.5
        end
    end
    if Hub.SelectTab then Hub.SelectTab(Hub.ActiveTab) end
end

Hub.MakeSection(ThemePage, "Темы оформления ("..#Hub.Themes..") — нажми для применения")
for i, th in ipairs(Hub.Themes) do
    local card = New("TextButton", {Parent=ThemePage, Size=UDim2.new(1,-6,0,36), BackgroundColor3=th.Bg2, Text="", AutoButtonColor=false, LayoutOrder=Hub.NextOrder(ThemePage)})
    New("UICorner", {CornerRadius=UDim.new(0,9), Parent=card})
    New("UIGradient", {Rotation=45, Color=ColorSequence.new(th.Bg1, th.Bg2), Parent=card})
    local stroke = New("UIStroke", {Thickness=1.5, Color=th.Stroke, Parent=card})
    New("TextLabel", {Parent=card, Size=UDim2.new(1,-150,1,0), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, Text=i..". "..th.Name, Font=Enum.Font.GothamBold, TextSize=13, TextColor3=th.Text, TextXAlignment=Enum.TextXAlignment.Left})
    New("TextLabel", {Parent=card, Size=UDim2.new(0,44,0,16), Position=UDim2.new(1,-106,0.5,-8), BackgroundTransparency=1, Text=th.Style, Font=Enum.Font.GothamMedium, TextSize=10, TextColor3=th.SubText})
    New("Frame", {Parent=card, Size=UDim2.new(0,22,0,12), Position=UDim2.new(1,-54,0.5,-6), BackgroundColor3=th.Accent, BorderSizePixel=0}, {New("UICorner", {CornerRadius=UDim.new(1,0)})})
    New("Frame", {Parent=card, Size=UDim2.new(0,22,0,12), Position=UDim2.new(1,-28,0.5,-6), BackgroundColor3=th.Accent2, BorderSizePixel=0}, {New("UICorner", {CornerRadius=UDim.new(1,0)})})
    card.MouseButton1Click:Connect(function()
        Hub.ApplyTheme(i)
        Hub.Notify("Тема: "..th.Name)
    end)
    Hub.ThemeCards[i] = {Card=card, Stroke=stroke}
end

Hub.MakeSection(SettingsPage, "Настройки меню")
Hub.MakeSlider(SettingsPage, "Масштаб меню (%)", 70, 130, 100, function(v) WinScale.Scale = v / 100 end)
Hub.MakeSlider(SettingsPage, "Прозрачность фона (%)", 0, 50, 0, function(v)
    Hub.WindowTrans = v / 100
    if Window.Visible then Window.BackgroundTransparency = Hub.WindowTrans end
end)
Hub.MakeSlider(SettingsPage, "Размер плавающего кружка", 36, 80, 52, function(v)
    Hub.OrbSize = v
    if not Orb.Visible then Orb.Size = UDim2.new(0, v, 0, v) end
end)
Hub.MakeToggle(SettingsPage, "Плавные анимации", true, function(v) Hub.Animations = v end)
Hub.MakeButton(SettingsPage, "Центрировать меню", function() Window.Position = UDim2.new(0.5,0,0.5,0) end)

function Hub.Unload()
    Hub.Alive = false
    pcall(function() ScreenGui:Destroy() end)
    pcall(function() if Hub.Bloom then Hub.Bloom:Destroy() end end)
    pcall(function() if Hub.CC then Hub.CC:Destroy() end end)
    if Hub.OrigLighting then
        Lighting.Ambient = Hub.OrigLighting.Ambient
        Lighting.OutdoorAmbient = Hub.OrigLighting.OutdoorAmbient
        Lighting.Brightness = Hub.OrigLighting.Brightness
        Lighting.ClockTime = Hub.OrigLighting.ClockTime
    end
    for _, plr in ipairs(Players:GetPlayers()) do pcall(function() Hub.DestroyAura(plr) end) end
end
Hub.MakeButton(SettingsPage, "🗑 Выгрузить скрипт", function() Hub.Unload() end)

-- Вкладки
local TabMap = {Main=MainPage, Visuals=VisPage, Theme=ThemePage, Settings=SettingsPage}
local TabBtns = {}
function Hub.SelectTab(name)
    Hub.ActiveTab = name
    for n, page in pairs(TabMap) do page.Visible = (n == name) end
    local th = Hub.CurrentTheme or Hub.Themes[1]
    for n, btn in pairs(TabBtns) do
        local on = (n == name)
        Hub.Tween(btn, 0.15, {
            BackgroundColor3 = on and th.Accent or (th.Light and C(210,220,235) or C(25,35,55)),
            TextColor3 = on and (th.Light and C(255,255,255) or C(15,20,35)) or th.Text
        })
    end
end

for idx, name in ipairs({"Main", "Visuals", "Theme", "Settings"}) do
    local b = New("TextButton", {Parent=TabBar, Size=UDim2.new(0,92,0,26), BackgroundColor3=C(25,35,55), Text=name, Font=Enum.Font.GothamBold, TextSize=12, TextColor3=C(220,235,255), AutoButtonColor=false, ZIndex=13, LayoutOrder=idx})
    New("UICorner", {CornerRadius=UDim.new(0,7), Parent=b})
    b.MouseButton1Click:Connect(function() Hub.SelectTab(name) end)
    TabBtns[name] = b
end

-- Главный цикл
task.spawn(function()
    local lastSpeedOn = false
    local afkTimer, nocAcc, auraAcc, patAcc, rbAcc = 0, 0, 0, 0, 0
    while Hub.Alive and ScreenGui.Parent do
        local dt = task.wait(0.03)
        if not Hub.Alive then break end
        local char, hum, hrp = Hub.GetChar(), Hub.GetHum(), Hub.GetHRP()

        if Hub.State.SpeedEnabled and hum and not Hub.State.FlyEnabled then
            if hum.WalkSpeed ~= Hub.State.SpeedValue then hum.WalkSpeed = Hub.State.SpeedValue end
            if hrp and hum.FloorMaterial ~= Enum.Material.Air and hum.MoveDirection.Magnitude < 0.05 then
                local v = hrp.AssemblyLinearVelocity
                if math.abs(v.X) > 0.5 or math.abs(v.Z) > 0.5 then
                    hrp.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
                end
            end
        end
        if lastSpeedOn and not Hub.State.SpeedEnabled and hum and not Hub.State.FlyEnabled then
            hum.WalkSpeed = 16
            if hrp then local v = hrp.AssemblyLinearVelocity; hrp.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0) end
        end
        lastSpeedOn = Hub.State.SpeedEnabled

        if Hub.State.JumpEnabled and hum and not Hub.State.FlyEnabled then
            hum.UseJumpPower = true
            if hum.JumpPower ~= Hub.State.JumpValue then hum.JumpPower = Hub.State.JumpValue end
        end

        if Hub.State.GodMode and hum then
            if hum.MaxHealth < 1e8 then hum.MaxHealth = 1e9 end
            if hum.Health < 1e8 then hum.Health = 1e9 end
        end

        nocAcc += dt
        if nocAcc >= 0.1 then
            nocAcc = 0
            if char then
                local wantCollide = not Hub.State.Noclip
                for _, p in ipairs(char:GetDescendants()) do
                    if p:IsA("BasePart") and p.CanCollide ~= wantCollide then p.CanCollide = wantCollide end
                end
            end
        end

        if Hub.State.FlyEnabled then Hub.UpdateFly() end

        if Hub.State.AntiAfk then
            afkTimer += dt
            if afkTimer >= 20 then
                afkTimer = 0
                pcall(function()
                    local vu = game:GetService("VirtualUser")
                    vu:CaptureController()
                    vu:ClickButton1(Vector2.new(0,0))
                end)
            end
        end

        auraAcc += dt
        if auraAcc >= 0.12 then
            auraAcc = 0
            Hub.UpdateAura()
        end

        local t = tick()
        if Window.Visible then
            for _, b in ipairs(Hub.Blobs) do
                local x = 0.5 + math.sin(t * b.sx + b.phase) * b.ax
                local y = 0.5 + math.cos(t * b.sy * 0.8 + b.phase * 1.4) * b.ay
                b.img.Position = UDim2.new(x, 0, y, 0)
            end
            local th = Hub.CurrentTheme
            if th then
                WinGrad.Rotation = (WinGrad.Rotation + th.GradientSpeed * 55 * dt) % 360
                patAcc += dt
                if patAcc >= 0.05 then
                    patAcc = 0
                    for _, c in ipairs(Hub.PatternLayer:GetChildren()) do
                        local ph = c:GetAttribute("Phase")
                        if ph then
                            local bt = c:GetAttribute("BaseTrans") or 0.4
                            c.TextTransparency = math.clamp(bt + math.sin(t * 2 + ph) * 0.25, 0, 1)
                        end
                    end
                end
                if th.Rainbow then
                    rbAcc += dt
                    if rbAcc >= 0.08 then
                        rbAcc = 0
                        local c1 = Color3.fromHSV((t * 0.07) % 1, 0.85, 1)
                        local c2 = Color3.fromHSV((t * 0.07 + 0.35) % 1, 0.85, 1)
                        WinStroke.Color = c1
                        OrbGrad.Color = ColorSequence.new(c2, c1)
                        for i, b in ipairs(Hub.Blobs) do
                            b.img.ImageColor3 = (i % 2 == 0) and c1 or c2
                        end
                        for obj, role in pairs(Hub.Role) do
                            if obj and obj.Parent then
                                if role == "section" or role == "accenttext" then
                                    obj.TextColor3 = c1
                                elseif role == "sliderfill" then
                                    local g = obj:FindFirstChildOfClass("UIGradient")
                                    if g then g.Color = ColorSequence.new(c2, c1) end
                                elseif role == "buttonbg" then
                                    local g = obj:FindFirstChildOfClass("UIGradient")
                                    if g then g.Color = ColorSequence.new(c2, c2:Lerp(th.Bg1, 0.35)) end
                                end
                            end
                        end
                    end
                end
            end
        end

        if Orb.Visible then
            local s = Hub.OrbSize + math.sin(t * 3) * 2
            Orb.Size = UDim2.new(0, s, 0, s)
        end
    end
end)

Hub.ApplyTheme(1)
task.spawn(function()
    task.wait(0.4)
    Hub.RefreshAura()
end)
Hub.Notify("Aura Speed Hub загружен!")