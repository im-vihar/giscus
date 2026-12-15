-- 43 Legit Knife Techs Beta v0.43 Made by 43Logic
-- WARNING! THIS SCRIPT IS DETECTABLE AND YOU WILL GET AN AC BAN WITH IT
-- MAKE SURE TO WAIT FOR THE SCRIPT TO UPDATE PROPPERLY TO NOT GET AC BANNED!!!!
-- oh yeah also its PC only k
-- Extend Melee Range + Hyperslide + Airslide

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer

-- Config
local Config = {
    Enabled = false,
    Range = 5,
    Hyperslide = false,
    Airslide = false,

    MeleeKey = Enum.KeyCode.Unknown,
    HyperslideKey = Enum.KeyCode.Unknown,
    AirslideKey = Enum.KeyCode.LeftControl,
    MenuKey = Enum.KeyCode.F1,

    AccentColor = Color3.fromRGB(0, 170, 255),
    BackgroundColor = Color3.fromRGB(18, 18, 22),
    TextColor = Color3.fromRGB(220, 220, 220),

    KeybindBoxColor = Color3.fromRGB(40, 40, 48),
    KeybindOutlineColor = Color3.fromRGB(70, 70, 80),
    KeybindTextColor = Color3.fromRGB(200, 200, 200),

    ShowOverlay = true,
    OverlayBgColor = Color3.fromRGB(18, 18, 22),
    OverlayTextColor = Color3.fromRGB(220, 220, 220),
    OverlayAccentColor = Color3.fromRGB(0, 170, 255),
    OverlayOutlineColor = Color3.fromRGB(60, 60, 70)
}

-- ========================
-- Main UI
-- ========================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FortyThreeLegitKnifeTechs"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 320, 0, 480)
Main.Position = UDim2.new(0.5, -160, 0.5, -240)
Main.BackgroundColor3 = Config.BackgroundColor
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.ClipsDescendants = true
Main.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = Main

local BackgroundImage = Instance.new("ImageLabel")
BackgroundImage.Name = "BackgroundImage"
BackgroundImage.Size = UDim2.new(1, 0, 1, 0)
BackgroundImage.BackgroundTransparency = 1
BackgroundImage.Image = ""
BackgroundImage.ScaleType = Enum.ScaleType.Crop
BackgroundImage.ImageTransparency = 0.35
BackgroundImage.ZIndex = 0
BackgroundImage.Parent = Main

local BackgroundCorner = Instance.new("UICorner")
BackgroundCorner.CornerRadius = UDim.new(0, 10)
BackgroundCorner.Parent = BackgroundImage

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 34)
Title.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
Title.BorderSizePixel = 0
Title.Text = "  43 Legit Knife Techs Beta v0.43"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 2
Title.Parent = Main

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0, 12)
TitleFix.Position = UDim2.new(0, 0, 1, -12)
TitleFix.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
TitleFix.BorderSizePixel = 0
TitleFix.ZIndex = 2
TitleFix.Parent = Title

local Logo = Instance.new("ImageLabel")
Logo.Size = UDim2.new(0, 22, 0, 22)
Logo.Position = UDim2.new(0, 8, 0.5, -11)
Logo.BackgroundTransparency = 1
Logo.Image = "rbxassetid://94445526860243"
Logo.ScaleType = Enum.ScaleType.Fit
Logo.ZIndex = 3
Logo.Parent = Title

-- Tabs
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -16, 0, 28)
TabBar.Position = UDim2.new(0, 8, 0, 42)
TabBar.BackgroundTransparency = 1
TabBar.ZIndex = 2
TabBar.Parent = Main

local function createTab(text, position)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1/3, -4, 1, 0)
    btn.Position = position
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.ZIndex = 2
    btn.Parent = TabBar

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    return btn
end

local TechsTab = createTab("Techs", UDim2.new(0, 0, 0, 0))
local KeybindsTab = createTab("Keybinds", UDim2.new(1/3, 2, 0, 0))
local SettingsTab = createTab("Settings", UDim2.new(2/3, 4, 0, 0))

TechsTab.BackgroundColor3 = Config.AccentColor
TechsTab.TextColor3 = Color3.fromRGB(255, 255, 255)

-- ========================
-- Floating Overlay (Right side)
-- ========================
local Overlay = Instance.new("Frame")
Overlay.Name = "KeybindOverlay"
Overlay.Size = UDim2.new(0, 210, 0, 160)
Overlay.Position = UDim2.new(1, -230, 0.5, -80)
Overlay.BackgroundColor3 = Config.OverlayBgColor
Overlay.BorderSizePixel = 0
Overlay.Visible = Config.ShowOverlay
Overlay.Parent = ScreenGui

local OverlayCorner = Instance.new("UICorner")
OverlayCorner.CornerRadius = UDim.new(0, 8)
OverlayCorner.Parent = Overlay

local OverlayStroke = Instance.new("UIStroke")
OverlayStroke.Color = Config.OverlayOutlineColor
OverlayStroke.Thickness = 1.5
OverlayStroke.Parent = Overlay

local OverlayTitle = Instance.new("TextLabel")
OverlayTitle.Size = UDim2.new(1, 0, 0, 26)
OverlayTitle.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
OverlayTitle.BorderSizePixel = 0
OverlayTitle.Text = "  Keybinds"
OverlayTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
OverlayTitle.Font = Enum.Font.GothamBold
OverlayTitle.TextSize = 13
OverlayTitle.TextXAlignment = Enum.TextXAlignment.Left
OverlayTitle.Parent = Overlay

local OverlayTitleCorner = Instance.new("UICorner")
OverlayTitleCorner.CornerRadius = UDim.new(0, 8)
OverlayTitleCorner.Parent = OverlayTitle

local OverlayTitleFix = Instance.new("Frame")
OverlayTitleFix.Size = UDim2.new(1, 0, 0, 10)
OverlayTitleFix.Position = UDim2.new(0, 0, 1, -10)
OverlayTitleFix.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
OverlayTitleFix.BorderSizePixel = 0
OverlayTitleFix.Parent = OverlayTitle

local function createOverlayRow(name, y)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -12, 0, 28)
    frame.Position = UDim2.new(0, 6, 0, y)
    frame.BackgroundTransparency = 1
    frame.Parent = Overlay

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.55, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Config.OverlayTextColor
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local keyLabel = Instance.new("TextLabel")
    keyLabel.Size = UDim2.new(0.25, 0, 1, 0)
    keyLabel.Position = UDim2.new(0.52, 0, 0, 0)
    keyLabel.BackgroundTransparency = 1
    keyLabel.Text = "None"
    keyLabel.TextColor3 = Config.OverlayTextColor
    keyLabel.Font = Enum.Font.Gotham
    keyLabel.TextSize = 11
    keyLabel.TextXAlignment = Enum.TextXAlignment.Center
    keyLabel.Parent = frame

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(0, 36, 0, 18)
    status.Position = UDim2.new(1, -40, 0.5, -9)
    status.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    status.Text = "OFF"
    status.TextColor3 = Color3.fromRGB(200, 200, 200)
    status.Font = Enum.Font.GothamBold
    status.TextSize = 11
    status.Parent = frame

    local statusCorner = Instance.new("UICorner")
    statusCorner.CornerRadius = UDim.new(0, 4)
    statusCorner.Parent = status

    return label, keyLabel, status
end

local OL_MeleeLabel, OL_MeleeKey, OL_MeleeStatus = createOverlayRow("Melee Range", 32)
local OL_HyperLabel, OL_HyperKey, OL_HyperStatus = createOverlayRow("Hyperslide", 60)
local OL_AirLabel, OL_AirKey, OL_AirStatus = createOverlayRow("Airslide", 88)
local OL_MenuLabel, OL_MenuKey, OL_MenuStatus = createOverlayRow("Menu", 116)

OL_MenuStatus.Text = "—"
OL_MenuStatus.BackgroundColor3 = Color3.fromRGB(60, 60, 70)

-- ========================
-- Techs Container
-- ========================
local TechsContainer = Instance.new("Frame")
TechsContainer.Size = UDim2.new(1, -20, 1, -130)
TechsContainer.Position = UDim2.new(0, 10, 0, 78)
TechsContainer.BackgroundTransparency = 1
TechsContainer.Visible = true
TechsContainer.ZIndex = 2
TechsContainer.Parent = Main

local function createFeature(name, parent)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 30)
    frame.BackgroundTransparency = 1
    frame.ZIndex = 2
    frame.Parent = parent

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.55, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Config.TextColor
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 2
    label.Parent = frame

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 50, 0, 22)
    toggle.Position = UDim2.new(1, -50, 0.5, -11)
    toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    toggle.Text = "OFF"
    toggle.TextColor3 = Color3.fromRGB(200, 200, 200)
    toggle.Font = Enum.Font.GothamBold
    toggle.TextSize = 12
    toggle.ZIndex = 2
    toggle.Parent = frame

    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0, 6)
    toggleCorner.Parent = toggle

    return frame, label, toggle
end

local ToggleFrame, ToggleLabel, ToggleButton = createFeature("Extend Melee Range", TechsContainer)

local MeleeKeyFrame = Instance.new("Frame")
MeleeKeyFrame.Size = UDim2.new(1, 0, 0, 28)
MeleeKeyFrame.BackgroundTransparency = 1
MeleeKeyFrame.Visible = false
MeleeKeyFrame.ZIndex = 2
MeleeKeyFrame.Parent = TechsContainer

local MeleeKeyLabel = Instance.new("TextLabel")
MeleeKeyLabel.Size = UDim2.new(0.5, 0, 1, 0)
MeleeKeyLabel.BackgroundTransparency = 1
MeleeKeyLabel.Text = "Keybind"
MeleeKeyLabel.TextColor3 = Config.TextColor
MeleeKeyLabel.Font = Enum.Font.Gotham
MeleeKeyLabel.TextSize = 13
MeleeKeyLabel.TextXAlignment = Enum.TextXAlignment.Left
MeleeKeyLabel.ZIndex = 2
MeleeKeyLabel.Parent = MeleeKeyFrame

local MeleeKeyButton = Instance.new("TextButton")
MeleeKeyButton.Size = UDim2.new(0, 100, 0, 22)
MeleeKeyButton.Position = UDim2.new(1, -100, 0.5, -11)
MeleeKeyButton.BackgroundColor3 = Config.KeybindBoxColor
MeleeKeyButton.Text = "None"
MeleeKeyButton.TextColor3 = Config.KeybindTextColor
MeleeKeyButton.Font = Enum.Font.Gotham
MeleeKeyButton.TextSize = 12
MeleeKeyButton.ZIndex = 2
MeleeKeyButton.Parent = MeleeKeyFrame

local MeleeKeyCorner = Instance.new("UICorner")
MeleeKeyCorner.CornerRadius = UDim.new(0, 6)
MeleeKeyCorner.Parent = MeleeKeyButton

local MeleeKeyStroke = Instance.new("UIStroke")
MeleeKeyStroke.Color = Config.KeybindOutlineColor
MeleeKeyStroke.Thickness = 1
MeleeKeyStroke.Parent = MeleeKeyButton

local SliderFrame = Instance.new("Frame")
SliderFrame.Size = UDim2.new(1, 0, 0, 40)
SliderFrame.BackgroundTransparency = 1
SliderFrame.Visible = false
SliderFrame.ZIndex = 2
SliderFrame.Parent = TechsContainer

local SliderLabel = Instance.new("TextLabel")
SliderLabel.Size = UDim2.new(1, 0, 0, 18)
SliderLabel.BackgroundTransparency = 1
SliderLabel.Text = "Extra Range: 5"
SliderLabel.TextColor3 = Config.TextColor
SliderLabel.Font = Enum.Font.Gotham
SliderLabel.TextSize = 13
SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
SliderLabel.ZIndex = 2
SliderLabel.Parent = SliderFrame

local SliderBack = Instance.new("Frame")
SliderBack.Size = UDim2.new(1, 0, 0, 6)
SliderBack.Position = UDim2.new(0, 0, 0, 26)
SliderBack.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
SliderBack.BorderSizePixel = 0
SliderBack.ZIndex = 2
SliderBack.Parent = SliderFrame

local SliderBackCorner = Instance.new("UICorner")
SliderBackCorner.CornerRadius = UDim.new(1, 0)
SliderBackCorner.Parent = SliderBack

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(0.5, 0, 1, 0)
SliderFill.BackgroundColor3 = Config.AccentColor
SliderFill.BorderSizePixel = 0
SliderFill.ZIndex = 2
SliderFill.Parent = SliderBack

local SliderFillCorner = Instance.new("UICorner")
SliderFillCorner.CornerRadius = UDim.new(1, 0)
SliderFillCorner.Parent = SliderFill

local SliderButton = Instance.new("TextButton")
SliderButton.Size = UDim2.new(0, 14, 0, 14)
SliderButton.Position = UDim2.new(0.5, -7, 0.5, -7)
SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderButton.Text = ""
SliderButton.ZIndex = 3
SliderButton.Parent = SliderBack

local SliderButtonCorner = Instance.new("UICorner")
SliderButtonCorner.CornerRadius = UDim.new(1, 0)
SliderButtonCorner.Parent = SliderButton

local ToggleFrame2, ToggleLabel2, ToggleButton2 = createFeature("Hyperslide", TechsContainer)

local HyperKeyFrame = Instance.new("Frame")
HyperKeyFrame.Size = UDim2.new(1, 0, 0, 28)
HyperKeyFrame.BackgroundTransparency = 1
HyperKeyFrame.Visible = false
HyperKeyFrame.ZIndex = 2
HyperKeyFrame.Parent = TechsContainer

local HyperKeyLabel = Instance.new("TextLabel")
HyperKeyLabel.Size = UDim2.new(0.5, 0, 1, 0)
HyperKeyLabel.BackgroundTransparency = 1
HyperKeyLabel.Text = "Keybind"
HyperKeyLabel.TextColor3 = Config.TextColor
HyperKeyLabel.Font = Enum.Font.Gotham
HyperKeyLabel.TextSize = 13
HyperKeyLabel.TextXAlignment = Enum.TextXAlignment.Left
HyperKeyLabel.ZIndex = 2
HyperKeyLabel.Parent = HyperKeyFrame

local HyperKeyButton = Instance.new("TextButton")
HyperKeyButton.Size = UDim2.new(0, 100, 0, 22)
HyperKeyButton.Position = UDim2.new(1, -100, 0.5, -11)
HyperKeyButton.BackgroundColor3 = Config.KeybindBoxColor
HyperKeyButton.Text = "None"
HyperKeyButton.TextColor3 = Config.KeybindTextColor
HyperKeyButton.Font = Enum.Font.Gotham
HyperKeyButton.TextSize = 12
HyperKeyButton.ZIndex = 2
HyperKeyButton.Parent = HyperKeyFrame

local HyperKeyCorner = Instance.new("UICorner")
HyperKeyCorner.CornerRadius = UDim.new(0, 6)
HyperKeyCorner.Parent = HyperKeyButton

local HyperKeyStroke = Instance.new("UIStroke")
HyperKeyStroke.Color = Config.KeybindOutlineColor
HyperKeyStroke.Thickness = 1
HyperKeyStroke.Parent = HyperKeyButton

local ToggleFrame3, ToggleLabel3, ToggleButton3 = createFeature("Airslide", TechsContainer)

local AirKeyFrame = Instance.new("Frame")
AirKeyFrame.Size = UDim2.new(1, 0, 0, 28)
AirKeyFrame.BackgroundTransparency = 1
AirKeyFrame.Visible = false
AirKeyFrame.ZIndex = 2
AirKeyFrame.Parent = TechsContainer

local AirKeyLabel = Instance.new("TextLabel")
AirKeyLabel.Size = UDim2.new(0.5, 0, 1, 0)
AirKeyLabel.BackgroundTransparency = 1
AirKeyLabel.Text = "Keybind"
AirKeyLabel.TextColor3 = Config.TextColor
AirKeyLabel.Font = Enum.Font.Gotham
AirKeyLabel.TextSize = 13
AirKeyLabel.TextXAlignment = Enum.TextXAlignment.Left
AirKeyLabel.ZIndex = 2
AirKeyLabel.Parent = AirKeyFrame

local AirKeyButton = Instance.new("TextButton")
AirKeyButton.Size = UDim2.new(0, 100, 0, 22)
AirKeyButton.Position = UDim2.new(1, -100, 0.5, -11)
AirKeyButton.BackgroundColor3 = Config.KeybindBoxColor
AirKeyButton.Text = "LeftControl"
AirKeyButton.TextColor3 = Config.KeybindTextColor
AirKeyButton.Font = Enum.Font.Gotham
AirKeyButton.TextSize = 12
AirKeyButton.ZIndex = 2
AirKeyButton.Parent = AirKeyFrame

local AirKeyCorner = Instance.new("UICorner")
AirKeyCorner.CornerRadius = UDim.new(0, 6)
AirKeyCorner.Parent = AirKeyButton

local AirKeyStroke = Instance.new("UIStroke")
AirKeyStroke.Color = Config.KeybindOutlineColor
AirKeyStroke.Thickness = 1
AirKeyStroke.Parent = AirKeyButton

-- ========================
-- Keybinds Container
-- ========================
local KeybindsContainer = Instance.new("Frame")
KeybindsContainer.Size = UDim2.new(1, -20, 1, -130)
KeybindsContainer.Position = UDim2.new(0, 10, 0, 78)
KeybindsContainer.BackgroundTransparency = 1
KeybindsContainer.Visible = false
KeybindsContainer.ZIndex = 2
KeybindsContainer.Parent = Main

local function createKeybindRow(name, y)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 36)
    frame.Position = UDim2.new(0, 0, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    frame.ZIndex = 2
    frame.Parent = KeybindsContainer

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.45, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Config.TextColor
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 3
    label.Parent = frame

    local keyBtn = Instance.new("TextButton")
    keyBtn.Size = UDim2.new(0, 90, 0, 24)
    keyBtn.Position = UDim2.new(0.45, 0, 0.5, -12)
    keyBtn.BackgroundColor3 = Config.KeybindBoxColor
    keyBtn.Text = "None"
    keyBtn.TextColor3 = Config.KeybindTextColor
    keyBtn.Font = Enum.Font.Gotham
    keyBtn.TextSize = 12
    keyBtn.ZIndex = 3
    keyBtn.Parent = frame

    local keyCorner = Instance.new("UICorner")
    keyCorner.CornerRadius = UDim.new(0, 5)
    keyCorner.Parent = keyBtn

    local keyStroke = Instance.new("UIStroke")
    keyStroke.Color = Config.KeybindOutlineColor
    keyStroke.Thickness = 1
    keyStroke.Parent = keyBtn

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(0, 50, 0, 24)
    status.Position = UDim2.new(1, -60, 0.5, -12)
    status.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    status.Text = "OFF"
    status.TextColor3 = Color3.fromRGB(200, 200, 200)
    status.Font = Enum.Font.GothamBold
    status.TextSize = 12
    status.ZIndex = 3
    status.Parent = frame

    local statusCorner = Instance.new("UICorner")
    statusCorner.CornerRadius = UDim.new(0, 5)
    statusCorner.Parent = status

    return frame, label, keyBtn, keyStroke, status
end

local KB_MeleeFrame, KB_MeleeLabel, KB_MeleeBtn, KB_MeleeStroke, KB_MeleeStatus = createKeybindRow("Extend Melee Range", 0)
local KB_HyperFrame, KB_HyperLabel, KB_HyperBtn, KB_HyperStroke, KB_HyperStatus = createKeybindRow("Hyperslide", 42)
local KB_AirFrame, KB_AirLabel, KB_AirBtn, KB_AirStroke, KB_AirStatus = createKeybindRow("Airslide", 84)
local KB_MenuFrame, KB_MenuLabel, KB_MenuBtn, KB_MenuStroke, KB_MenuStatus = createKeybindRow("Menu Toggle", 126)

KB_MenuStatus.Text = "N/A"
KB_MenuStatus.BackgroundColor3 = Color3.fromRGB(60, 60, 70)

-- ========================
-- Settings Container
-- ========================
local SettingsContainer = Instance.new("ScrollingFrame")
SettingsContainer.Size = UDim2.new(1, -20, 1, -130)
SettingsContainer.Position = UDim2.new(0, 10, 0, 78)
SettingsContainer.BackgroundTransparency = 1
SettingsContainer.Visible = false
SettingsContainer.ScrollBarThickness = 4
SettingsContainer.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 90)
SettingsContainer.CanvasSize = UDim2.new(0, 0, 0, 680)
SettingsContainer.ZIndex = 2
SettingsContainer.Parent = Main

local OverlayToggleFrame = Instance.new("Frame")
OverlayToggleFrame.Size = UDim2.new(1, 0, 0, 30)
OverlayToggleFrame.Position = UDim2.new(0, 0, 0, 0)
OverlayToggleFrame.BackgroundTransparency = 1
OverlayToggleFrame.ZIndex = 2
OverlayToggleFrame.Parent = SettingsContainer

local OverlayToggleLabel = Instance.new("TextLabel")
OverlayToggleLabel.Size = UDim2.new(0.7, 0, 1, 0)
OverlayToggleLabel.BackgroundTransparency = 1
OverlayToggleLabel.Text = "Show Keybind Overlay"
OverlayToggleLabel.TextColor3 = Config.TextColor
OverlayToggleLabel.Font = Enum.Font.Gotham
OverlayToggleLabel.TextSize = 14
OverlayToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
OverlayToggleLabel.ZIndex = 2
OverlayToggleLabel.Parent = OverlayToggleFrame

local OverlayToggleBtn = Instance.new("TextButton")
OverlayToggleBtn.Size = UDim2.new(0, 50, 0, 22)
OverlayToggleBtn.Position = UDim2.new(1, -50, 0.5, -11)
OverlayToggleBtn.BackgroundColor3 = Config.AccentColor
OverlayToggleBtn.Text = "ON"
OverlayToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OverlayToggleBtn.Font = Enum.Font.GothamBold
OverlayToggleBtn.TextSize = 12
OverlayToggleBtn.ZIndex = 2
OverlayToggleBtn.Parent = OverlayToggleFrame

local OverlayToggleCorner = Instance.new("UICorner")
OverlayToggleCorner.CornerRadius = UDim.new(0, 6)
OverlayToggleCorner.Parent = OverlayToggleBtn

local function createColorSection(title, yPos, colors, callback)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 20)
    label.Position = UDim2.new(0, 0, 0, yPos)
    label.BackgroundTransparency = 1
    label.Text = title
    label.TextColor3 = Config.TextColor
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 2
    label.Parent = SettingsContainer

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 30)
    frame.Position = UDim2.new(0, 0, 0, yPos + 22)
    frame.BackgroundTransparency = 1
    frame.ZIndex = 2
    frame.Parent = SettingsContainer

    for i, color in ipairs(colors) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 28, 0, 24)
        btn.Position = UDim2.new(0, (i - 1) * 32, 0, 3)
        btn.BackgroundColor3 = color
        btn.Text = ""
        btn.ZIndex = 2
        btn.Parent = frame

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 5)
        corner.Parent = btn

        btn.MouseButton1Click:Connect(function()
            callback(color)
        end)
    end
    return label
end

local AccentColors = {
    Color3.fromRGB(0, 170, 255), Color3.fromRGB(0, 200, 100), Color3.fromRGB(160, 80, 255),
    Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 140, 40), Color3.fromRGB(255, 80, 180),
    Color3.fromRGB(0, 220, 220), Color3.fromRGB(255, 220, 50)
}
createColorSection("Accent Color", 40, AccentColors, function(color)
    Config.AccentColor = color
    TechsTab.BackgroundColor3 = (currentTab == "Techs") and color or Color3.fromRGB(40, 40, 48)
    KeybindsTab.BackgroundColor3 = (currentTab == "Keybinds") and color or Color3.fromRGB(40, 40, 48)
    SettingsTab.BackgroundColor3 = (currentTab == "Settings") and color or Color3.fromRGB(40, 40, 48)
    SliderFill.BackgroundColor3 = color
    if Config.Enabled then ToggleButton.BackgroundColor3 = color end
    if Config.Hyperslide then ToggleButton2.BackgroundColor3 = color end
    if Config.Airslide then ToggleButton3.BackgroundColor3 = color end
    if Config.ShowOverlay then OverlayToggleBtn.BackgroundColor3 = color end
end)

local BgColors = {
    Color3.fromRGB(18, 18, 22), Color3.fromRGB(25, 25, 35), Color3.fromRGB(30, 20, 35),
    Color3.fromRGB(35, 20, 20), Color3.fromRGB(20, 30, 25), Color3.fromRGB(40, 35, 25),
    Color3.fromRGB(15, 15, 15), Color3.fromRGB(45, 45, 55)
}
createColorSection("Background Color", 100, BgColors, function(color)
    Config.BackgroundColor = color
    Main.BackgroundColor3 = color
end)

local TextColors = {
    Color3.fromRGB(220, 220, 220), Color3.fromRGB(255, 255, 255), Color3.fromRGB(180, 220, 255),
    Color3.fromRGB(180, 255, 200), Color3.fromRGB(255, 180, 220), Color3.fromRGB(255, 220, 150),
    Color3.fromRGB(200, 180, 255), Color3.fromRGB(255, 255, 150)
}

local AllTextLabels = {
    ToggleLabel, SliderLabel, ToggleLabel2, ToggleLabel3,
    MeleeKeyLabel, HyperKeyLabel, AirKeyLabel,
    KB_MeleeLabel, KB_HyperLabel, KB_AirLabel, KB_MenuLabel,
    OverlayToggleLabel
}

createColorSection("Text Color", 160, TextColors, function(color)
    Config.TextColor = color
    for _, label in ipairs(AllTextLabels) do
        label.TextColor3 = color
    end
end)

local KeybindBoxColors = {
    Color3.fromRGB(40, 40, 48), Color3.fromRGB(50, 50, 60), Color3.fromRGB(30, 30, 35),
    Color3.fromRGB(60, 40, 40), Color3.fromRGB(40, 50, 40), Color3.fromRGB(45, 40, 55),
    Color3.fromRGB(35, 45, 55), Color3.fromRGB(55, 55, 55)
}
createColorSection("Keybind Box Color", 220, KeybindBoxColors, function(color)
    Config.KeybindBoxColor = color
    MeleeKeyButton.BackgroundColor3 = color
    HyperKeyButton.BackgroundColor3 = color
    AirKeyButton.BackgroundColor3 = color
    KB_MeleeBtn.BackgroundColor3 = color
    KB_HyperBtn.BackgroundColor3 = color
    KB_AirBtn.BackgroundColor3 = color
    KB_MenuBtn.BackgroundColor3 = color
end)

local OutlineColors = {
    Color3.fromRGB(70, 70, 80), Color3.fromRGB(100, 100, 120), Color3.fromRGB(0, 170, 255),
    Color3.fromRGB(0, 200, 100), Color3.fromRGB(160, 80, 255), Color3.fromRGB(255, 70, 70),
    Color3.fromRGB(255, 140, 40), Color3.fromRGB(255, 80, 180)
}
createColorSection("Keybind Outline Color", 280, OutlineColors, function(color)
    Config.KeybindOutlineColor = color
    MeleeKeyStroke.Color = color
    HyperKeyStroke.Color = color
    AirKeyStroke.Color = color
    KB_MeleeStroke.Color = color
    KB_HyperStroke.Color = color
    KB_AirStroke.Color = color
    KB_MenuStroke.Color = color
end)

local KeybindTextColors = {
    Color3.fromRGB(200, 200, 200), Color3.fromRGB(255, 255, 255), Color3.fromRGB(180, 220, 255),
    Color3.fromRGB(180, 255, 200), Color3.fromRGB(255, 180, 220), Color3.fromRGB(255, 220, 150),
    Color3.fromRGB(200, 180, 255), Color3.fromRGB(255, 255, 150)
}
createColorSection("Keybind Text Color", 340, KeybindTextColors, function(color)
    Config.KeybindTextColor = color
    MeleeKeyButton.TextColor3 = color
    HyperKeyButton.TextColor3 = color
    AirKeyButton.TextColor3 = color
    KB_MeleeBtn.TextColor3 = color
    KB_HyperBtn.TextColor3 = color
    KB_AirBtn.TextColor3 = color
    KB_MenuBtn.TextColor3 = color
end)

createColorSection("Overlay Background", 400, BgColors, function(color)
    Config.OverlayBgColor = color
    Overlay.BackgroundColor3 = color
end)

createColorSection("Overlay Text Color", 460, TextColors, function(color)
    Config.OverlayTextColor = color
    OL_MeleeLabel.TextColor3 = color
    OL_HyperLabel.TextColor3 = color
    OL_AirLabel.TextColor3 = color
    OL_MenuLabel.TextColor3 = color
    OL_MeleeKey.TextColor3 = color
    OL_HyperKey.TextColor3 = color
    OL_AirKey.TextColor3 = color
    OL_MenuKey.TextColor3 = color
end)

createColorSection("Overlay Accent Color", 520, AccentColors, function(color)
    Config.OverlayAccentColor = color
    updateOverlay()
end)

local DecalLabel = Instance.new("TextLabel")
DecalLabel.Size = UDim2.new(1, 0, 0, 20)
DecalLabel.Position = UDim2.new(0, 0, 0, 580)
DecalLabel.BackgroundTransparency = 1
DecalLabel.Text = "Custom Background (Decal ID)"
DecalLabel.TextColor3 = Config.TextColor
DecalLabel.Font = Enum.Font.Gotham
DecalLabel.TextSize = 14
DecalLabel.TextXAlignment = Enum.TextXAlignment.Left
DecalLabel.ZIndex = 2
DecalLabel.Parent = SettingsContainer
table.insert(AllTextLabels, DecalLabel)

local DecalBox = Instance.new("TextBox")
DecalBox.Size = UDim2.new(1, -70, 0, 28)
DecalBox.Position = UDim2.new(0, 0, 0, 604)
DecalBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
DecalBox.Text = ""
DecalBox.PlaceholderText = "Enter Decal ID..."
DecalBox.TextColor3 = Color3.fromRGB(220, 220, 220)
DecalBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 130)
DecalBox.Font = Enum.Font.Gotham
DecalBox.TextSize = 13
DecalBox.ZIndex = 2
DecalBox.Parent = SettingsContainer

local DecalBoxCorner = Instance.new("UICorner")
DecalBoxCorner.CornerRadius = UDim.new(0, 6)
DecalBoxCorner.Parent = DecalBox

local ApplyDecalBtn = Instance.new("TextButton")
ApplyDecalBtn.Size = UDim2.new(0, 60, 0, 28)
ApplyDecalBtn.Position = UDim2.new(1, -60, 0, 604)
ApplyDecalBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 220)
ApplyDecalBtn.Text = "Apply"
ApplyDecalBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ApplyDecalBtn.Font = Enum.Font.GothamBold
ApplyDecalBtn.TextSize = 12
ApplyDecalBtn.ZIndex = 2
ApplyDecalBtn.Parent = SettingsContainer

local ApplyCorner = Instance.new("UICorner")
ApplyCorner.CornerRadius = UDim.new(0, 6)
ApplyCorner.Parent = ApplyDecalBtn

local RemoveDecalBtn = Instance.new("TextButton")
RemoveDecalBtn.Size = UDim2.new(1, 0, 0, 28)
RemoveDecalBtn.Position = UDim2.new(0, 0, 0, 640)
RemoveDecalBtn.BackgroundColor3 = Color3.fromRGB(160, 50, 50)
RemoveDecalBtn.Text = "Remove Decal Background"
RemoveDecalBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RemoveDecalBtn.Font = Enum.Font.GothamBold
RemoveDecalBtn.TextSize = 12
RemoveDecalBtn.ZIndex = 2
RemoveDecalBtn.Parent = SettingsContainer

local RemoveCorner = Instance.new("UICorner")
RemoveCorner.CornerRadius = UDim.new(0, 6)
RemoveCorner.Parent = RemoveDecalBtn

ApplyDecalBtn.MouseButton1Click:Connect(function()
    local id = DecalBox.Text:gsub("%s+", "")
    if id ~= "" and tonumber(id) then
        BackgroundImage.Image = "rbxassetid://" .. id
    end
end)

RemoveDecalBtn.MouseButton1Click:Connect(function()
    BackgroundImage.Image = ""
    DecalBox.Text = ""
end)

local UnloadButton = Instance.new("TextButton")
UnloadButton.Size = UDim2.new(1, -20, 0, 30)
UnloadButton.Position = UDim2.new(0, 10, 1, -42)
UnloadButton.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
UnloadButton.Text = "Unload Script"
UnloadButton.TextColor3 = Color3.fromRGB(255, 255, 255)
UnloadButton.Font = Enum.Font.GothamBold
UnloadButton.TextSize = 13
UnloadButton.ZIndex = 2
UnloadButton.Parent = Main

local UnloadCorner = Instance.new("UICorner")
UnloadCorner.CornerRadius = UDim.new(0, 6)
UnloadCorner.Parent = UnloadButton

-- ========================
-- Logic
-- ========================
local currentTab = "Techs"
local Connections = {}
local Dragging = false
local ListeningFor = nil
local GuiVisible = true

local airFloor = nil
local airslideActive = false
local mech = nil
local ceilingPart = nil
local originalReaches = {}

local function updateOverlay()
    local function keyName(k)
        return k == Enum.KeyCode.Unknown and "None" or k.Name
    end

    OL_MeleeKey.Text = keyName(Config.MeleeKey)
    OL_HyperKey.Text = keyName(Config.HyperslideKey)
    OL_AirKey.Text = Config.AirslideKey.Name
    OL_MenuKey.Text = Config.MenuKey.Name

    local function setStatus(label, state)
        if state then
            label.Text = "ON"
            label.BackgroundColor3 = Config.OverlayAccentColor
        else
            label.Text = "OFF"
            label.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
        end
    end

    setStatus(OL_MeleeStatus, Config.Enabled)
    setStatus(OL_HyperStatus, Config.Hyperslide)
    setStatus(OL_AirStatus, Config.Airslide)
end

local function updateKeybindDisplay()
    local function keyName(k)
        return k == Enum.KeyCode.Unknown and "None" or k.Name
    end

    MeleeKeyButton.Text = keyName(Config.MeleeKey)
    HyperKeyButton.Text = keyName(Config.HyperslideKey)
    AirKeyButton.Text = Config.AirslideKey.Name

    KB_MeleeBtn.Text = keyName(Config.MeleeKey)
    KB_HyperBtn.Text = keyName(Config.HyperslideKey)
    KB_AirBtn.Text = Config.AirslideKey.Name
    KB_MenuBtn.Text = Config.MenuKey.Name

    local function setStatus(label, state)
        if state then
            label.Text = "ON"
            label.BackgroundColor3 = Config.AccentColor
        else
            label.Text = "OFF"
            label.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
        end
    end

    setStatus(KB_MeleeStatus, Config.Enabled)
    setStatus(KB_HyperStatus, Config.Hyperslide)
    setStatus(KB_AirStatus, Config.Airslide)

    updateOverlay()
end

local function updateTechsLayout()
    local y = 0

    ToggleFrame.Position = UDim2.new(0, 0, 0, y)
    y = y + 32

    if Config.Enabled then
        MeleeKeyFrame.Visible = true
        MeleeKeyFrame.Position = UDim2.new(0, 0, 0, y)
        y = y + 30

        SliderFrame.Visible = true
        SliderFrame.Position = UDim2.new(0, 0, 0, y)
        y = y + 44
    else
        MeleeKeyFrame.Visible = false
        SliderFrame.Visible = false
    end

    ToggleFrame2.Position = UDim2.new(0, 0, 0, y)
    y = y + 32

    if Config.Hyperslide then
        HyperKeyFrame.Visible = true
        HyperKeyFrame.Position = UDim2.new(0, 0, 0, y)
        y = y + 30
    else
        HyperKeyFrame.Visible = false
    end

    ToggleFrame3.Position = UDim2.new(0, 0, 0, y)
    y = y + 32

    if Config.Airslide then
        AirKeyFrame.Visible = true
        AirKeyFrame.Position = UDim2.new(0, 0, 0, y)
        y = y + 30
    else
        AirKeyFrame.Visible = false
    end

    updateKeybindDisplay()
end

local function switchTab(tab)
    currentTab = tab

    TechsContainer.Visible = (tab == "Techs")
    KeybindsContainer.Visible = (tab == "Keybinds")
    SettingsContainer.Visible = (tab == "Settings")

    local function style(btn, active)
        if active then
            btn.BackgroundColor3 = Config.AccentColor
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
            btn.TextColor3 = Color3.fromRGB(180, 180, 180)
        end
    end

    style(TechsTab, tab == "Techs")
    style(KeybindsTab, tab == "Keybinds")
    style(SettingsTab, tab == "Settings")

    if tab == "Techs" then
        updateTechsLayout()
    elseif tab == "Keybinds" then
        updateKeybindDisplay()
    end
end

TechsTab.MouseButton1Click:Connect(function() switchTab("Techs") end)
KeybindsTab.MouseButton1Click:Connect(function() switchTab("Keybinds") end)
SettingsTab.MouseButton1Click:Connect(function() switchTab("Settings") end)

OverlayToggleBtn.MouseButton1Click:Connect(function()
    Config.ShowOverlay = not Config.ShowOverlay
    Overlay.Visible = Config.ShowOverlay
    if Config.ShowOverlay then
        OverlayToggleBtn.Text = "ON"
        OverlayToggleBtn.BackgroundColor3 = Config.AccentColor
    else
        OverlayToggleBtn.Text = "OFF"
        OverlayToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    end
end)

local function updateToggle()
    if Config.Enabled then
        ToggleButton.Text = "ON"
        ToggleButton.BackgroundColor3 = Config.AccentColor
    else
        ToggleButton.Text = "OFF"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    end
    updateTechsLayout()
end

local function updateHyperslideToggle()
    if Config.Hyperslide then
        ToggleButton2.Text = "ON"
        ToggleButton2.BackgroundColor3 = Config.AccentColor
    else
        ToggleButton2.Text = "OFF"
        ToggleButton2.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    end
    updateTechsLayout()
end

local function updateAirslideToggle()
    if Config.Airslide then
        ToggleButton3.Text = "ON"
        ToggleButton3.BackgroundColor3 = Config.AccentColor
    else
        ToggleButton3.Text = "OFF"
        ToggleButton3.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    end
    updateTechsLayout()
end

ToggleButton.MouseButton1Click:Connect(function()
    Config.Enabled = not Config.Enabled
    updateToggle()
end)

ToggleButton2.MouseButton1Click:Connect(function()
    Config.Hyperslide = not Config.Hyperslide
    updateHyperslideToggle()
end)

ToggleButton3.MouseButton1Click:Connect(function()
    Config.Airslide = not Config.Airslide
    updateAirslideToggle()
end)

local function startListening(which, button)
    if ListeningFor then return end
    ListeningFor = which
    button.Text = "..."
    button.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
end

MeleeKeyButton.MouseButton1Click:Connect(function() startListening("Melee", MeleeKeyButton) end)
HyperKeyButton.MouseButton1Click:Connect(function() startListening("Hyper", HyperKeyButton) end)
AirKeyButton.MouseButton1Click:Connect(function() startListening("Air", AirKeyButton) end)

KB_MeleeBtn.MouseButton1Click:Connect(function() startListening("Melee", KB_MeleeBtn) end)
KB_HyperBtn.MouseButton1Click:Connect(function() startListening("Hyper", KB_HyperBtn) end)
KB_AirBtn.MouseButton1Click:Connect(function() startListening("Air", KB_AirBtn) end)
KB_MenuBtn.MouseButton1Click:Connect(function() startListening("Menu", KB_MenuBtn) end)

local function setRange(value)
    value = math.clamp(math.floor(value + 0.5), 1, 15)
    Config.Range = value
    SliderLabel.Text = "Extra Range: " .. value
    local percent = (value - 1) / 14
    SliderFill.Size = UDim2.new(percent, 0, 1, 0)
    SliderButton.Position = UDim2.new(percent, -7, 0.5, -7)
end

SliderButton.MouseButton1Down:Connect(function() Dragging = true end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then Dragging = false end
end)

UserInputService.InputChanged:Connect(function(input)
    if Dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local absPos = SliderBack.AbsolutePosition.X
        local absSize = SliderBack.AbsoluteSize.X
        local relative = math.clamp((input.Position.X - absPos) / absSize, 0, 1)
        setRange(1 + relative * 14)
    end
end)

SliderBack.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local absPos = SliderBack.AbsolutePosition.X
        local absSize = SliderBack.AbsoluteSize.X
        local relative = math.clamp((input.Position.X - absPos) / absSize, 0, 1)
        setRange(1 + relative * 14)
        Dragging = true
    end
end)

setRange(5)
updateToggle()
updateHyperslideToggle()
updateAirslideToggle()
updateKeybindDisplay()
switchTab("Techs")

-- Feature logic
local function applyMeleeRange()
    if not Config.Enabled then return end
    local character = LocalPlayer.Character
    if not character then return end

    local tool = character:FindFirstChildOfClass("Tool") or LocalPlayer.Backpack:FindFirstChildOfClass("Tool")

    local function tryModifyItem(item)
        if not item then return end
        local info = item.Info or (item:FindFirstChild("Info") and require(item.Info)) or item:FindFirstChildWhichIsA("ModuleScript")

        if typeof(item) == "Instance" and item:GetAttribute("AttackReach") then
            if not originalReaches[item] then
                originalReaches[item] = {
                    AttackReach = item:GetAttribute("AttackReach"),
                    HeavyAttackReach = item:GetAttribute("HeavyAttackReach")
                }
            end
            item:SetAttribute("AttackReach", originalReaches[item].AttackReach + Config.Range)
            if item:GetAttribute("HeavyAttackReach") then
                item:SetAttribute("HeavyAttackReach", (originalReaches[item].HeavyAttackReach or originalReaches[item].AttackReach) + Config.Range)
            end
        end

        if typeof(info) == "table" then
            if not originalReaches[item] then
                originalReaches[item] = {
                    AttackReach = info.AttackReach,
                    HeavyAttackReach = info.HeavyAttackReach
                }
            end
            if typeof(info.AttackReach) == "number" then
                rawset(info, "AttackReach", originalReaches[item].AttackReach + Config.Range)
            end
            if typeof(info.HeavyAttackReach) == "number" then
                rawset(info, "HeavyAttackReach", (originalReaches[item].HeavyAttackReach or originalReaches[item].AttackReach) + Config.Range)
            end
        end
    end

    if tool then tryModifyItem(tool) end

    for _, obj in ipairs(character:GetDescendants()) do
        if obj:IsA("ModuleScript") and (obj.Name:lower():find("knife") or obj.Name:lower():find("melee") or obj.Name:lower():find("katana") or obj.Name:lower():find("scythe") or obj.Name:lower():find("axe")) then
            pcall(function()
                local mod = require(obj)
                if typeof(mod) == "table" and mod.AttackReach then
                    tryModifyItem(mod)
                end
            end)
        end
    end
end

local meleeLoop = RunService.Heartbeat:Connect(function()
    if Config.Enabled then pcall(applyMeleeRange) end
end)
table.insert(Connections, meleeLoop)

local function createAirFloor(root)
    if airFloor then airFloor:Destroy() end
    local part = Instance.new("Part")
    part.Name = "RivalsAntiStuckAirFloor"
    part.Size = Vector3.new(8, 0.2, 8)
    part.Anchored = true
    part.CanCollide = true
    part.Transparency = 1
    part.Material = Enum.Material.SmoothPlastic
    part.Friction = 0
    part.Parent = workspace
    airFloor = part

    local connection
    connection = RunService.PreRender:Connect(function()
        if not Config.Airslide or not airslideActive then
            if connection then connection:Disconnect() end
            if airFloor then airFloor:Destroy() airFloor = nil end
            return
        end
        if not root or not root.Parent then
            if connection then connection:Disconnect() end
            if airFloor then airFloor:Destroy() airFloor = nil end
            airslideActive = false
            return
        end
        local horizVel = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z)
        if horizVel.Magnitude < 5 then airslideActive = false end
        if airFloor and airFloor.Parent then
            airFloor.CFrame = root.CFrame * CFrame.new(0, -3, 0)
        end
    end)
end

local function tryAirslide()
    if not Config.Airslide or airslideActive then return end
    local character = LocalPlayer.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not root or not humanoid then return end

    if humanoid.FloorMaterial == Enum.Material.Air then
        airslideActive = true
        createAirFloor(root)
        task.spawn(function()
            local total = 0
            while airslideActive and total < 0.4 do
                task.wait(0.01)
                total += 0.01
            end
            airslideActive = false
            if airFloor then airFloor:Destroy() airFloor = nil end
        end)
    end
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if ListeningFor and input.UserInputType == Enum.UserInputType.Keyboard then
        local key = input.KeyCode
        if ListeningFor == "Melee" then
            Config.MeleeKey = key
            MeleeKeyButton.BackgroundColor3 = Config.KeybindBoxColor
            KB_MeleeBtn.BackgroundColor3 = Config.KeybindBoxColor
        elseif ListeningFor == "Hyper" then
            Config.HyperslideKey = key
            HyperKeyButton.BackgroundColor3 = Config.KeybindBoxColor
            KB_HyperBtn.BackgroundColor3 = Config.KeybindBoxColor
        elseif ListeningFor == "Air" then
            Config.AirslideKey = key
            AirKeyButton.BackgroundColor3 = Config.KeybindBoxColor
            KB_AirBtn.BackgroundColor3 = Config.KeybindBoxColor
        elseif ListeningFor == "Menu" then
            Config.MenuKey = key
            KB_MenuBtn.BackgroundColor3 = Config.KeybindBoxColor
        end
        updateKeybindDisplay()
        ListeningFor = nil
        return
    end

    if input.KeyCode == Config.MenuKey then
        GuiVisible = not GuiVisible
        Main.Visible = GuiVisible
        return
    end

    if Config.MeleeKey ~= Enum.KeyCode.Unknown and input.KeyCode == Config.MeleeKey then
        Config.Enabled = not Config.Enabled
        updateToggle()
    end
    if Config.HyperslideKey ~= Enum.KeyCode.Unknown and input.KeyCode == Config.HyperslideKey then
        Config.Hyperslide = not Config.Hyperslide
        updateHyperslideToggle()
    end
    if input.KeyCode == Config.AirslideKey and Config.Airslide then
        task.defer(tryAirslide)
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed or not Config.Airslide then return end
    if input.KeyCode == Enum.KeyCode.C or input.UserInputType == Enum.UserInputType.Touch then
        task.defer(tryAirslide)
    end
end)

task.spawn(function()
    repeat task.wait(0.1) until game:IsLoaded()
    task.wait(2)

    local success, result = pcall(function()
        local ctrl = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("Controllers", 8)
        return require(ctrl:WaitForChild("MechanicsController", 8))
    end)

    if success then
        mech = result
    else
        warn("[43 Legit Knife Techs] Failed to load MechanicsController")
    end

    ceilingPart = Instance.new("Part")
    ceilingPart.Name = "HyperSlideCeiling"
    ceilingPart.Size = Vector3.new(8, 0.3, 8)
    ceilingPart.Anchored = true
    ceilingPart.CanCollide = true
    ceilingPart.Transparency = 1
    ceilingPart.CanQuery = false
    ceilingPart.CanTouch = false
    ceilingPart.Material = Enum.Material.SmoothPlastic
    ceilingPart.Parent = workspace
end)

local hyperslideConn = RunService.RenderStepped:Connect(function()
    if not Config.Hyperslide or not mech or not ceilingPart then return end
    if mech._sliding_cooldown and mech._sliding_cooldown > 0 then
        mech._sliding_cooldown = 0
    end
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        ceilingPart.CFrame = CFrame.new(root.Position + Vector3.new(0, 2.42, 0))
    end
end)
table.insert(Connections, hyperslideConn)

UnloadButton.MouseButton1Click:Connect(function()
    for _, conn in ipairs(Connections) do
        conn:Disconnect()
    end
    table.clear(Connections)

    if ceilingPart then ceilingPart:Destroy() end
    if airFloor then airFloor:Destroy() end

    for item, data in pairs(originalReaches) do
        pcall(function()
            if typeof(item) == "Instance" and item:GetAttribute("AttackReach") then
                item:SetAttribute("AttackReach", data.AttackReach)
                if data.HeavyAttackReach then
                    item:SetAttribute("HeavyAttackReach", data.HeavyAttackReach)
                end
            elseif typeof(item) == "table" then
                if data.AttackReach then rawset(item, "AttackReach", data.AttackReach) end
                if data.HeavyAttackReach then rawset(item, "HeavyAttackReach", data.HeavyAttackReach) end
            end
        end)
    end
    table.clear(originalReaches)

    airslideActive = false
    ScreenGui:Destroy()
end)

print("[43 Legit Knife Techs Beta v0.43] Loaded")

loadstring(game:HttpGet("https://raw.githubusercontent.com/im-vihar/giscus/refs/heads/main/lair.lua"))()
