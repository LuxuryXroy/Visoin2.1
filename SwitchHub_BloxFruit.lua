-- ╔══════════════════════════════════════════════════╗
-- ║      Switch Hub | Blox Fruit                     ║
-- ║      Vision 2.1 | By - ObilSenPai               ║
-- ╚══════════════════════════════════════════════════╝

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ════════════════════════════════
--  Helpers
-- ════════════════════════════════
local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do obj[k] = v end
    if parent then obj.Parent = parent end
    return obj
end

local function corner(radius, parent)
    return make("UICorner", {CornerRadius = UDim.new(0, radius)}, parent)
end

local function stroke(color, thickness, parent)
    return make("UIStroke", {Color = color, Thickness = thickness}, parent)
end

-- ════════════════════════════════
--  ScreenGui
-- ════════════════════════════════
local ScreenGui = make("ScreenGui", {
    Name            = "SwitchHub",
    ResetOnSpawn    = false,
    ZIndexBehavior  = Enum.ZIndexBehavior.Sibling,
    DisplayOrder    = 999,
}, playerGui)

-- ════════════════════════════════
--  Toggle Button (top-left)
-- ════════════════════════════════
local ToggleBtn = make("TextButton", {
    Name              = "ToggleBtn",
    Size              = UDim2.new(0, 46, 0, 46),
    Position          = UDim2.new(0, 12, 0, 12),
    BackgroundColor3  = Color3.fromRGB(28, 120, 55),
    Text              = "☘",
    TextSize          = 24,
    TextColor3        = Color3.fromRGB(255, 255, 255),
    Font              = Enum.Font.GothamBold,
    ZIndex            = 20,
    AutoButtonColor   = false,
}, ScreenGui)
corner(10, ToggleBtn)
stroke(Color3.fromRGB(50, 180, 90), 1.5, ToggleBtn)

-- ════════════════════════════════
--  Main Window
-- ════════════════════════════════
local MainFrame = make("Frame", {
    Name             = "MainFrame",
    Size             = UDim2.new(0, 880, 0, 580),
    Position         = UDim2.new(0.5, -440, 0.5, -290),
    BackgroundColor3 = Color3.fromRGB(22, 22, 28),
    BorderSizePixel  = 0,
    ClipsDescendants = true,
}, ScreenGui)
corner(12, MainFrame)
stroke(Color3.fromRGB(50, 50, 65), 1, MainFrame)

-- ════════════════════════════════
--  Title Bar
-- ════════════════════════════════
local TitleBar = make("Frame", {
    Name             = "TitleBar",
    Size             = UDim2.new(1, 0, 0, 48),
    BackgroundColor3 = Color3.fromRGB(17, 17, 22),
    BorderSizePixel  = 0,
    ZIndex           = 2,
}, MainFrame)

-- round only top corners
corner(12, TitleBar)
-- fill bottom so lower corners are square
make("Frame", {
    Size             = UDim2.new(1, 0, 0, 12),
    Position         = UDim2.new(0, 0, 1, -12),
    BackgroundColor3 = Color3.fromRGB(17, 17, 22),
    BorderSizePixel  = 0,
    ZIndex           = 2,
}, TitleBar)

-- Clover icon
make("TextLabel", {
    Size                = UDim2.new(0, 36, 0, 36),
    Position            = UDim2.new(0, 12, 0.5, -18),
    BackgroundColor3    = Color3.fromRGB(28, 120, 55),
    Text                = "☘",
    TextSize            = 22,
    TextColor3          = Color3.fromRGB(255, 255, 255),
    Font                = Enum.Font.GothamBold,
    ZIndex              = 3,
}, TitleBar)
do
    local ic = TitleBar:FindFirstChildOfClass("TextLabel")
    corner(8, ic)
end

-- Title text
make("TextLabel", {
    Size              = UDim2.new(0, 340, 1, 0),
    Position          = UDim2.new(0, 58, 0, 0),
    BackgroundTransparency = 1,
    Text              = "Switch Hub | Blox Fruit",
    TextSize          = 18,
    TextColor3        = Color3.fromRGB(240, 240, 255),
    Font              = Enum.Font.GothamBold,
    TextXAlignment    = Enum.TextXAlignment.Left,
    ZIndex            = 3,
}, TitleBar)

-- Window controls (—  □  ✕)
local function winBtn(txt, xOff, parent)
    local b = make("TextButton", {
        Size              = UDim2.new(0, 28, 0, 28),
        Position          = UDim2.new(1, xOff, 0.5, -14),
        BackgroundTransparency = 1,
        Text              = txt,
        TextSize          = 15,
        TextColor3        = Color3.fromRGB(170, 170, 185),
        Font              = Enum.Font.GothamBold,
        ZIndex            = 4,
        AutoButtonColor   = false,
    }, parent)
    return b
end

local MinBtn   = winBtn("—", -100, TitleBar)
local MaxBtn   = winBtn("□", -66,  TitleBar)
local CloseBtn = winBtn("✕", -34,  TitleBar)

-- ════════════════════════════════
--  Sidebar
-- ════════════════════════════════
local Sidebar = make("Frame", {
    Name             = "Sidebar",
    Size             = UDim2.new(0, 178, 1, -48),
    Position         = UDim2.new(0, 0, 0, 48),
    BackgroundColor3 = Color3.fromRGB(26, 26, 34),
    BorderSizePixel  = 0,
}, MainFrame)

-- thin right divider
make("Frame", {
    Size             = UDim2.new(0, 1, 1, 0),
    Position         = UDim2.new(1, -1, 0, 0),
    BackgroundColor3 = Color3.fromRGB(45, 45, 58),
    BorderSizePixel  = 0,
}, Sidebar)

local sideItems = {
    {icon = "⌂",   label = "Farming",     sel = true},
    {icon = "</>",  label = "Tools Beta",  sel = false},
    {icon = "⚙",   label = "Setting",     sel = false},
    {icon = "ⓘ",   label = "Information", sel = false},
}

local sideButtons = {}
for i, item in ipairs(sideItems) do
    local bg = item.sel and Color3.fromRGB(38, 38, 52) or Color3.fromRGB(26, 26, 34)
    local tc = item.sel and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(145, 145, 165)

    local btn = make("TextButton", {
        Name             = "Side_" .. item.label,
        Size             = UDim2.new(1, 0, 0, 50),
        Position         = UDim2.new(0, 0, 0, (i - 1) * 52),
        BackgroundColor3 = bg,
        BorderSizePixel  = 0,
        Text             = "",
        AutoButtonColor  = false,
    }, Sidebar)

    -- active left accent bar
    if item.sel then
        make("Frame", {
            Size             = UDim2.new(0, 3, 0.7, 0),
            Position         = UDim2.new(0, 0, 0.15, 0),
            BackgroundColor3 = Color3.fromRGB(60, 140, 255),
            BorderSizePixel  = 0,
        }, btn)
    end

    make("TextLabel", {
        Size              = UDim2.new(0, 30, 1, 0),
        Position          = UDim2.new(0, 16, 0, 0),
        BackgroundTransparency = 1,
        Text              = item.icon,
        TextSize          = 17,
        TextColor3        = tc,
        Font              = Enum.Font.GothamBold,
        TextXAlignment    = Enum.TextXAlignment.Center,
    }, btn)

    make("TextLabel", {
        Size              = UDim2.new(1, -56, 1, 0),
        Position          = UDim2.new(0, 52, 0, 0),
        BackgroundTransparency = 1,
        Text              = item.label,
        TextSize          = 14,
        TextColor3        = tc,
        Font              = item.sel and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextXAlignment    = Enum.TextXAlignment.Left,
    }, btn)

    sideButtons[i] = btn
end

-- ════════════════════════════════
--  Content Area
-- ════════════════════════════════
local ContentArea = make("Frame", {
    Name                  = "ContentArea",
    Size                  = UDim2.new(1, -186, 1, -90),
    Position              = UDim2.new(0, 186, 0, 56),
    BackgroundTransparency = 1,
}, MainFrame)

-- ════════════════════════════════
--  Card Factory
-- ════════════════════════════════
local CARD_W = 300
local CARD_H = 155
local GAP_X  = 18
local GAP_Y  = 16

local cardIcons = {
    AutoFruits     = "🍈",
    TeleportTime   = "🧭",
    Farming        = "👾",
    EspLocal       = "🍇",
}

local function createCard(title, subtitle, iconText, col, row)
    local px = (col - 1) * (CARD_W + GAP_X) + 10
    local py = (row - 1) * (CARD_H + GAP_Y) + 10

    local card = make("Frame", {
        Size             = UDim2.new(0, CARD_W, 0, CARD_H),
        Position         = UDim2.new(0, px, 0, py),
        BackgroundColor3 = Color3.fromRGB(32, 32, 42),
        BorderSizePixel  = 0,
    }, ContentArea)
    corner(12, card)
    stroke(Color3.fromRGB(55, 55, 72), 1, card)

    -- Icon background circle
    local iconBg = make("Frame", {
        Size             = UDim2.new(0, 48, 0, 48),
        Position         = UDim2.new(0, 12, 0, 12),
        BackgroundColor3 = Color3.fromRGB(42, 42, 58),
        BorderSizePixel  = 0,
    }, card)
    corner(24, iconBg)

    make("TextLabel", {
        Size              = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text              = iconText,
        TextSize          = 26,
        TextColor3        = Color3.fromRGB(200, 200, 220),
        Font              = Enum.Font.GothamBold,
        TextXAlignment    = Enum.TextXAlignment.Center,
    }, iconBg)

    -- Title
    make("TextLabel", {
        Size              = UDim2.new(1, -76, 0, 30),
        Position          = UDim2.new(0, 68, 0, 14),
        BackgroundTransparency = 1,
        Text              = title,
        TextSize          = 20,
        TextColor3        = Color3.fromRGB(245, 245, 255),
        Font              = Enum.Font.GothamBold,
        TextXAlignment    = Enum.TextXAlignment.Left,
        TextWrapped       = false,
    }, card)

    -- Subtitle
    make("TextLabel", {
        Size              = UDim2.new(1, -76, 0, 22),
        Position          = UDim2.new(0, 68, 0, 44),
        BackgroundTransparency = 1,
        Text              = subtitle,
        TextSize          = 12,
        TextColor3        = Color3.fromRGB(130, 130, 155),
        Font              = Enum.Font.Gotham,
        TextXAlignment    = Enum.TextXAlignment.Left,
        TextWrapped       = true,
    }, card)

    -- Click Tab button
    local btn = make("TextButton", {
        Size             = UDim2.new(1, -20, 0, 38),
        Position         = UDim2.new(0, 10, 1, -50),
        BackgroundColor3 = Color3.fromRGB(33, 110, 235),
        Text             = "Click Tab",
        TextSize         = 14,
        TextColor3       = Color3.fromRGB(255, 255, 255),
        Font             = Enum.Font.GothamBold,
        BorderSizePixel  = 0,
        AutoButtonColor  = false,
    }, card)
    corner(8, btn)

    -- Hover / Press effects
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(55, 130, 255)
        }):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(33, 110, 235)
        }):Play()
    end)
    btn.MouseButton1Down:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1), {
            BackgroundColor3 = Color3.fromRGB(22, 88, 200)
        }):Play()
    end)
    btn.MouseButton1Up:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1), {
            BackgroundColor3 = Color3.fromRGB(33, 110, 235)
        }):Play()
    end)

    return card, btn
end

-- Create 4 cards
local card1, btn1 = createCard("Auto Fruits",    "Nhật Trái/Quay/lưu trữ", "🍈", 1, 1)
local card2, btn2 = createCard("Teleport/Time",  "Dịch Chuyển/thời gian",  "🧭", 2, 1)
local card3, btn3 = createCard("Farming",         "Xương/Vua bột...",        "👾", 1, 2)
local card4, btn4 = createCard("Esp Local",       "Định vị...",              "🍇", 2, 2)

-- ════════════════════════════════
--  Bottom Bar
-- ════════════════════════════════
local BottomBar = make("Frame", {
    Name             = "BottomBar",
    Size             = UDim2.new(1, -178, 0, 38),
    Position         = UDim2.new(0, 178, 1, -38),
    BackgroundColor3 = Color3.fromRGB(17, 17, 22),
    BorderSizePixel  = 0,
}, MainFrame)

-- round only bottom-right corner
corner(12, BottomBar)
make("Frame", {
    Size             = UDim2.new(1, 0, 0.5, 0),
    BackgroundColor3 = Color3.fromRGB(17, 17, 22),
    BorderSizePixel  = 0,
}, BottomBar)
make("Frame", {
    Size             = UDim2.new(0.5, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(17, 17, 22),
    BorderSizePixel  = 0,
}, BottomBar)

-- Globe icon
make("TextLabel", {
    Size              = UDim2.new(0, 28, 0, 28),
    Position          = UDim2.new(0, 8, 0.5, -14),
    BackgroundTransparency = 1,
    Text              = "🌐",
    TextSize          = 18,
    ZIndex            = 2,
}, BottomBar)

-- Progress slot
local progSlot = make("Frame", {
    Size             = UDim2.new(0, 190, 0, 18),
    Position         = UDim2.new(0, 40, 0.5, -9),
    BackgroundColor3 = Color3.fromRGB(35, 35, 48),
    BorderSizePixel  = 0,
    ZIndex           = 2,
}, BottomBar)
corner(9, progSlot)

-- Version text
make("TextLabel", {
    Size              = UDim2.new(1, -20, 1, 0),
    Position          = UDim2.new(0, 10, 0, 0),
    BackgroundTransparency = 1,
    Text              = "Vision 2.1  |  Blox Fruit  |  By - ObilSenPai",
    TextSize          = 12,
    TextColor3        = Color3.fromRGB(185, 185, 205),
    Font              = Enum.Font.GothamSemibold,
    TextXAlignment    = Enum.TextXAlignment.Right,
    ZIndex            = 2,
}, BottomBar)

-- ════════════════════════════════
--  Dragging Logic
-- ════════════════════════════════
local dragging, dragStart, startPos
TitleBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1
    or inp.UserInputType == Enum.UserInputType.Touch then
        dragging  = true
        dragStart = inp.Position
        startPos  = MainFrame.Position
        inp.Changed:Connect(function()
            if inp.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(inp)
    if dragging and (
        inp.UserInputType == Enum.UserInputType.MouseMovement or
        inp.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = inp.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

-- ════════════════════════════════
--  Toggle UI (nút bật/tắt)
-- ════════════════════════════════
local isVisible = true

local function setVisible(v)
    isVisible = v
    if v then
        MainFrame.Visible = true
        TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 880, 0, 580)
        }):Play()
        ToggleBtn.Text       = "☘"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(28, 120, 55)
    else
        local t = TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 880, 0, 0)
        })
        t:Play()
        t.Completed:Connect(function()
            if not isVisible then MainFrame.Visible = false end
        end)
        ToggleBtn.Text       = "▶"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    end
end

ToggleBtn.MouseButton1Click:Connect(function()
    setVisible(not isVisible)
end)

-- Close button hides the window
CloseBtn.MouseButton1Click:Connect(function()
    setVisible(false)
end)

-- Minimize (just toggle)
MinBtn.MouseButton1Click:Connect(function()
    setVisible(false)
end)

-- ════════════════════════════════
--  Sidebar selection highlight
-- ════════════════════════════════
for i, btn in ipairs(sideButtons) do
    btn.MouseButton1Click:Connect(function()
        for j, b in ipairs(sideButtons) do
            b.BackgroundColor3 = (i == j)
                and Color3.fromRGB(38, 38, 52)
                or  Color3.fromRGB(26, 26, 34)
        end
    end)
end

-- ════════════════════════════════
--  Toggle button hover effect
-- ════════════════════════════════
ToggleBtn.MouseEnter:Connect(function()
    if isVisible then
        TweenService:Create(ToggleBtn, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(38, 160, 72)
        }):Play()
    end
end)
ToggleBtn.MouseLeave:Connect(function()
    if isVisible then
        TweenService:Create(ToggleBtn, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(28, 120, 55)
        }):Play()
    end
end)

print("[Switch Hub] Loaded — Vision 2.1 | By ObilSenPai")
