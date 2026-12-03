--========================================================
-- INFERNITY HUB | EXECUTOR EDITION
-- GUI standalone | Visual demonstrativo
--========================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer

local C = {
    BG = Color3.fromRGB(25, 21, 24),
    Sidebar = Color3.fromRGB(29, 25, 28),
    Panel = Color3.fromRGB(38, 32, 36),
    Header = Color3.fromRGB(49, 39, 44),
    Red = Color3.fromRGB(255, 83, 105),
    RedDark = Color3.fromRGB(190, 48, 68),
    White = Color3.fromRGB(245, 237, 240),
    Gray = Color3.fromRGB(157, 145, 151)
}

-- GUI ROOT
local old
pcall(function()
    old = CoreGui:FindFirstChild("InfernityHub")
end)
if old then old:Destroy() end

local Root
if typeof(gethui) == "function" then
    local success, result = pcall(gethui)
    if success then Root = result end
end
if not Root then Root = CoreGui end

local GUI = Instance.new("ScreenGui")
GUI.Name = "InfernityHub"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = Root

local function New(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj, radius)
    New("UICorner", {CornerRadius = UDim.new(0, radius)}, obj)
end

local function Stroke(obj, color, thickness, transparency)
    return New("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = transparency or 0
    }, obj)
end

local function Label(parent, value, size, color, bold)
    return New("TextLabel", {
        BackgroundTransparency = 1,
        Text = value,
        TextColor3 = color or C.White,
        TextSize = size or 12,
        Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Size = UDim2.new(1, 0, 1, 0)
    }, parent)
end

local function Animate(obj, props, time)
    TweenService:Create(
        obj,
        TweenInfo.new(time or 0.2, Enum.EasingStyle.Quart),
        props
    ):Play()
end

-- MAIN WINDOW
local Main = New("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(850, 510),
    Position = UDim2.new(0.5, -425, 0.5, -255),
    BackgroundColor3 = C.BG,
    BackgroundTransparency = 0.04,
    BorderSizePixel = 0,
    ClipsDescendants = false
}, GUI)

Corner(Main, 17)
local Border = Stroke(Main, C.Red, 1.5, 0.15)

New("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 34, 41)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(19, 17, 20))
    }),
    Rotation = 35
}, Main)

local Shadow = New("Frame", {
    Size = UDim2.new(1, 18, 1, 18),
    Position = UDim2.fromOffset(-9, -5),
    BackgroundColor3 = C.Red,
    BackgroundTransparency = 0.94,
    ZIndex = 0
}, Main)
Corner(Shadow, 22)

-- DRAG
local Drag = New("TextButton", {
    Size = UDim2.new(1, -150, 0, 65),
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
    Active = true,
    ZIndex = 5
}, Main)

local dragging, dragStart, startPos = false, nil, nil

Drag.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- SIDEBAR
local Sidebar = New("Frame", {
    Size = UDim2.new(0, 145, 1, -2),
    Position = UDim2.fromOffset(1, 1),
    BackgroundColor3 = C.Sidebar,
    BackgroundTransparency = 0.04,
    BorderSizePixel = 0
}, Main)
Corner(Sidebar, 16)

local Logo = Label(Sidebar, "♟  Infernity Hub", 13, C.Red, true)
Logo.Position = UDim2.fromOffset(13, 12)
Logo.Size = UDim2.new(1, -20, 0, 38)

local CatTitle = Label(Sidebar, "Categorias", 11, C.Gray, false)
CatTitle.Position = UDim2.fromOffset(13, 58)
CatTitle.Size = UDim2.new(1, -20, 0, 20)

local SideList = New("Frame", {
    Position = UDim2.fromOffset(8, 84),
    Size = UDim2.new(1, -16, 1, -145),
    BackgroundTransparency = 1
}, Sidebar)

New("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder
}, SideList)

local Profile = New("Frame", {
    Position = UDim2.new(0, 8, 1, -53),
    Size = UDim2.new(1, -16, 0, 43),
    BackgroundColor3 = C.Panel
}, Sidebar)
Corner(Profile, 9)

local Avatar = New("ImageLabel", {
    Position = UDim2.fromOffset(5, 5),
    Size = UDim2.fromOffset(33, 33),
    BackgroundColor3 = C.Header,
    Image = ""
}, Profile)
Corner(Avatar, 50)

task.spawn(function()
    local ok, image = pcall(function()
        return Players:GetUserThumbnailAsync(
            LP.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size100x100
        )
    end)
    if ok then Avatar.Image = image end
end)

local ProfileName = Label(Profile, LP.DisplayName, 10, C.White, true)
ProfileName.Position = UDim2.fromOffset(44, 3)
ProfileName.Size = UDim2.new(1, -48, 0, 18)

local ProfileInfo = Label(Profile, "Infernity Hub", 9, C.Gray)
ProfileInfo.Position = UDim2.fromOffset(44, 20)
ProfileInfo.Size = UDim2.new(1, -48, 0, 15)

-- TOPBAR
local Topbar = New("Frame", {
    Position = UDim2.fromOffset(145, 0),
    Size = UDim2.new(1, -145, 0, 62),
    BackgroundTransparency = 1
}, Main)

local Tabs = New("Frame", {
    Position = UDim2.fromOffset(12, 8),
    Size = UDim2.new(1, -225, 0, 44),
    BackgroundTransparency = 1
}, Topbar)

New("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 5)
}, Tabs)

local Search = New("TextBox", {
    Position = UDim2.new(1, -190, 0, 14),
    Size = UDim2.fromOffset(175, 33),
    BackgroundColor3 = C.Panel,
    PlaceholderText = "⌕   Buscar Função",
    PlaceholderColor3 = C.Gray,
    Text = "",
    TextColor3 = C.White,
    TextSize = 11,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, Topbar)
Corner(Search, 8)

-- CONTENT
local Content = New("Frame", {
    Position = UDim2.fromOffset(157, 68),
    Size = UDim2.new(1, -170, 1, -82),
    BackgroundTransparency = 1
}, Main)

local Categories = {
    {name = "Tab Exemplo", icon = "♟"},
    {name = "Tab Exemplo 2", icon = "◈"},
    {name = "Tab Exemplo 3", icon = "♙"},
    {name = "Tab Exemplo 4", icon = "⚙"},
    {name = "Tab Exemplo 5", icon = "☰"}
}

local Pages, SideButtons, TabButtons = {}, {}, {}
local CurrentPage

-- GROUPBOX
local function Group(parent, title)
    local Box = New("Frame", {
        BackgroundColor3 = C.Panel,
        BackgroundTransparency = 0.10,
        BorderSizePixel = 0,
        ClipsDescendants = true
    }, parent)
    Corner(Box, 12)
    Stroke(Box, C.Header, 1, 0.45)

    New("UIGradient", {
        Color = ColorSequence.new(
            Color3.fromRGB(46, 36, 41),
            Color3.fromRGB(29, 25, 28)
        ),
        Rotation = 90
    }, Box)

    local Header = New("Frame", {
        Size = UDim2.new(1, 0, 0, 36),
        BackgroundColor3 = C.Header,
        BackgroundTransparency = 0.08
    }, Box)
    Corner(Header, 10)

    local Icon = Label(Header, "♟", 13, C.Red, true)
    Icon.Position = UDim2.fromOffset(11, 0)
    Icon.Size = UDim2.fromOffset(19, 36)

    local Title = Label(Header, title, 12, C.White, true)
    Title.Position = UDim2.fromOffset(33, 0)
    Title.Size = UDim2.new(1, -40, 1, 0)

    local Body = New("ScrollingFrame", {
        Position = UDim2.fromOffset(12, 43),
        Size = UDim2.new(1, -24, 1, -49),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = C.Red,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new()
    }, Box)

    New("UIListLayout", {
        Padding = UDim.new(0, 5),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, Body)

    return Box, Body
end

-- BUTTON
local function Button(parent, title, callback)
    local B = New("TextButton", {
        Size = UDim2.new(1, 0, 0, 27),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = C.White,
        TextSize = 11,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    }, parent)

    B.MouseEnter:Connect(function() B.TextColor3 = C.Red end)
    B.MouseLeave:Connect(function() B.TextColor3 = C.White end)
    B.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)
    return B
end

-- CHECKBOX
local function Toggle(parent, title, default, callback)
    local enabled = default or false
    local Row = New("Frame", {
        Size = UDim2.new(1, 0, 0, 27),
        BackgroundTransparency = 1
    }, parent)

    local Name = Label(Row, title, 11, C.White, true)
    Name.Size = UDim2.new(1, -35, 1, 0)

    local CheckBox = New("Frame", {
        Size = UDim2.fromOffset(21, 21),
        Position = UDim2.new(1, -21, 0, 2),
        BackgroundColor3 = C.Header
    }, Row)
    Corner(CheckBox, 6)

    local Check = Label(CheckBox, "✓", 14, C.White, true)
    Check.TextXAlignment = Enum.TextXAlignment.Center

    local Click = New("TextButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = ""
    }, Row)

    local function Update()
        CheckBox.BackgroundColor3 = enabled and C.Red or C.Header
        Check.Visible = enabled
    end

    Click.MouseButton1Click:Connect(function()
        enabled = not enabled
        Update()
        if callback then callback(enabled) end
    end)

    Update()
    return Row
end

-- SLIDER
local function Slider(parent, title, min, max, default, callback)
    local value = default or min
    local Row = New("Frame", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1
    }, parent)

    local Name = Label(Row, title, 11, C.White, true)
    Name.Size = UDim2.new(0.7, 0, 0, 17)

    local Number = Label(Row, tostring(value), 11, C.White, true)
    Number.Size = UDim2.new(0, 35, 0, 17)
    Number.Position = UDim2.new(1, -35, 0, 0)
    Number.TextXAlignment = Enum.TextXAlignment.Right

    local Track = New("Frame", {
        Position = UDim2.fromOffset(0, 25),
        Size = UDim2.new(1, -42, 0, 5),
        BackgroundColor3 = C.Header
    }, Row)
    Corner(Track, 5)

    local percent = (value - min) / (max - min)
    local Fill = New("Frame", {
        Size = UDim2.new(percent, 0, 1, 0),
        BackgroundColor3 = C.Red
    }, Track)
    Corner(Fill, 5)

    local Knob = New("Frame", {
        Size = UDim2.fromOffset(11, 11),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(percent, 0, 0.5, 0),
        BackgroundColor3 = C.Red
    }, Track)
    Corner(Knob, 10)

    local active = false
    local function Update(x)
        local p = math.clamp(
            (x - Track.AbsolutePosition.X) / Track.AbsoluteSize.X,
            0, 1
        )
        value = math.floor(min + (max - min) * p)
        Fill.Size = UDim2.new(p, 0, 1, 0)
        Knob.Position = UDim2.new(p, 0, 0.5, 0)
        Number.Text = tostring(value)
        if callback then callback(value) end
    end

    Track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            active = true
            Update(input.Position.X)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if active and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            Update(input.Position.X)
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            active = false
        end
    end)

    return Row
end

-- TEXTBOX
local function TextBox(parent, title, callback)
    local Row = New("Frame", {
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1
    }, parent)

    local Name = Label(Row, title, 11, C.Gray)
    Name.Size = UDim2.new(1, 0, 0, 16)

    local Input = New("TextBox", {
        Position = UDim2.fromOffset(0, 17),
        Size = UDim2.new(1, 0, 0, 21),
        BackgroundColor3 = C.Header,
        Text = "",
        PlaceholderText = "Digite Aqui...",
        PlaceholderColor3 = C.Gray,
        TextColor3 = C.White,
        TextSize = 10,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false
    }, Row)
    Corner(Input, 5)

    Input.FocusLost:Connect(function()
        if callback then callback(Input.Text) end
    end)
    return Row
end

-- DROPDOWN
local function Dropdown(parent, title, options, callback)
    local index = 1
    local B = New("TextButton", {
        Size = UDim2.new(1, 0, 0, 27),
        BackgroundTransparency = 1,
        Text = title .. "       " .. options[index] .. "  ▾",
        TextColor3 = C.Gray,
        TextSize = 11,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    }, parent)

    B.MouseButton1Click:Connect(function()
        index = index % #options + 1
        B.Text = title .. "       " .. options[index] .. "  ▾"
        if callback then callback(options[index]) end
    end)
    return B
end

-- PAGES
local function BuildPage(name)
    local Page = New("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = C.Red,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(),
        Visible = false
    }, Content)

    New("UIGridLayout", {
        CellSize = UDim2.new(0.5, -6, 0, 260),
        CellPadding = UDim2.fromOffset(10, 10),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, Page)

    Pages[name] = Page

    for i = 1, 4 do
        local _, Body = Group(Page, "Groupbox Exemplo")

        Button(Body, "Botão Exemplo", function()
            print("Infernity Hub: Botão " .. i)
        end)

        Toggle(Body, "Checkbox Exemplo", i == 2, function(v)
            print("Checkbox:", v)
        end)

        Slider(Body, "Slider Exemplo", 0, 200, 120)
        Slider(Body, "Slider Exemplo", 0, 200, 120)
        TextBox(Body, "TextBox Exemplo")

        Dropdown(Body, "Combobox Exemplo", {
            "Opinião 1", "Opinião 2", "Opinião 3"
        })
    end
end

-- NAVIGATION
local function SelectPage(name)
    CurrentPage = name

    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end

    for pageName, button in pairs(SideButtons) do
        local active = pageName == name
        Animate(button, {
            BackgroundColor3 = active and C.RedDark or C.Sidebar
        })

        local icon = button:FindFirstChild("Icon")
        local text = button:FindFirstChild("NameLabel")
        if icon then icon.TextColor3 = active and C.White or C.Gray end
        if text then text.TextColor3 = active and C.White or C.Gray end
    end

    for pageName, data in pairs(TabButtons) do
        local active = pageName == name
        data.Button.TextColor3 = active and C.White or C.Gray
        data.Line.Visible = active
    end
end

-- CREATE TABS
for i, item in ipairs(Categories) do
    local name = item.name
    BuildPage(name)

    local Side = New("TextButton", {
        Name = name,
        Size = UDim2.new(1, 0, 0, 35),
        BackgroundColor3 = C.Sidebar,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = i
    }, SideList)
    Corner(Side, 8)

    local Icon = Label(Side, item.icon, 15, C.Gray, true)
    Icon.Name = "Icon"
    Icon.Position = UDim2.fromOffset(7, 0)
    Icon.Size = UDim2.fromOffset(25, 35)
    Icon.TextXAlignment = Enum.TextXAlignment.Center

    local Name = Label(Side, name, 10, C.Gray, false)
    Name.Name = "NameLabel"
    Name.Position = UDim2.fromOffset(36, 0)
    Name.Size = UDim2.new(1, -40, 1, 0)

    SideButtons[name] = Side
    Side.MouseButton1Click:Connect(function()
        SelectPage(name)
    end)

    local Tab = New("TextButton", {
        Name = name,
        Size = UDim2.fromOffset(105, 42),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.Gray,
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false,
        LayoutOrder = i
    }, Tabs)

    local Line = New("Frame", {
        Position = UDim2.new(0.25, 0, 1, -2),
        Size = UDim2.new(0.5, 0, 0, 3),
        BackgroundColor3 = C.Red,
        Visible = false
    }, Tab)
    Corner(Line, 5)

    TabButtons[name] = {Button = Tab, Line = Line}
    Tab.MouseButton1Click:Connect(function()
        SelectPage(name)
    end)
end

-- SEARCH
Search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(Search.Text)

    for _, page in pairs(Pages) do
        for _, group in ipairs(page:GetChildren()) do
            if group:IsA("Frame") then
                local found = query == ""
                for _, obj in ipairs(group:GetDescendants()) do
                    if obj:IsA("TextLabel") or obj:IsA("TextButton") then
                        if string.find(string.lower(obj.Text), query, 1, true) then
                            found = true
                            break
                        end
                    end
                end
                group.Visible = found
            end
        end
    end
end)

-- CLOSE / OPEN
local Close = New("TextButton", {
    Size = UDim2.fromOffset(25, 25),
    Position = UDim2.new(1, -32, 0, 7),
    BackgroundColor3 = C.RedDark,
    Text = "×",
    TextColor3 = C.White,
    TextSize = 18,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = false
}, Topbar)
Corner(Close, 7)

local Open = New("TextButton", {
    Size = UDim2.fromOffset(46, 46),
    Position = UDim2.new(0, 18, 0.5, -23),
    BackgroundColor3 = C.Panel,
    Text = "♟",
    TextColor3 = C.Red,
    TextSize = 22,
    Font = Enum.Font.GothamBold,
    Visible = false
}, GUI)
Corner(Open, 12)
Stroke(Open, C.Red, 1.5, 0.1)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    Open.Visible = true
end)

Open.MouseButton1Click:Connect(function()
    Main.Visible = true
    Open.Visible = false
end)

-- RED GLOW
task.spawn(function()
    while GUI.Parent do
        Animate(Border, {Transparency = 0.45, Thickness = 2}, 1.2)
        task.wait(1.2)
        Animate(Border, {Transparency = 0.12, Thickness = 1.4}, 1.2)
        task.wait(1.2)
    end
end)

SelectPage(Categories[1].name)
print("[INFERNITY HUB] Interface carregada!")
