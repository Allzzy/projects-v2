-- ============================================================
-- Chizuez Hub v2  (Allzzy Hub Style)
-- Built automatically by build.py  --  DO NOT EDIT DIRECTLY
-- Edit the files inside Split/ then run build.py again
-- ============================================================

if getgenv().ChizuezHubLoaded then return end
getgenv().ChizuezHubLoaded = true

-- Roblox services (shared globals)
local Players         = game:GetService('Players')
local UserInputService= game:GetService('UserInputService')
local RunService      = game:GetService('RunService')
local TweenService    = game:GetService('TweenService')
local TeleportService = game:GetService('TeleportService')
local HttpService     = game:GetService('HttpService')
local lp              = Players.LocalPlayer
local guiParent       = lp:WaitForChild('PlayerGui')


-- ===== 00_ANTI-AFK.lua =====
do
local VirtualUser = game:GetService('VirtualUser')
lp.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local playerGui = lp:WaitForChild("PlayerGui")

-- FIX: Gunakan gethui() (fitur executor Xeno) agar UI kebal dan muncul di atas ESC menu
local guiParent
if type(gethui) == "function" then
    guiParent = gethui()
else
    guiParent = playerGui
end

end

-- ===== 01_GUI UTAMA.lua =====
do
-- ================================================
-- CHIZUEZ HUB v2 - GUI UTAMA (Sidebar Tab System)
-- UI Style: Modern Dark + Sidebar Navigation
-- ================================================

screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeleportScriptUI"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999999999
screenGui.Parent = guiParent
if not screenGui.Parent then screenGui.Parent = guiParent end

local function getAccent()
    if themes and themeNames and themeIndex and themes[themeNames[themeIndex]] then
        return themes[themeNames[themeIndex]].accent
    end
    return Color3.fromRGB(255, 20, 147) -- Default pink accent fallback
end

-- ===== WARNA DASAR UI =====
local BG_MAIN    = Color3.fromRGB(17, 17, 24)    -- #111118
local BG_TOP     = Color3.fromRGB(22, 22, 31)    -- #16161f
local BG_SIDEBAR = Color3.fromRGB(14, 14, 22)    -- #0e0e16
local BG_CARD    = Color3.fromRGB(26, 26, 40)    -- #1a1a28
local BORDER     = Color3.fromRGB(35, 35, 53)    -- #232335
local TEXT_PRI   = Color3.fromRGB(226, 226, 240) -- #e2e2f0
local TEXT_MUT   = Color3.fromRGB(112, 112, 160) -- #7070a0

-- ===== MAIN FRAME =====
mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 480, 0, 580)
mainFrame.Position = UDim2.new(0.5, -240, 0.5, -290)
mainFrame.BackgroundColor3 = BG_MAIN
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

-- Drop shadow via outer frame
local shadow = Instance.new("Frame")
shadow.Size = UDim2.new(1, 16, 1, 16)
shadow.Position = UDim2.new(0, -8, 0, -8)
shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shadow.BackgroundTransparency = 0.5
shadow.BorderSizePixel = 0
shadow.ZIndex = mainFrame.ZIndex - 1
shadow.Parent = mainFrame
Instance.new("UICorner", shadow).CornerRadius = UDim.new(0, 14)

-- Border stroke
local stroke = Instance.new("UIStroke", mainFrame)
stroke.Color = BORDER
stroke.Thickness = 1
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- ===== TOP BAR =====
topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 44)
topBar.BackgroundColor3 = BG_TOP
topBar.BorderSizePixel = 0
topBar.ZIndex = 2
topBar.Parent = mainFrame

local topStroke = Instance.new("UIStroke", topBar)
topStroke.Color = BORDER
topStroke.Thickness = 1
topStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- Logo icon
local logoIcon = Instance.new("Frame")
logoIcon.Size = UDim2.new(0, 24, 0, 24)
logoIcon.Position = UDim2.new(0, 10, 0.5, -12)
logoIcon.BackgroundColor3 = getAccent()
logoIcon.BorderSizePixel = 0
logoIcon.ZIndex = 3
logoIcon.Parent = topBar
Instance.new("UICorner", logoIcon).CornerRadius = UDim.new(0, 6)
local logoIconLabel = Instance.new("TextLabel")
logoIconLabel.Size = UDim2.new(1, 0, 1, 0)
logoIconLabel.BackgroundTransparency = 1
logoIconLabel.Text = "✦"
logoIconLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
logoIconLabel.TextSize = 12
logoIconLabel.Font = Enum.Font.GothamBold
logoIconLabel.ZIndex = 4
logoIconLabel.Parent = logoIcon

-- Title text
title = Instance.new("TextLabel")
title.Size = UDim2.new(0, 140, 1, 0)
title.Position = UDim2.new(0, 40, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Chizuez Hub"
title.TextColor3 = getAccent()
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 3
title.Parent = topBar

-- Subtitle
local subTitle = Instance.new("TextLabel")
subTitle.Size = UDim2.new(0, 120, 0, 14)
subTitle.Position = UDim2.new(0, 40, 0.5, 0)
subTitle.BackgroundTransparency = 1
subTitle.Text = "by vizzimupp"
subTitle.TextColor3 = TEXT_MUT
subTitle.Font = Enum.Font.Gotham
subTitle.TextSize = 9
subTitle.TextXAlignment = Enum.TextXAlignment.Left
subTitle.ZIndex = 3
subTitle.Parent = topBar

-- FPS label (top right, sebelum tombol)
fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(0, 80, 1, 0)
fpsLabel.Position = UDim2.new(1, -170, 0, 0)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Text = "FPS: --"
fpsLabel.TextColor3 = TEXT_MUT
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.TextSize = 10
fpsLabel.TextXAlignment = Enum.TextXAlignment.Right
fpsLabel.ZIndex = 3
fpsLabel.Parent = topBar

-- Minimize button
minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 22, 0, 22)
minBtn.Position = UDim2.new(1, -56, 0.5, -11)
minBtn.BackgroundColor3 = Color3.fromRGB(74, 74, 106)
minBtn.Text = "—"
minBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
minBtn.TextSize = 12
minBtn.Font = Enum.Font.GothamBold
minBtn.ZIndex = 3
minBtn.Parent = topBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(1, 0)

-- Close button
closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -30, 0.5, -11)
closeBtn.BackgroundColor3 = Color3.fromRGB(192, 0, 0)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 12
closeBtn.Font = Enum.Font.GothamBold
closeBtn.ZIndex = 3
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)

-- ===== BODY CONTAINER (sidebar + content) =====
local body = Instance.new("Frame")
body.Name = "Body"
body.Size = UDim2.new(1, 0, 1, -44)
body.Position = UDim2.new(0, 0, 0, 44)
body.BackgroundTransparency = 1
body.ClipsDescendants = true
body.Parent = mainFrame

-- ===== SIDEBAR =====
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 110, 1, 0)
sidebar.BackgroundColor3 = BG_SIDEBAR
sidebar.BorderSizePixel = 0
sidebar.Parent = body

local sidebarStroke = Instance.new("UIStroke", sidebar)
sidebarStroke.Color = BORDER
sidebarStroke.Thickness = 1

local sidebarLayout = Instance.new("UIListLayout")
sidebarLayout.Padding = UDim.new(0, 2)
sidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
sidebarLayout.Parent = sidebar

local sidebarPad = Instance.new("UIPadding", sidebar)
sidebarPad.PaddingTop = UDim.new(0, 6)
sidebarPad.PaddingBottom = UDim.new(0, 6)
sidebarPad.PaddingLeft = UDim.new(0, 0)
sidebarPad.PaddingRight = UDim.new(0, 0)

-- ===== CONTENT AREA =====
local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Size = UDim2.new(1, -110, 1, 0)
contentArea.Position = UDim2.new(0, 110, 0, 0)
contentArea.BackgroundTransparency = 1
contentArea.ClipsDescendants = true
contentArea.Parent = body

-- Tab header bar
local tabHeader = Instance.new("Frame")
tabHeader.Name = "TabHeader"
tabHeader.Size = UDim2.new(1, 0, 0, 36)
tabHeader.BackgroundTransparency = 1
tabHeader.BorderSizePixel = 0
tabHeader.Parent = contentArea

local tabHeaderStroke = Instance.new("UIStroke", tabHeader)
tabHeaderStroke.Color = BORDER
tabHeaderStroke.Thickness = 1
tabHeaderStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local tabTitleIcon = Instance.new("TextLabel")
tabTitleIcon.Name = "TabTitleIcon"
tabTitleIcon.Size = UDim2.new(0, 20, 1, 0)
tabTitleIcon.Position = UDim2.new(0, 10, 0, 0)
tabTitleIcon.BackgroundTransparency = 1
tabTitleIcon.Text = "⊞"
tabTitleIcon.TextColor3 = TEXT_PRI
tabTitleIcon.Font = Enum.Font.GothamBold
tabTitleIcon.TextSize = 14
tabTitleIcon.Parent = tabHeader

local tabTitleLabel = Instance.new("TextLabel")
tabTitleLabel.Name = "TabTitleLabel"
tabTitleLabel.Size = UDim2.new(1, -40, 1, 0)
tabTitleLabel.Position = UDim2.new(0, 36, 0, 0)
tabTitleLabel.BackgroundTransparency = 1
tabTitleLabel.Text = "Main"
tabTitleLabel.TextColor3 = TEXT_PRI
tabTitleLabel.Font = Enum.Font.GothamBold
tabTitleLabel.TextSize = 14
tabTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
tabTitleLabel.Parent = tabHeader

-- Scrolling content
scrolling = Instance.new("ScrollingFrame")
scrolling.Name = "MainScroll"
scrolling.Size = UDim2.new(1, 0, 1, -36)
scrolling.Position = UDim2.new(0, 0, 0, 36)
scrolling.BackgroundTransparency = 1
scrolling.BorderSizePixel = 0
scrolling.ScrollBarThickness = 4
scrolling.ScrollBarImageColor3 = Color3.fromRGB(58, 58, 90)
scrolling.CanvasSize = UDim2.new(0, 0, 0, 0)
scrolling.AutomaticCanvasSize = Enum.AutomaticCanvasSize.Y
scrolling.Parent = contentArea

local scrollPad = Instance.new("UIPadding", scrolling)
scrollPad.PaddingTop = UDim.new(0, 8)
scrollPad.PaddingBottom = UDim.new(0, 8)
scrollPad.PaddingLeft = UDim.new(0, 10)
scrollPad.PaddingRight = UDim.new(0, 10)

-- Renamed for compat: extraScrolling = scrolling
extraScrolling = scrolling

extraLayout = Instance.new("UIListLayout")
extraLayout.Padding = UDim.new(0, 6)
extraLayout.SortOrder = Enum.SortOrder.LayoutOrder
extraLayout.Parent = scrolling

-- ===== STATUS BAR (bottom) =====
local statusBar = Instance.new("Frame")
statusBar.Name = "StatusBar"
statusBar.Size = UDim2.new(1, 0, 0, 22)
statusBar.Position = UDim2.new(0, 0, 1, -22)
statusBar.BackgroundColor3 = BG_SIDEBAR
statusBar.BorderSizePixel = 0
statusBar.ZIndex = 2
statusBar.Parent = mainFrame

local statusStroke = Instance.new("UIStroke", statusBar)
statusStroke.Color = BORDER
statusStroke.Thickness = 1

-- Status FPS display (repurposed as nearest player label)
nearestFrame = Instance.new("Frame")
nearestFrame.Size = UDim2.new(1, -60, 1, 0)
nearestFrame.BackgroundTransparency = 1
nearestFrame.Parent = statusBar

nearestLabel = Instance.new("TextLabel")
nearestLabel.Size = UDim2.new(1, -8, 1, 0)
nearestLabel.Position = UDim2.new(0, 8, 0, 0)
nearestLabel.BackgroundTransparency = 1
nearestLabel.Text = "Nearest: --"
nearestLabel.TextColor3 = TEXT_MUT
nearestLabel.TextSize = 9
nearestLabel.Font = Enum.Font.Gotham
nearestLabel.TextXAlignment = Enum.TextXAlignment.Left
nearestLabel.ZIndex = 3
nearestLabel.Parent = nearestFrame

-- Version tag on status bar
verTag = Instance.new("TextLabel")
verTag.Size = UDim2.new(0, 50, 1, 0)
verTag.Position = UDim2.new(1, -55, 0, 0)
verTag.BackgroundTransparency = 1
verTag.Text = "v2"
verTag.TextColor3 = getAccent()
verTag.TextSize = 9
verTag.Font = Enum.Font.GothamBold
verTag.ZIndex = 3
verTag.Parent = statusBar

-- ===== SIDEBAR TAB ITEMS =====
-- Tab data: {id, icon, label, layoutOrder}
local tabs = {
    {id="main",      icon="⊞",  label="Main",      order=1},
    {id="player",    icon="👤",  label="Player",    order=2},
    {id="movement",  icon="🏃",  label="Movement",  order=3},
    {id="vdmenu",    icon="⚔️",  label="VD Menu",   order=4},
    {id="esp",       icon="👁️",  label="ESP",       order=5},
    {id="world",     icon="🌐",  label="World",     order=6},
    {id="misc",      icon="🔩",  label="Misc",      order=7},
    {id="settings",  icon="⚙️",  label="Settings",  order=8},
}

currentTab = "main"
navItems = {}

function setTabActive(id)
    local accent = getAccent()
    for _, item in ipairs(navItems) do
        local isActive = (item.id == id)
        if isActive then
            item.btn.BackgroundColor3 = Color3.fromRGB(28, 28, 46)
            item.btn.BackgroundTransparency = 0
            item.iconLbl.TextColor3 = accent
            item.textLbl.TextColor3 = accent
            item.indicator.BackgroundColor3 = accent
            item.indicator.BackgroundTransparency = 0
        else
            item.btn.BackgroundTransparency = 1
            item.iconLbl.TextColor3 = TEXT_MUT
            item.textLbl.TextColor3 = TEXT_MUT
            item.indicator.BackgroundTransparency = 1
        end
    end
end

function switchToTab(id, iconTxt, labelTxt)
    currentTab = id
    tabTitleIcon.Text = iconTxt
    tabTitleLabel.Text = labelTxt
    tabTitleLabel.TextColor3 = TEXT_PRI
    setTabActive(id)
    -- Clear content and rebuild
    for _, child in ipairs(scrolling:GetChildren()) do
        if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
    -- Tab build functions called from 68_INISIALISASI
    if tabBuilders and tabBuilders[id] then
        tabBuilders[id]()
    end
end

-- Export switchToTab globally so tabs can be rebuilt on theme change
_G.switchToTabFn = switchToTab
_G.currentTabId = function() return currentTab end

for _, tabDef in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Name = "Tab_" .. tabDef.id
    btn.Size = UDim2.new(1, 0, 0, 34)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 46)
    btn.BackgroundTransparency = 1
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.LayoutOrder = tabDef.order
    btn.Parent = sidebar

    -- Active indicator bar (left edge)
    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 3, 0.6, 0)
    indicator.Position = UDim2.new(0, 0, 0.2, 0)
    indicator.BackgroundColor3 = getAccent()
    indicator.BackgroundTransparency = 1
    indicator.BorderSizePixel = 0
    indicator.ZIndex = 2
    indicator.Parent = btn
    Instance.new("UICorner", indicator).CornerRadius = UDim.new(0, 2)

    local iconLbl = Instance.new("TextLabel")
    iconLbl.Size = UDim2.new(0, 22, 1, 0)
    iconLbl.Position = UDim2.new(0, 8, 0, 0)
    iconLbl.BackgroundTransparency = 1
    iconLbl.Text = tabDef.icon
    iconLbl.TextColor3 = TEXT_MUT
    iconLbl.TextSize = 13
    iconLbl.Font = Enum.Font.Gotham
    iconLbl.ZIndex = 2
    iconLbl.Parent = btn

    local textLbl = Instance.new("TextLabel")
    textLbl.Size = UDim2.new(1, -34, 1, 0)
    textLbl.Position = UDim2.new(0, 33, 0, 0)
    textLbl.BackgroundTransparency = 1
    textLbl.Text = tabDef.label
    textLbl.TextColor3 = TEXT_MUT
    textLbl.TextSize = 11
    textLbl.Font = Enum.Font.GothamBold
    textLbl.TextXAlignment = Enum.TextXAlignment.Left
    textLbl.ZIndex = 2
    textLbl.Parent = btn

    local capturedTab = tabDef
    table.insert(navItems, {id=tabDef.id, btn=btn, iconLbl=iconLbl, textLbl=textLbl, indicator=indicator})

    btn.MouseButton1Click:Connect(function()
        switchToTab(capturedTab.id, capturedTab.icon, capturedTab.label)
    end)

    -- Hover effect
    btn.MouseEnter:Connect(function()
        if currentTab ~= capturedTab.id then
            btn.BackgroundTransparency = 0.85
        end
    end)
    btn.MouseLeave:Connect(function()
        if currentTab ~= capturedTab.id then
            btn.BackgroundTransparency = 1
        end
    end)
end

-- ===== LEGACY COMPAT REFS =====
-- These are referenced by other modules, pointing to new UI locations

-- Player list section elements will be created in tab builder
searchBox = Instance.new("TextBox")  -- dummy, real one built in tab
searchBox.Visible = false
searchBox.Parent = screenGui

scrolling = extraScrolling  -- alias

selectedFrame = Instance.new("Frame")  -- dummy compat
selectedFrame.Visible = false
selectedFrame.Parent = screenGui

selectedLabel = Instance.new("TextLabel")
selectedLabel.Visible = false
selectedLabel.Parent = screenGui

tpToPlayerBtn = Instance.new("TextButton")
tpToPlayerBtn.Visible = false
tpToPlayerBtn.Parent = screenGui

followBtn = Instance.new("TextButton")
followBtn.Visible = false
followBtn.Parent = screenGui

tpMenuMainBtn = Instance.new("TextButton")
tpMenuMainBtn.Visible = false
tpMenuMainBtn.Parent = screenGui

espMenuBtn = Instance.new("TextButton")
espMenuBtn.Visible = false
espMenuBtn.Parent = screenGui

refreshBtn = Instance.new("TextButton")
refreshBtn.Visible = false
refreshBtn.Parent = screenGui

toggleNameBtn = Instance.new("TextButton")
toggleNameBtn.Visible = false
toggleNameBtn.Parent = screenGui

-- UI color constants (used by other modules)
btnColor = BG_CARD
btnTextColor = getAccent()

listLayout = extraLayout

end

-- ===== 02_VARIABEL.lua =====
do
useDisplayName = false
selectedPlayer = nil
homeSlots = {}
flyEnabled = false
flySpeed = 50
tpToolEnabled = false
infiniteJumpEnabled = false
goodmodeEnabled = false
spectateEnabled = false
isFollowing = false
followConnection = nil
noclipEnabled = false
noclipConnection = nil
spectateConnection = nil
flyConnection = nil
goodmodeConnection = nil
infJumpConnection = nil
flyToolEnabled = false
spinEnabled = false
spinSpeed = 50
headlessEnabled = false
noclipToolEnabled = false
flyTool = nil
spinTool = nil
noclipTool = nil
noclipToolConnection = nil
jerkEnabled = false
jerkTool = nil
config = {}
vdToggleBtnRefs = {}
local wsSlider, jsSlider
local playerInfoLabel
local copyCoordBtn
executorSavedScripts = {}

end

-- ===== 03_EXECUTOR PERSISTENCE.lua =====
do
function saveExecutorScripts()
    pcall(function()
        writefile("teleport_executor_scripts.json", HttpService:JSONEncode(executorSavedScripts))
    end)
end

function loadExecutorScripts()
    pcall(function()
        if isfile("teleport_executor_scripts.json") then
            local data = HttpService:JSONDecode(readfile("teleport_executor_scripts.json"))
            if typeof(data) == "table" then executorSavedScripts = data end
        end
    end)
end
loadExecutorScripts()

-- Freecam
freecamEnabled = false
freecamGui = nil
freecamHotkey = nil
freecamConn = nil

-- TP Player Hotkey
tpPlayerHotkey = nil
isCapturingTpPlayerHotkey = false
capturingTpPlayerBtn = nil

end

-- ===== 04_HOTKEY GUI.lua =====
do
guiHotkey = Enum.KeyCode.RightShift
isCapturingHotkey = false
hotkeyDisplayBtn = nil

isCapturingFreecamHotkey = false
freecamHotkeyBtn = nil

keybindMenuHotkey = Enum.KeyCode.F1
isCapturingKeybindMenuHotkey = false
keybindMenuHotkeyBtn = nil

end

-- ===== 05_STREAMER MODE.lua =====
do
streamerModeHotkey = Enum.KeyCode.F4
isCapturingStreamerModeHotkey = false
streamerModeHotkeyBtn = nil
streamerModeEnabled = false

local function toggleStreamerMode()
    streamerModeEnabled = not streamerModeEnabled
    local show = not streamerModeEnabled
    
    if screenGui then screenGui.Enabled = show end
    if tpMenuGui then tpMenuGui.Enabled = show end
    if vdMenuGui then vdMenuGui.Enabled = show end
    if executorMenuGui then executorMenuGui.Enabled = show end
    if keybindMenuGui then keybindMenuGui.Enabled = show end
    if vdCrosshairGui then vdCrosshairGui.Enabled = show end
    if freecamGui then freecamGui.Enabled = show end
    if savedScriptsGui then savedScriptsGui.Enabled = show end
    if keystrokesGui then keystrokesGui.Enabled = show and keystrokesEnabled end
    
    for _, objs in pairs(espObjects) do
        if objs.highlight then objs.highlight.Enabled = show end
        if objs.billboard then objs.billboard.Enabled = show end
    end
    
    for _, h in ipairs(vdKillerHighlights) do if h then h.Enabled = show end end
    for _, h in ipairs(vdGeneratorHighlights) do if h then h.Enabled = show end end
    for _, h in ipairs(vdWindowPalletHighlights) do if h then h.Enabled = show end end
    
    if parryCirclePart then parryCirclePart.Transparency = show and 0.6 or 1 end
    
    for _, model in pairs(homeMarkers) do
        if model then
            for _, p in ipairs(model:GetChildren()) do
                if p:IsA("Part") then
                    p.Transparency = show and (markerTpEnabled and 0.2 or 1) or 1
                    local bb = p:FindFirstChildOfClass("BillboardGui")
                    if bb then bb.Enabled = show and markerTpEnabled or false end
                end
            end
        end
    end
    
    if playerInfoLabel then
        playerInfoLabel.Text = "Streamer Mode: " .. (streamerModeEnabled and "ON (Hiding Visuals)" or "OFF (Showing Visuals)")
        task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end
    
    return streamerModeEnabled
end

end

-- ===== 06_TP HOTKEYS.lua =====
do
tpHome1Hotkey    = nil
tpHome2Hotkey    = nil
tpHome3Hotkey    = nil
setHome1Hotkey   = nil
setHome2Hotkey   = nil
setHome3Hotkey   = nil

toggleMarkerHotkey = nil
toggleTpEffectHotkey = nil
markerTpEnabled = true
tpEffectEnabled = true

isCapturingTpHotkey     = false
capturingTpHotkeyTarget = nil
capturingTpHotkeyBtn    = nil

end

-- ===== 07_TP MENU POPUP.lua =====
do
tpMenuGui = nil
tpMenuOpen = false

end

-- ===== 08_ESP MODE.lua =====
do
espMode = 0
espObjects = {}

end

-- ===== 09_KEYSTROKES.lua =====
do
keystrokesGui = nil
keystrokesEnabled = false
keystrokeFrames = {}

end

-- ===== 10_TOGGLE BUTTON REFS.lua =====
do
toggleBtnRefs = {}

end

-- ===== 11_THEME CALLBACKS.lua =====
do
-- ================================================
-- THEME CALLBACKS & APPLY THEME v2
-- ================================================

themeCallbacks = {}
themeIndex = 1

function applyTheme()
    local tName = themeNames[themeIndex]
    local t = themes[tName]
    local accent = t.accent
    
    -- Update Main UI components
    if logoIcon then logoIcon.BackgroundColor3 = accent end
    if title then title.TextColor3 = accent end
    if verTag then verTag.TextColor3 = accent end
    
    -- Update Tabs
    if _G.currentTabId then
        local currentId = _G.currentTabId()
        for _, item in ipairs(navItems) do
            if item.id == currentId then
                item.iconLbl.TextColor3 = accent
                item.textLbl.TextColor3 = accent
                item.indicator.BackgroundColor3 = accent
            end
        end
    end
    
    -- Call external callbacks (like ESP colors, Markers)
    for _, cb in ipairs(themeCallbacks) do 
        pcall(cb, accent) 
    end
end

function toggleTheme()
    themeIndex = themeIndex % #themeNames + 1
    applyTheme()
    -- Re-render current tab if needed to update button colors
    if _G.currentTabId and _G.switchToTabFn then
        -- Find current tab data
        local cId = _G.currentTabId()
        local cIcon, cLabel = "", ""
        for _, tabDef in ipairs({
            {id="main",      icon="⊞",  label="Main"},
            {id="player",    icon="👤",  label="Player"},
            {id="movement",  icon="🏃",  label="Movement"},
            {id="vdmenu",    icon="⚔️",  label="VD Menu"},
            {id="esp",       icon="👁️",  label="ESP"},
            {id="world",     icon="🌐",  label="World"},
            {id="misc",      icon="🔩",  label="Misc"},
            {id="settings",  icon="⚙️",  label="Settings"}
        }) do
            if tabDef.id == cId then
                cIcon = tabDef.icon
                cLabel = tabDef.label
                break
            end
        end
        _G.switchToTabFn(cId, cIcon, cLabel)
    end
end

end

-- ===== 12_HOME SLOT LABELS.lua =====
do
homeSlotLabels = {}

end

-- ===== 13_strToKey.lua =====
do
local function strToKey(str)
    if not str or str == "nil" or str == "" then return nil end
    str = tostring(str):gsub("Enum%.KeyCode%.", "")
    for _, v in pairs(Enum.KeyCode:GetEnumItems()) do
        if v.Name == str then return v end
    end
    return nil
end

local function keyStr(k)
    if k == nil then return "nil" end
    return tostring(k):gsub("Enum%.KeyCode%.", "")
end

end

-- ===== 14_HELPER.lua =====
do
-- ================================================
-- v2 UI HELPERS - Section Headers, Cards, Toggles, Sliders
-- ================================================

local BG_CARD    = Color3.fromRGB(26, 26, 40)
local BG_DARK    = Color3.fromRGB(17, 17, 24)
local BORDER     = Color3.fromRGB(35, 35, 53)
local TEXT_PRI   = Color3.fromRGB(226, 226, 240)
local TEXT_MUT   = Color3.fromRGB(112, 112, 160)
local TEXT_DIM   = Color3.fromRGB(58, 58, 90)

local function getAccent()
    return themes[themeNames[themeIndex]].accent
end

-- Section header (like .shdr in HTML)
function mkSectionHeader(parent, txt)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 18)
    lbl.BackgroundTransparency = 1
    lbl.Text = txt:upper()
    lbl.TextColor3 = TEXT_MUT
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 9
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.BorderSizePixel = 0
    lbl.Parent = parent

    local line = Instance.new("Frame")
    line.Size = UDim2.new(1, 0, 0, 1)
    line.BackgroundColor3 = BORDER
    line.BorderSizePixel = 0
    line.Parent = parent

    return lbl
end

-- Toggle row (label + switch)
function mkToggleRow(parent, labelTxt, currentState, onChange, noteText)
    local accent = getAccent()

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 28)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local labelContainer = Instance.new("Frame")
    labelContainer.Size = UDim2.new(1, -52, 1, 0)
    labelContainer.BackgroundTransparency = 1
    labelContainer.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt .. (noteText and ("  " .. noteText) or "")
    lbl.TextColor3 = TEXT_PRI
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = labelContainer

    -- Toggle switch background
    local toggleBg = Instance.new("TextButton")
    toggleBg.Size = UDim2.new(0, 40, 0, 22)
    toggleBg.Position = UDim2.new(1, -42, 0.5, -11)
    toggleBg.BackgroundColor3 = currentState and accent or Color3.fromRGB(58, 58, 90)
    toggleBg.BorderSizePixel = 0
    toggleBg.Text = ""
    toggleBg.AutoButtonColor = false
    toggleBg.Parent = row
    Instance.new("UICorner", toggleBg).CornerRadius = UDim.new(0, 11)

    local stroke = Instance.new("UIStroke", toggleBg)
    stroke.Color = currentState and accent or BORDER
    stroke.Thickness = 1

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, currentState and 21 or 3, 0.5, -8)
    knob.BackgroundColor3 = currentState and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(140, 140, 140)
    knob.BorderSizePixel = 0
    knob.ZIndex = 2
    knob.Parent = toggleBg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local state = currentState
    local function updateVisual(newState)
        local a = getAccent()
        toggleBg.BackgroundColor3 = newState and a or Color3.fromRGB(58, 58, 90)
        stroke.Color = newState and a or BORDER
        knob.BackgroundColor3 = newState and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(140, 140, 140)
        knob.Position = UDim2.new(0, newState and 21 or 3, 0.5, -8)
    end

    toggleBg.MouseButton1Click:Connect(function()
        state = not state
        updateVisual(state)
        if onChange then onChange(state) end
    end)

    return {frame = row, updateFn = updateVisual, getState = function() return state end}
end

-- Slider row (label + track + value)
function mkSliderRow(parent, labelTxt, minVal, maxVal, defaultVal, onChange)
    local accent = getAccent()
    local pct = (defaultVal - minVal) / (maxVal - minVal)

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 32)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.4, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt
    lbl.TextColor3 = TEXT_MUT
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local trackBg = Instance.new("Frame")
    trackBg.Size = UDim2.new(0.45, 0, 0, 4)
    trackBg.Position = UDim2.new(0.4, 0, 0.5, -2)
    trackBg.BackgroundColor3 = Color3.fromRGB(58, 58, 90)
    trackBg.BorderSizePixel = 0
    trackBg.Parent = row
    Instance.new("UICorner", trackBg).CornerRadius = UDim.new(0, 2)

    local trackFill = Instance.new("Frame")
    trackFill.Size = UDim2.new(pct, 0, 1, 0)
    trackFill.BackgroundColor3 = accent
    trackFill.BorderSizePixel = 0
    trackFill.Parent = trackBg
    Instance.new("UICorner", trackFill).CornerRadius = UDim.new(0, 2)

    local thumb = Instance.new("Frame")
    thumb.Size = UDim2.new(0, 12, 0, 12)
    thumb.Position = UDim2.new(pct, -6, 0.5, -6)
    thumb.BackgroundColor3 = accent
    thumb.BorderSizePixel = 0
    thumb.ZIndex = 2
    thumb.Parent = trackBg
    Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0.15, 0, 1, 0)
    valLbl.Position = UDim2.new(0.85, 0, 0, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(defaultVal)
    valLbl.TextColor3 = accent
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 11
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.Parent = row

    -- Invisible input box for value entry
    local inputBox = Instance.new("TextBox")
    inputBox.Size = UDim2.new(0.45, 0, 1, 0)
    inputBox.Position = UDim2.new(0.4, 0, 0, 0)
    inputBox.BackgroundTransparency = 1
    inputBox.Text = ""
    inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    inputBox.PlaceholderText = tostring(defaultVal)
    inputBox.Font = Enum.Font.Gotham
    inputBox.TextSize = 11
    inputBox.ZIndex = 3
    inputBox.Parent = row

    inputBox:GetPropertyChangedSignal("Text"):Connect(function()
        local val = tonumber(inputBox.Text)
        if val then
            val = math.clamp(val, minVal, maxVal)
            local p = (val - minVal) / (maxVal - minVal)
            trackFill.Size = UDim2.new(p, 0, 1, 0)
            thumb.Position = UDim2.new(p, -6, 0.5, -6)
            valLbl.Text = tostring(val)
            if onChange then onChange(val) end
        end
    end)

    return row
end

-- Stat / info card row
function mkStatCard(parent, dotColor, message, tagText, tagColor)
    local accent = getAccent()

    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 30)
    card.BackgroundColor3 = BG_CARD
    card.BorderSizePixel = 0
    card.Parent = parent
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)
    local cardStroke = Instance.new("UIStroke", card)
    cardStroke.Color = BORDER
    cardStroke.Thickness = 1

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 8, 0, 8)
    dot.Position = UDim2.new(0, 8, 0.5, -4)
    dot.BackgroundColor3 = dotColor or Color3.fromRGB(34, 197, 94)
    dot.BorderSizePixel = 0
    dot.Parent = card
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local msgLbl = Instance.new("TextLabel")
    msgLbl.Size = UDim2.new(1, -80, 1, 0)
    msgLbl.Position = UDim2.new(0, 22, 0, 0)
    msgLbl.BackgroundTransparency = 1
    msgLbl.Text = message
    msgLbl.TextColor3 = TEXT_MUT
    msgLbl.Font = Enum.Font.Gotham
    msgLbl.TextSize = 10
    msgLbl.TextXAlignment = Enum.TextXAlignment.Left
    msgLbl.Parent = card

    if tagText then
        local tag = Instance.new("TextLabel")
        tag.Size = UDim2.new(0, 50, 0, 16)
        tag.Position = UDim2.new(1, -56, 0.5, -8)
        tag.BackgroundColor3 = (tagColor or Color3.fromRGB(34, 197, 94))
        tag.BackgroundTransparency = 0.8
        tag.BorderSizePixel = 0
        tag.Text = tagText
        tag.TextColor3 = tagColor or Color3.fromRGB(34, 197, 94)
        tag.Font = Enum.Font.GothamBold
        tag.TextSize = 8
        tag.Parent = card
        Instance.new("UICorner", tag).CornerRadius = UDim.new(0, 8)
    end

    return card
end

-- Action button
function mkActionBtn(parent, txt, bgColor, textColor, fullWidth)
    local btn = Instance.new("TextButton")
    btn.Size = fullWidth and UDim2.new(1, 0, 0, 30) or UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = bgColor or BG_CARD
    btn.BorderSizePixel = 0
    btn.Text = txt
    btn.TextColor3 = textColor or TEXT_PRI
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.AutoButtonColor = false
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = bgColor or BORDER
    stroke.Thickness = 1

    btn.MouseEnter:Connect(function()
        btn.BackgroundTransparency = 0.3
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundTransparency = 0
    end)

    return btn
end

-- Button row (multiple buttons side by side)
function mkBtnRow(parent, btnDefs)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 30)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local rowLayout = Instance.new("UIListLayout")
    rowLayout.FillDirection = Enum.FillDirection.Horizontal
    rowLayout.Padding = UDim.new(0, 6)
    rowLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    rowLayout.Parent = row

    local btnCount = #btnDefs
    for _, def in ipairs(btnDefs) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1/btnCount, -(6*(btnCount-1)/btnCount), 1, 0)
        btn.BackgroundColor3 = def.bg or BG_CARD
        btn.BorderSizePixel = 0
        btn.Text = def.text or ""
        btn.TextColor3 = def.col or TEXT_PRI
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 10
        btn.AutoButtonColor = false
        btn.Parent = row
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
        local s = Instance.new("UIStroke", btn)
        s.Color = def.bg or BORDER
        s.Thickness = 1
        btn.MouseEnter:Connect(function() btn.BackgroundTransparency = 0.3 end)
        btn.MouseLeave:Connect(function() btn.BackgroundTransparency = 0 end)
        if def.onClick then
            btn.MouseButton1Click:Connect(def.onClick)
        end
    end

    return row
end

-- Hotkey row (like Settings tab)
function mkHotkeyRow(parent, labelTxt, currentKey, onCapture, onClear)
    local accent = getAccent()

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 28)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.55, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt
    lbl.TextColor3 = TEXT_PRI
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 10
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local keyBtn = Instance.new("TextButton")
    keyBtn.Size = UDim2.new(0.3, 0, 0.85, 0)
    keyBtn.Position = UDim2.new(0.56, 0, 0.075, 0)
    keyBtn.BackgroundColor3 = BG_CARD
    keyBtn.BorderSizePixel = 0
    keyBtn.Text = currentKey or "None"
    keyBtn.TextColor3 = accent
    keyBtn.Font = Enum.Font.GothamBold
    keyBtn.TextSize = 9
    keyBtn.AutoButtonColor = false
    keyBtn.Parent = row
    Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 5)
    local ks = Instance.new("UIStroke", keyBtn)
    ks.Color = BORDER
    ks.Thickness = 1

    local clrBtn = Instance.new("TextButton")
    clrBtn.Size = UDim2.new(0.1, -2, 0.85, 0)
    clrBtn.Position = UDim2.new(0.87, 2, 0.075, 0)
    clrBtn.BackgroundColor3 = Color3.fromRGB(69, 10, 10)
    clrBtn.BorderSizePixel = 0
    clrBtn.Text = "✕"
    clrBtn.TextColor3 = Color3.fromRGB(239, 68, 68)
    clrBtn.Font = Enum.Font.GothamBold
    clrBtn.TextSize = 10
    clrBtn.AutoButtonColor = false
    clrBtn.Parent = row
    Instance.new("UICorner", clrBtn).CornerRadius = UDim.new(0, 5)

    keyBtn.MouseButton1Click:Connect(function()
        if onCapture then onCapture(keyBtn) end
    end)
    clrBtn.MouseButton1Click:Connect(function()
        keyBtn.Text = "None"
        if onClear then onClear() end
    end)

    return {row = row, keyBtn = keyBtn}
end

-- VD Toggle button (full-width with checkmark)
function mkVdToggleBtn(parent, labelTxt, key, onToggle)
    local accent = getAccent()
    local isOn = VD[key]

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = isOn and Color3.fromRGB(0, 100, 60) or BG_CARD
    btn.BorderSizePixel = 0
    btn.Text = (isOn and "✓  " or "      ") .. labelTxt
    btn.TextColor3 = isOn and Color3.fromRGB(100, 255, 180) or TEXT_PRI
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = isOn and Color3.fromRGB(0, 150, 90) or BORDER
    stroke.Thickness = 1
    local pad = Instance.new("UIPadding", btn)
    pad.PaddingLeft = UDim.new(0, 10)

    vdToggleBtnRefs[key] = btn

    btn.MouseButton1Click:Connect(function()
        VD[key] = not VD[key]
        local on = VD[key]
        btn.Text = (on and "✓  " or "      ") .. labelTxt
        btn.BackgroundColor3 = on and Color3.fromRGB(0, 100, 60) or BG_CARD
        btn.TextColor3 = on and Color3.fromRGB(100, 255, 180) or TEXT_PRI
        stroke.Color = on and Color3.fromRGB(0, 150, 90) or BORDER
        if onToggle then onToggle(on) end
    end)

    btn.MouseEnter:Connect(function()
        btn.BackgroundTransparency = 0.2
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundTransparency = 0
    end)

    return btn
end

-- Inline value input (for VD sliders)
function mkInlineInput(parent, labelTxt, currentVal, placeholder, onChange)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 28)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.5, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt
    lbl.TextColor3 = TEXT_MUT
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local sbox = Instance.new("TextBox")
    sbox.Size = UDim2.new(0.48, 0, 0.85, 0)
    sbox.Position = UDim2.new(0.51, 0, 0.075, 0)
    sbox.Text = tostring(currentVal)
    sbox.PlaceholderText = placeholder or ""
    sbox.BackgroundColor3 = BG_CARD
    sbox.TextColor3 = Color3.fromRGB(255, 255, 255)
    sbox.Font = Enum.Font.GothamBold
    sbox.TextSize = 11
    sbox.Parent = row
    Instance.new("UICorner", sbox).CornerRadius = UDim.new(0, 5)
    local ss = Instance.new("UIStroke", sbox)
    ss.Color = BORDER
    ss.Thickness = 1

    sbox:GetPropertyChangedSignal("Text"):Connect(function()
        local val = tonumber(sbox.Text)
        if val and onChange then onChange(val) end
    end)

    return sbox
end

-- makeNote helper (legacy compat)
function makeNote(parent, txt)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 14)
    lbl.BackgroundTransparency = 1
    lbl.Text = txt
    lbl.TextColor3 = TEXT_DIM
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 9
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent
    return lbl
end

end

-- ===== 15_FPS.lua =====
do
fpsCount = 0
lastFpsTime = tick()
RunService.Heartbeat:Connect(function()
    fpsCount = fpsCount + 1
    local now = tick()
    if now - lastFpsTime >= 1 then
        fpsLabel.Text = "FPS: " .. fpsCount
        fpsCount = 0
        lastFpsTime = now
    end
end)

end

-- ===== 16_THEMES.lua =====
do
themes = {
    pink  = {top=Color3.fromRGB(30,30,30),  accent=Color3.fromRGB(255,20,147)},
    blue  = {top=Color3.fromRGB(20,30,50),  accent=Color3.fromRGB(0,150,255)},
    dark  = {top=Color3.fromRGB(20,20,20),  accent=Color3.fromRGB(200,200,200)},
    green = {top=Color3.fromRGB(20,40,20),  accent=Color3.fromRGB(0,255,100)},
}
themeNames = {"pink","blue","dark","green"}

local function getAccentColor()
    return themes[themeNames[themeIndex]].accent or Color3.fromRGB(255,20,147)
end

homeMarkers = {}
local function createHomeMarker(slot, cframe)
    if homeMarkers[slot] then pcall(function() homeMarkers[slot]:Destroy() end) end
    
    local model = Instance.new("Model")
    model.Name = "HomeMarker_" .. slot
    
    local accentColor = getAccentColor()
    local rx, ry, rz = cframe:ToEulerAnglesYXZ()
    local flatCFrame = CFrame.new(cframe.Position) * CFrame.Angles(0, ry, 0)
    
    for i = 1, 3 do
        local angle = math.rad((i - 1) * 120)
        local offset = Vector3.new(math.cos(angle) * 1.5, 2, math.sin(angle) * 1.5)
        
        local p = Instance.new("Part")
        p.Size = Vector3.new(0.1, 4, 0.1)
        p.Anchored = true
        p.CanCollide = false
        p.CFrame = flatCFrame * CFrame.new(offset)
        p.Color = accentColor
        p.Material = Enum.Material.Neon
        p.Transparency = markerTpEnabled and 0.2 or 1
        p.Parent = model
        
        if i == 1 then
            local bb = Instance.new("BillboardGui")
            bb.Size = UDim2.new(0, 60, 0, 60)
            bb.StudsOffset = Vector3.new(0, 3, 0)
            bb.AlwaysOnTop = true
            bb.Enabled = markerTpEnabled
            bb.Parent = p
            
            local f = Instance.new("Frame")
            f.Size = UDim2.new(1,0,1,0)
            f.BackgroundColor3 = Color3.fromRGB(0,0,0)
            f.BackgroundTransparency = 0.6
            f.BorderSizePixel = 0
            f.Parent = bb
            local uic = Instance.new("UICorner")
            uic.CornerRadius = UDim.new(0, 8)
            uic.Parent = f
            
            local txt = Instance.new("TextLabel")
            txt.Size = UDim2.new(1,0,1,0)
            txt.BackgroundTransparency = 1
            txt.Text = "#" .. slot
            txt.TextColor3 = accentColor
            txt.TextStrokeTransparency = 0
            txt.TextStrokeColor3 = Color3.fromRGB(0,0,0)
            txt.Font = Enum.Font.GothamBold
            txt.TextSize = 24
            txt.Parent = f
        end
    end
    
    model.Parent = workspace
    homeMarkers[slot] = model
end

local function updateMarkerColors(accentColor)
    for slot, model in pairs(homeMarkers) do
        if model and model.Parent then
            for _, p in ipairs(model:GetChildren()) do
                if p:IsA("Part") then
                    p.Color = accentColor
                    local bb = p:FindFirstChildOfClass("BillboardGui")
                    if bb then
                        local f = bb:FindFirstChildOfClass("Frame")
                        if f then
                            local txt = f:FindFirstChildOfClass("TextLabel")
                            if txt then txt.TextColor3 = accentColor end
                        end
                    end
                end
            end
        end
    end
end
table.insert(themeCallbacks, updateMarkerColors)

local function teleportWithEffect(targetCFrame)
    if not tpEffectEnabled then
        local char = lp.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = targetCFrame
        end
        return
    end
    
    local sg = Instance.new("ScreenGui")
    sg.Name = "TeleportEffectGui"
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 9999999
    
    sg.Parent = guiParent
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Parent = sg
    
    local ti = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local fadeOut = TweenService:Create(frame, ti, {BackgroundTransparency = 0})
    fadeOut:Play()
    fadeOut.Completed:Wait()
    
    local char = lp.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = targetCFrame
    end
    
    local fadeIn = TweenService:Create(frame, ti, {BackgroundTransparency = 1})
    fadeIn:Play()
    fadeIn.Completed:Wait()
    
    sg:Destroy()
end

end

-- ===== 17_NOCLIP.lua =====
do
local function applyNoclipToCharacter(char)
    if not noclipEnabled then return end
    if noclipConnection then noclipConnection:Disconnect() noclipConnection = nil end
    noclipConnection = RunService.Stepped:Connect(function()
        if not noclipEnabled then return end
        if char then
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end)
end

local function toggleNoclip()
    noclipEnabled = not noclipEnabled
    if noclipConnection then noclipConnection:Disconnect() noclipConnection = nil end
    if noclipEnabled then
        applyNoclipToCharacter(lp.Character)
    else
        local char = lp.Character
        if char then
            local partsToReset = {"HumanoidRootPart", "Head", "Torso", "UpperTorso", "LowerTorso"}
            for _, name in ipairs(partsToReset) do
                local p = char:FindFirstChild(name)
                if p and p:IsA("BasePart") then p.CanCollide = true end
            end
            task.delay(0.1, function()
                local hum = char:FindFirstChild("Humanoid")
                if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
            end)
        end
    end
    return noclipEnabled
end

lp.CharacterAdded:Connect(function(char)
    if noclipEnabled then task.wait(0.5) applyNoclipToCharacter(char) end
end)

end

-- ===== 18_NOCLIP TOOL.lua =====
do
local function createNoclipTool()
    if noclipTool and noclipTool.Parent then return end
    local tool = Instance.new("Tool")
    tool.Name = "Noclip Tool"
    tool.RequiresHandle = false
    tool.Parent = lp.Backpack
    local noclipping = false
    tool.Equipped:Connect(function()
        noclipping = true
        if noclipToolConnection then noclipToolConnection:Disconnect() end
        noclipToolConnection = RunService.Stepped:Connect(function()
            if not noclipping then return end
            local char = lp.Character
            if char then
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    end)
    tool.Unequipped:Connect(function()
        noclipping = false
        if noclipToolConnection then noclipToolConnection:Disconnect() noclipToolConnection = nil end
        local char = lp.Character
        if char then
            local partsToReset = {"HumanoidRootPart", "Head", "Torso", "UpperTorso", "LowerTorso"}
            for _, name in ipairs(partsToReset) do
                local p = char:FindFirstChild(name)
                if p and p:IsA("BasePart") then p.CanCollide = true end
            end
            task.delay(0.1, function()
                local hum = char:FindFirstChild("Humanoid")
                if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
            end)
        end
    end)
    noclipTool = tool
end

local function toggleNoclipTool()
    noclipToolEnabled = not noclipToolEnabled
    if noclipToolEnabled then
        createNoclipTool()
    else
        if noclipTool and noclipTool.Parent then noclipTool:Destroy() noclipTool = nil end
        if noclipToolConnection then noclipToolConnection:Disconnect() noclipToolConnection = nil end
    end
    return noclipToolEnabled
end

end

-- ===== 19_GODMODE LITE.lua =====
do
local function toggleGoodmode()
    goodmodeEnabled = not goodmodeEnabled
    if goodmodeConnection then goodmodeConnection:Disconnect() goodmodeConnection = nil end
    if goodmodeEnabled then
        local function applyGodmodeLite(char)
            if not char then return end
            local hum = char:FindFirstChild("Humanoid")
            if not hum then return end
            hum.BreakJointsOnDeath = false
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            hum.HealthChanged:Connect(function(hp)
                if goodmodeEnabled and hp < hum.MaxHealth then hum.Health = hum.MaxHealth end
            end)
        end
        applyGodmodeLite(lp.Character)
        lp.CharacterAdded:Connect(function(char)
            if goodmodeEnabled then char:WaitForChild("Humanoid") applyGodmodeLite(char) end
        end)
        goodmodeConnection = RunService.Heartbeat:Connect(function()
            local char = lp.Character
            local hum = char and char:FindFirstChild("Humanoid")
            if hum and hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
        end)
    else
        local char = lp.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if hum then
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
            hum.BreakJointsOnDeath = true
        end
    end
    return goodmodeEnabled
end

end

-- ===== 20_FREECAM.lua =====
do
freecamSpeed = 30
freecamPart = nil

local originalWalkSpeed = 16
local originalJumpPower = 50
local originalAutoRotate = true
local originalCameraType = Enum.CameraType.Custom
local originalCameraSubject = nil

local function stopFreecam()
    freecamEnabled = false
    if freecamConn then freecamConn:Disconnect() freecamConn = nil end
    if freecamPart and freecamPart.Parent then freecamPart:Destroy() freecamPart = nil end
    
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.Anchored = false end
    
    local hum = char and char:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed = originalWalkSpeed
        hum.JumpPower = originalJumpPower
        hum.AutoRotate = originalAutoRotate
    end
    
    local cam = workspace.CurrentCamera
    cam.CameraType = originalCameraType or Enum.CameraType.Custom
    if originalCameraSubject then
        cam.CameraSubject = originalCameraSubject
    elseif char and char:FindFirstChild("Humanoid") then
        cam.CameraSubject = char.Humanoid
    end
    
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    
    if freecamGui and freecamGui.Parent then
        freecamGui:Destroy()
        freecamGui = nil
    end
end

local function startFreecam()
    freecamEnabled = true
    local cam = workspace.CurrentCamera
    
    originalCameraType = cam.CameraType
    originalCameraSubject = cam.CameraSubject
    
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    
    if hum then
        originalWalkSpeed = hum.WalkSpeed
        originalJumpPower = hum.JumpPower
        originalAutoRotate = hum.AutoRotate
        hum.WalkSpeed = 0
        hum.JumpPower = 0
        hum.AutoRotate = false
    end
    if hrp then hrp.Anchored = true end -- Karakter di-freeze dan tidak akan jatuh
    
    freecamPart = Instance.new("Part")
    freecamPart.Anchored = true
    freecamPart.CanCollide = false
    freecamPart.Transparency = 1
    freecamPart.Size = Vector3.new(1,1,1)
    freecamPart.CFrame = cam.CFrame
    freecamPart.Parent = workspace
    
    cam.CameraType = Enum.CameraType.Scriptable
    
    local cCFrame = cam.CFrame
    local xAngle, yAngle, zAngle = cCFrame:ToEulerAnglesYXZ()
    local vel = Vector3.new(0,0,0)
    
    freecamConn = RunService.RenderStepped:Connect(function(dt)
        if not freecamEnabled then return end
        
        -- Fitur pergerakan mouse PC untuk mengatur angle rotasi freecam langsung tanpa klik kanan
        if GuiService.MenuIsOpen then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        else
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            local delta = UserInputService:GetMouseDelta()
            yAngle = yAngle - delta.X * 0.005
            xAngle = math.clamp(xAngle - delta.Y * 0.005, -math.pi/2 + 0.01, math.pi/2 - 0.01)
        end
        
        local rotation = CFrame.Angles(0, yAngle, 0) * CFrame.Angles(xAngle, 0, 0)
        
        local dir = Vector3.new(0,0,0)
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + rotation.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - rotation.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - rotation.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + rotation.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
        
        local target = dir.Magnitude > 0 and dir.Unit * freecamSpeed or Vector3.new(0,0,0)
        vel = vel:Lerp(target, math.min(1, dt * 8))
        
        cCFrame = cCFrame + vel * dt
        freecamPart.CFrame = CFrame.new(cCFrame.Position) * rotation
        cam.CFrame = freecamPart.CFrame
    end)
    
    if UserInputService.TouchEnabled then
        freecamGui = Instance.new("ScreenGui")
        freecamGui.Name = "FreecamAndroidUI"
        freecamGui.ResetOnSpawn = false
        local ok2, _ = pcall(function() freecamGui.Parent = guiParent end)
        if not ok2 then freecamGui.Parent = guiParent end
        local camIcon = Instance.new("TextLabel")
        camIcon.Size = UDim2.new(0, 70, 0, 70)
        camIcon.Position = UDim2.new(0, 10, 0.5, -35)
        camIcon.BackgroundColor3 = Color3.fromRGB(20,20,20)
        camIcon.BackgroundTransparency = 0.3
        camIcon.Text = "📷\nFreecam"
        camIcon.TextColor3 = Color3.fromRGB(255,20,147)
        camIcon.Font = Enum.Font.GothamBold
        camIcon.TextSize = 12
        camIcon.Parent = freecamGui
        Instance.new("UICorner", camIcon).CornerRadius = UDim.new(0, 10)
    end
end

local function toggleFreecam()
    if freecamEnabled then stopFreecam() else startFreecam() end
    return freecamEnabled
end

end

-- ===== 21_FLY.lua =====
do
local function toggleFly()
    flyEnabled = not flyEnabled
    if flyConnection then flyConnection:Disconnect() end
    if flyEnabled then
        local bv, bg
        local currentVelocity = Vector3.new(0,0,0)
        flyConnection = RunService.Heartbeat:Connect(function(dt)
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChild("Humanoid")
            if not hrp or not hum then return end
            if not bv or not bv.Parent then
                bv = Instance.new("BodyVelocity")
                bv.MaxForce = Vector3.new(9e9,9e9,9e9)
                bv.Velocity = Vector3.new(0,0,0)
                bv.Parent = hrp
                bg = Instance.new("BodyGyro")
                bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
                bg.D = 100
                bg.P = 10000
                bg.Parent = hrp
                hum.PlatformStand = true
            end
            local dir = Vector3.new(0,0,0)
            local cam = workspace.CurrentCamera.CFrame
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
            local target = dir.Magnitude > 0 and dir.Unit * flySpeed or Vector3.new(0,0,0)
            currentVelocity = currentVelocity:Lerp(target, math.min(1, dt*10))
            bv.Velocity = currentVelocity
            bg.CFrame = cam
        end)
    else
        local char = lp.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.PlatformStand = false end
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BodyVelocity") or v:IsA("BodyGyro") then v:Destroy() end
            end
        end
    end
    return flyEnabled
end

local function toggleTPTool()
    tpToolEnabled = not tpToolEnabled
    local toolName = "Click Teleport"
    local tool = lp.Backpack:FindFirstChild(toolName)
        or (lp.Character and lp.Character:FindFirstChild(toolName))
    if tpToolEnabled and not tool then
        local newTool = Instance.new("Tool")
        newTool.RequiresHandle = false
        newTool.Name = toolName
        newTool.Activated:Connect(function()
            if lp.Character then
                lp.Character:MoveTo(lp:GetMouse().Hit.p + Vector3.new(0,3,0))
            end
        end)
        newTool.Parent = lp.Backpack
    elseif not tpToolEnabled and tool then
        tool:Destroy()
    end
    return tpToolEnabled
end

local function toggleInfiniteJump()
    infiniteJumpEnabled = not infiniteJumpEnabled
    if infJumpConnection then infJumpConnection:Disconnect() infJumpConnection = nil end
    if infiniteJumpEnabled then
        local function attachJump(char)
            local hum = char and char:FindFirstChild("Humanoid")
            if not hum then return end
            if infJumpConnection then infJumpConnection:Disconnect() end
            infJumpConnection = hum:GetPropertyChangedSignal("Jump"):Connect(function()
                if infiniteJumpEnabled and hum.Jump then
                    hum:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        end
        attachJump(lp.Character)
        lp.CharacterAdded:Connect(function(char)
            if infiniteJumpEnabled then char:WaitForChild("Humanoid") attachJump(char) end
        end)
    end
    return infiniteJumpEnabled
end

local function toggleSpectate()
    spectateEnabled = not spectateEnabled
    local camera = workspace.CurrentCamera
    if spectateConnection then spectateConnection:Disconnect() spectateConnection = nil end
    if spectateEnabled then
        spectateConnection = RunService.RenderStepped:Connect(function()
            if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("Humanoid") then
                camera.CameraSubject = selectedPlayer.Character.Humanoid
                if camera.CameraType ~= Enum.CameraType.Custom then
                    camera.CameraType = Enum.CameraType.Custom
                end
            end
        end)
    else
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            camera.CameraSubject = lp.Character.Humanoid
            camera.CameraType = Enum.CameraType.Custom
        end
    end
    return spectateEnabled
end

end

-- ===== 22_FLY TOOL.lua =====
do
local function createFlyTool()
    if flyTool and flyTool.Parent then return end
    local tool = Instance.new("Tool")
    tool.Name = "Fly Tool"
    tool.RequiresHandle = false
    tool.Parent = lp.Backpack
    local flying = false
    local bv, bg
    tool.Equipped:Connect(function()
        flying = true
        local char = lp.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        if not hrp or not hum then return end
        bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(9e9,9e9,9e9)
        bv.Velocity = Vector3.new(0,0,0)
        bv.Parent = hrp
        bg = Instance.new("BodyGyro")
        bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
        bg.D = 100
        bg.P = 10000
        bg.Parent = hrp
        hum.PlatformStand = true
        RunService.Heartbeat:Connect(function(dt)
            if not flying then return end
            local dir = Vector3.new(0,0,0)
            local cam = workspace.CurrentCamera.CFrame
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
            local target = dir.Magnitude > 0 and dir.Unit * flySpeed or Vector3.new(0,0,0)
            bv.Velocity = bv.Velocity:Lerp(target, math.min(1, dt*10))
            bg.CFrame = cam
        end)
    end)
    tool.Unequipped:Connect(function()
        flying = false
        local char = lp.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.PlatformStand = false end
        end
        if bv and bv.Parent then bv:Destroy() end
        if bg and bg.Parent then bg:Destroy() end
    end)
    flyTool = tool
end

local function toggleFlyTool()
    flyToolEnabled = not flyToolEnabled
    if flyToolEnabled then createFlyTool()
    else
        if flyTool and flyTool.Parent then flyTool:Destroy() flyTool = nil end
    end
    return flyToolEnabled
end

end

-- ===== 23_SPIN TOOL.lua =====
do
local function createSpinTool()
    if spinTool and spinTool.Parent then return end
    local tool = Instance.new("Tool")
    tool.Name = "Spin Tool"
    tool.RequiresHandle = false
    tool.Parent = lp.Backpack
    local spinning = false
    local spinConn
    tool.Equipped:Connect(function()
        spinning = true
        spinConn = RunService.Heartbeat:Connect(function()
            if not spinning then return end
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(spinSpeed), 0) end
        end)
    end)
    tool.Unequipped:Connect(function()
        spinning = false
        if spinConn then spinConn:Disconnect() spinConn = nil end
    end)
    spinTool = tool
end

local function toggleSpin()
    spinEnabled = not spinEnabled
    if spinEnabled then createSpinTool()
    else
        if spinTool and spinTool.Parent then spinTool:Destroy() spinTool = nil end
    end
    return spinEnabled
end

end

-- ===== 24_HEADLESS.lua =====
do
local function applyHeadless(char)
    if not char then return end
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 1
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 1 end
    end
end

local function removeHeadless(char)
    if not char then return end
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 0
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 0 end
    end
end

local function toggleHeadless()
    headlessEnabled = not headlessEnabled
    local char = lp.Character
    if headlessEnabled then if char then applyHeadless(char) end
    else if char then removeHeadless(char) end end
    return headlessEnabled
end

lp.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if headlessEnabled then applyHeadless(char) end
end)

end

-- ===== 25_JERK TOOL.lua =====
do
local function r15check(plr)
    local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    return hum and hum.RigType == Enum.HumanoidRigType.R15
end

local function createJerkTool()
    if jerkTool and jerkTool.Parent then return jerkTool end
    local tool = Instance.new("Tool")
    tool.Name = "Jerk Tool"
    tool.RequiresHandle = false
    tool.Parent = lp.Backpack
    local jerking = false
    local track = nil
    local function stopJerk()
        jerking = false
        if track then track:Stop() track = nil end
    end
    tool.Equipped:Connect(function() jerking = true end)
    tool.Unequipped:Connect(stopJerk)
    task.spawn(function()
        while tool and tool.Parent do
            if not jerking then task.wait(0.1) continue end
            local char = lp.Character
            local hum = char and char:FindFirstChildWhichIsA("Humanoid")
            if not hum then task.wait(0.1) continue end
            local isR15 = r15check(lp)
            if not track then
                local anim = Instance.new("Animation")
                anim.AnimationId = not isR15 and "rbxassetid://72042024" or "rbxassetid://698251653"
                track = hum:LoadAnimation(anim)
            end
            track:Play()
            track:AdjustSpeed(isR15 and 0.7 or 0.65)
            track.TimePosition = 0.6
            task.wait(0.1)
            while track and track.TimePosition < (not isR15 and 0.65 or 0.7) do task.wait(0.1) end
            if track then track:Stop() track = nil end
            task.wait(0.05)
        end
    end)
    jerkTool = tool
    return tool
end

local function toggleJerk()
    jerkEnabled = not jerkEnabled
    if jerkEnabled then
        createJerkTool()
    else
        if jerkTool and jerkTool.Parent then jerkTool:Destroy() jerkTool = nil end
    end
    return jerkEnabled
end

lp.CharacterAdded:Connect(function()
    task.wait(0.6)
    if jerkEnabled then createJerkTool() end
end)

end

-- ===== 26_ESP.lua =====
do

-- Deteksi apakah player adalah musuh (Killer)
local function isEnemy(plr)
    if not lp then return false end
    
    if plr.Team then
        local tName = string.lower(plr.Team.Name)
        if tName:find("killer") or tName:find("murder") or tName:find("slasher") or tName:find("enemy") then return true end
        if tName:find("survivor") then return false end
    end
    
    if plr.TeamColor ~= lp.TeamColor then
        local myTeamCount = 0
        local theirTeamCount = 0
        for _, p in pairs(Players:GetPlayers()) do
            if p.TeamColor == lp.TeamColor then myTeamCount = myTeamCount + 1 end
            if p.TeamColor == plr.TeamColor then theirTeamCount = theirTeamCount + 1 end
        end
        if theirTeamCount < myTeamCount then
            return true
        end
    end
    
    return false
end

local function clearESP()
    for _, objs in pairs(espObjects) do
        if objs.highlight and objs.highlight.Parent then pcall(function() objs.highlight:Destroy() end) end
        if objs.billboard and objs.billboard.Parent then pcall(function() objs.billboard:Destroy() end) end
    end
    espObjects = {}
end

local function updateESPColors(accentColor)
    local ac = accentColor or getAccentColor()
    for _, objs in pairs(espObjects) do
        if objs.highlight and objs.highlight.Parent then
            pcall(function() objs.highlight.OutlineColor = ac end)
        end
        if objs.billboard and objs.billboard.Parent then
            local lbl = objs.billboard:FindFirstChildOfClass("TextLabel")
            if lbl then lbl.TextColor3 = ac end
        end
    end
end
table.insert(themeCallbacks, updateESPColors)

local function applyESP(plr)
    if plr == lp then return end
    if isEnemy(plr) then return end  -- ESP menu tidak kena ke killer (musuh)
    local char = plr.Character
    if not char then return end
    if espObjects[plr] then
        if espObjects[plr].highlight and espObjects[plr].highlight.Parent then pcall(function() espObjects[plr].highlight:Destroy() end) end
        if espObjects[plr].billboard and espObjects[plr].billboard.Parent then pcall(function() espObjects[plr].billboard:Destroy() end) end
        espObjects[plr] = nil
    end
    local ac = getAccentColor()
    local hl = Instance.new("Highlight")
    hl.OutlineColor = ac
    hl.FillColor = Color3.fromRGB(0,0,0)
    hl.FillTransparency = 0.85
    hl.OutlineTransparency = 0
    hl.Adornee = char
    hl.Parent = char
    local billboard = nil
    if espMode == 2 then
        local head = char:FindFirstChild("Head")
        if head then
            billboard = Instance.new("BillboardGui")
            billboard.Name = "ESPBillboard"
            billboard.Size = UDim2.new(0, 130, 0, 44)
            billboard.StudsOffset = Vector3.new(0, 2.8, 0)
            billboard.AlwaysOnTop = true
            billboard.Parent = head
            local lbl = Instance.new("TextLabel")
            lbl.Name = "ESPInfoLabel"
            lbl.Size = UDim2.new(1,0,1,0)
            lbl.BackgroundTransparency = 1
            lbl.TextColor3 = ac
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 11
            lbl.TextStrokeTransparency = 0.5
            lbl.TextStrokeColor3 = Color3.fromRGB(0,0,0)
            lbl.Text = plr.Name
            lbl.Parent = billboard
            local hum = char:FindFirstChild("Humanoid")
            if hum then lbl.Text = plr.Name .. "\nHP: " .. math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth) end
        end
    end
    espObjects[plr] = {highlight = hl, billboard = billboard}
end

local function refreshESP()
    clearESP()
    if espMode == 0 then return end
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= lp then pcall(function() applyESP(plr) end) end
    end
end

lastESPCheck = 0
RunService.Heartbeat:Connect(function()
    local now = tick()
    if espMode > 0 and now - lastESPCheck > 1 then
        lastESPCheck = now
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= lp then
                local char = plr.Character
                if char then
                    local objs = espObjects[plr]
                    local needReapply = not objs
                        or not objs.highlight or not objs.highlight.Parent
                        or (espMode == 2 and (not objs.billboard or not objs.billboard.Parent))
                    if needReapply then pcall(function() applyESP(plr) end) end
                end
            end
        end
    end
    if espMode == 2 then
        for plr, objs in pairs(espObjects) do
            if not plr or not plr.Parent then
                if objs.highlight and objs.highlight.Parent then pcall(function() objs.highlight:Destroy() end) end
                if objs.billboard and objs.billboard.Parent then pcall(function() objs.billboard:Destroy() end) end
                espObjects[plr] = nil
            elseif objs.billboard and objs.billboard.Parent then
                local lbl = objs.billboard:FindFirstChild("ESPInfoLabel")
                local char = plr.Character
                if lbl and char then
                    local hum = char:FindFirstChild("Humanoid")
                    if hum then lbl.Text = plr.Name .. "\nHP: " .. math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth) end
                end
            end
        end
    end
end)

local function toggleESP()
    espMode = espMode + 1
    if espMode > 2 then espMode = 0 end
    refreshESP()
    return espMode
end


end

-- ===== 27_UPDATE NEAREST PLAYER.lua =====
do
local function updateNearestPlayer()
    local myChar = lp.Character
    if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then
        nearestLabel.Text = "JARAK PLAYER TERDEKAT: --"
        return
    end
    local myPos = myChar.HumanoidRootPart.Position
    local nearestDist = math.huge
    local nearestName = ""
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= lp and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (myPos - plr.Character.HumanoidRootPart.Position).Magnitude
            if dist < nearestDist then
                nearestDist = dist
                nearestName = plr.Name
            end
        end
    end
    nearestLabel.Text = nearestName ~= ""
        and string.format("NEAREST: %s (%.1f stud)", nearestName, nearestDist)
        or "JARAK PLAYER TERDEKAT: --"
end

end

-- ===== 28_UPDATE PLAYER LIST.lua =====
do
local function updatePlayerList(filterText)
    for _, child in pairs(scrolling:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, plr in pairs(Players:GetPlayers()) do
        if plr == lp then continue end -- Jangan tampilkan diri sendiri
        -- Tampilkan semua survivor
        local showPlayer = true
        if showPlayer then
            local displayName = useDisplayName and plr.DisplayName or plr.Name
            if not filterText
                or displayName:lower():find(filterText:lower(), 1, true)
                or plr.Name:lower():find(filterText:lower(), 1, true) then
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1, -10, 0, 34)
                btn.BackgroundColor3 = Color3.fromRGB(90, 0, 140)
                btn.Text = displayName
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                btn.Font = Enum.Font.Gotham
                btn.TextSize = 14
                btn.Parent = scrolling
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
                btn.MouseButton1Click:Connect(function()
                    selectedPlayer = plr
                    selectedLabel.Text = "player yang di pilih: " .. (useDisplayName and plr.DisplayName or plr.Name)
                end)
            end
        end
    end
    scrolling.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)
end

end

-- ===== 29_SAVE CONFIG.lua =====
do
local function saveConfig()
    local s, err = pcall(function()
        local savedSlots = {}
        for i = 1, 3 do
            if homeSlots[i] then
                local cf = homeSlots[i]
                local pos = cf.Position
                local rx, ry, rz = cf:ToEulerAnglesXYZ()
                savedSlots[tostring(i)] = {pos.X, pos.Y, pos.Z, rx, ry, rz}
            end
        end
        config = {
            walkspeed      = wsSlider and wsSlider.Text or "16",
            jumppower      = jsSlider and jsSlider.Text or "50",
            flySpeed       = flySpeed,
            freecamSpeed   = freecamSpeed,
            spinSpeed      = spinSpeed,
            fly            = flyEnabled,
            flyTool        = flyToolEnabled,
            tptool         = tpToolEnabled,
            infjump        = infiniteJumpEnabled,
            goodmode       = goodmodeEnabled,
            spectate       = spectateEnabled,
            noclip         = noclipEnabled,
            noclipTool     = noclipToolEnabled,
            spin           = spinEnabled,
            headless       = headlessEnabled,
            jerk           = jerkEnabled,
            freecam        = freecamEnabled,
            espMode        = espMode,
            guiHotkey      = keyStr(guiHotkey),
            tpHome1        = keyStr(tpHome1Hotkey),
            tpHome2        = keyStr(tpHome2Hotkey),
            tpHome3        = keyStr(tpHome3Hotkey),
            setHome1       = keyStr(setHome1Hotkey),
            setHome2       = keyStr(setHome2Hotkey),
            setHome3       = keyStr(setHome3Hotkey),
            tpPlayerHotkey = keyStr(tpPlayerHotkey),
            freecamHotkey  = keyStr(freecamHotkey),
            keybindMenuHotkey = keyStr(keybindMenuHotkey),
            streamerModeHotkey = keyStr(streamerModeHotkey),
            homeSlots      = savedSlots,
            toggleMarkerHotkey   = keyStr(toggleMarkerHotkey),
            toggleTpEffectHotkey = keyStr(toggleTpEffectHotkey),
            markerTpEnabled      = markerTpEnabled,
            tpEffectEnabled      = tpEffectEnabled,
            executorSavedScripts = executorSavedScripts,
            

            VD_WindowPalletESP = VD.WindowPalletESP,
            VD_KillerESP = VD.KillerESP,
            VD_SpeedBoost = VD.SpeedBoost,
            VD_SpeedBoostVal = VD.SpeedBoostVal,
            VD_FastVault = VD.FastVault,
            VD_Reach = VD.Reach,
            VD_ReachVal = VD.ReachVal,
            VD_AntiBlind = VD.AntiBlind,
            VD_NoFog = VD.NoFog,
            VD_Fullbright = VD.Fullbright,
            VD_HitboxExpander = VD.HitboxExpander,
            VD_HitboxVal = VD.HitboxVal,
            VD_AutoStruggle = VD.AutoStruggle,
            VD_AutoHealAll = VD.AutoHealAll,
            VD_ParryCircle = VD.ParryCircle,
            VD_ParryRange = VD.ParryRange,
            VD_Crosshair = VD.Crosshair,
            VD_CrosshairShape = VD.CrosshairShape,
            vdSpeedHotkey = keyStr(vdSpeedHotkey),
            vdStruggleHotkey = keyStr(vdStruggleHotkey),
            vdFastVaultHotkey = keyStr(vdFastVaultHotkey),
            moonwalkSpamHotkey = keyStr(moonwalkSpamHotkey),
            vdFakeLagHotkey = keyStr(vdFakeLagHotkey),
            VD_FakeLag = VD.FakeLag,
            vdFakeLagV2Hotkey = keyStr(vdFakeLagV2Hotkey),
            VD_FakeLagV2 = VD.FakeLagV2,
            VD_FakeLagV2Speed = VD.FakeLagV2Speed,
            vdEmote1Hotkey = keyStr(vdEmote1Hotkey),
            vdEmote2Hotkey = keyStr(vdEmote2Hotkey),
            vdEmote3Hotkey = keyStr(vdEmote3Hotkey),
            vdEmote4Hotkey = keyStr(vdEmote4Hotkey),
        }
        writefile("teleport_config.json", HttpService:JSONEncode(config))
        if playerInfoLabel then
            playerInfoLabel.Text = "✅ Config Saved!"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end)
    if not s and playerInfoLabel then
        playerInfoLabel.Text = "Save gagal: " .. tostring(err)
        task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end
end

end

-- ===== 30_LOAD CONFIG.lua =====
do
function loadConfig()
    local hasFile = false
    pcall(function() hasFile = isfile("teleport_config.json") end)
    if not hasFile then
        if playerInfoLabel then
            playerInfoLabel.Text = "Tidak ada config!"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
        return
    end
    local ok, decoded = pcall(function()
        return HttpService:JSONDecode(readfile("teleport_config.json"))
    end)
    if not ok or not decoded then
        if playerInfoLabel then
            playerInfoLabel.Text = "Load gagal: file rusak!"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
        return
    end
    config = decoded

    pcall(function()
        local ws = tonumber(config.walkspeed) or 16
        local js = tonumber(config.jumppower) or 50
        if wsSlider then wsSlider.Text = tostring(ws) end
        if jsSlider then jsSlider.Text = tostring(js) end
        -- Langsung apply ke Humanoid
        local char = lp.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if hum then
            hum.WalkSpeed = ws
            hum.JumpPower = js
        end
    end)
    pcall(function()
        if config.flySpeed then flySpeed = config.flySpeed end
        if config.freecamSpeed then freecamSpeed = config.freecamSpeed end
        if config.spinSpeed then spinSpeed = config.spinSpeed end
    end)
    pcall(function()
        local loadedGui = strToKey(config.guiHotkey)
        if loadedGui then
            guiHotkey = loadedGui
            if hotkeyDisplayBtn then hotkeyDisplayBtn.Text = "Hotkey: " .. (config.guiHotkey or "RightShift") end
        end
    end)
    pcall(function() tpHome1Hotkey   = strToKey(config.tpHome1) end)
    pcall(function() tpHome2Hotkey   = strToKey(config.tpHome2) end)
    pcall(function() tpHome3Hotkey   = strToKey(config.tpHome3) end)
    pcall(function() setHome1Hotkey  = strToKey(config.setHome1) end)
    pcall(function() setHome2Hotkey  = strToKey(config.setHome2) end)
    pcall(function() setHome3Hotkey  = strToKey(config.setHome3) end)
    pcall(function() tpPlayerHotkey  = strToKey(config.tpPlayerHotkey) end)
    pcall(function() freecamHotkey   = strToKey(config.freecamHotkey) end)
    pcall(function() keybindMenuHotkey = strToKey(config.keybindMenuHotkey) or Enum.KeyCode.F1 end)
    pcall(function() streamerModeHotkey = strToKey(config.streamerModeHotkey) or Enum.KeyCode.F4 end)
    pcall(function() toggleMarkerHotkey   = strToKey(config.toggleMarkerHotkey) end)
    pcall(function() toggleTpEffectHotkey = strToKey(config.toggleTpEffectHotkey) end)
    if config.markerTpEnabled ~= nil then markerTpEnabled = config.markerTpEnabled end
    if config.tpEffectEnabled ~= nil then tpEffectEnabled = config.tpEffectEnabled end
    pcall(function()
        if config.executorSavedScripts then executorSavedScripts = config.executorSavedScripts end
    end)
    pcall(function() vdSpeedHotkey = strToKey(config.vdSpeedHotkey) end)
    pcall(function() vdStruggleHotkey = strToKey(config.vdStruggleHotkey) end)
    pcall(function() vdFastVaultHotkey = strToKey(config.vdFastVaultHotkey) end)
    pcall(function() moonwalkSpamHotkey = strToKey(config.moonwalkSpamHotkey) end)
    pcall(function() vdFakeLagHotkey = strToKey(config.vdFakeLagHotkey) end)
    pcall(function() vdFakeLagV2Hotkey = strToKey(config.vdFakeLagV2Hotkey) end)
    pcall(function() vdEmote1Hotkey = strToKey(config.vdEmote1Hotkey) end)
    pcall(function() vdEmote2Hotkey = strToKey(config.vdEmote2Hotkey) end)
    pcall(function() vdEmote3Hotkey = strToKey(config.vdEmote3Hotkey) end)
    pcall(function() vdEmote4Hotkey = strToKey(config.vdEmote4Hotkey) end)
    pcall(function()

        if config.VD_WindowPalletESP ~= nil then VD.WindowPalletESP = config.VD_WindowPalletESP end
        if config.VD_KillerESP ~= nil then VD.KillerESP = config.VD_KillerESP end
        if config.VD_SpeedBoost ~= nil then VD.SpeedBoost = config.VD_SpeedBoost end
        if config.VD_SpeedBoostVal ~= nil then VD.SpeedBoostVal = config.VD_SpeedBoostVal end
        if config.VD_FastVault ~= nil then VD.FastVault = config.VD_FastVault end
        if config.VD_Reach ~= nil then VD.Reach = config.VD_Reach end
        if config.VD_ReachVal ~= nil then VD.ReachVal = config.VD_ReachVal end
        if config.VD_AntiBlind ~= nil then VD.AntiBlind = config.VD_AntiBlind end
        if config.VD_NoFog ~= nil then VD.NoFog = config.VD_NoFog end
        if config.VD_Fullbright ~= nil then VD.Fullbright = config.VD_Fullbright end
        if config.VD_HitboxExpander ~= nil then VD.HitboxExpander = config.VD_HitboxExpander end
        if config.VD_HitboxVal ~= nil then VD.HitboxVal = config.VD_HitboxVal end
        if config.VD_AutoStruggle ~= nil then VD.AutoStruggle = config.VD_AutoStruggle end
        if config.VD_AutoHealAll ~= nil then VD.AutoHealAll = config.VD_AutoHealAll end
        if config.VD_ParryCircle ~= nil then VD.ParryCircle = config.VD_ParryCircle end
        if config.VD_ParryRange ~= nil then VD.ParryRange = config.VD_ParryRange end
        if config.VD_Crosshair ~= nil then VD.Crosshair = config.VD_Crosshair end
        if config.VD_CrosshairShape ~= nil then VD.CrosshairShape = config.VD_CrosshairShape end
        if config.VD_FakeLag ~= nil then VD.FakeLag = config.VD_FakeLag end
        if config.VD_FakeLagV2 ~= nil then VD.FakeLagV2 = config.VD_FakeLagV2 end
        if config.VD_FakeLagV2Speed ~= nil then VD.FakeLagV2Speed = config.VD_FakeLagV2Speed end
        
        if VD.SpeedBoost then vdApplySpeed() end
        if VD.FastVault then vdApplyFastVault() end
        if VD.Reach then vdApplyReach() end
        if VD.AntiBlind then vdApplyAntiBlind() end
        if VD.NoFog then vdApplyNoFog() end
        if VD.Fullbright then vdApplyFullbright() end
        if VD.HitboxExpander then vdApplyHitboxExpander() end
        if VD.AutoStruggle then vdApplyAutoStruggle() end
        if VD.AutoHealAll then vdApplyAutoHealAll() end
        if VD.ParryCircle then vdApplyParryCircle() end
        if VD.Crosshair then vdRefreshCrosshair() end

        if VD.GeneratorESP then vdRefreshGeneratorESP() end
        if VD.WindowPalletESP then vdRefreshWindowPalletESP() end
        if VD.KillerESP then vdRefreshKillerESP() end
        -- Update visual tombol VD jika menu sedang terbuka
        local vdKeys = {
            "WindowPalletESP","KillerESP","SpeedBoost","FastVault",
            "Reach","AntiBlind","NoFog","Fullbright","HitboxExpander",
            "AutoStruggle","AutoHealAll","ParryCircle","Crosshair","GeneratorESP","FakeLag","FakeLagV2"
        }
        for _, k in ipairs(vdKeys) do
            local b = vdToggleBtnRefs[k]
            if b then
                local on = VD[k]
                b.BackgroundColor3 = on and Color3.fromRGB(0,140,0) or Color3.fromRGB(45,45,45)
                b.Text = (on and "✓ " or "") .. (b:GetAttribute("label") or k)
            end
        end
    end)
    pcall(function()
        if freecamHotkeyBtn and freecamHotkey then freecamHotkeyBtn.Text = "Hotkey Freecam: " .. keyStr(freecamHotkey) end
        if keybindMenuHotkeyBtn and keybindMenuHotkey then keybindMenuHotkeyBtn.Text = "Hotkey List: " .. keyStr(keybindMenuHotkey) end
        if streamerModeHotkeyBtn and streamerModeHotkey then streamerModeHotkeyBtn.Text = "Hotkey: " .. keyStr(streamerModeHotkey) end
    end)
    pcall(function()
        if capturingTpPlayerBtn and tpPlayerHotkey then capturingTpPlayerBtn.Text = "Hotkey Player: " .. keyStr(tpPlayerHotkey) end
    end)
    pcall(function()
        if config.homeSlots then
            for key, slotData in pairs(config.homeSlots) do
                local idx = tonumber(key)
                if idx and slotData and #slotData == 6 then
                    homeSlots[idx] = CFrame.new(slotData[1], slotData[2], slotData[3])
                        * CFrame.Angles(slotData[4], slotData[5], slotData[6])
                    createHomeMarker(idx, homeSlots[idx])
                end
            end
        end
    end)

    local function applyToggle(cfgKey, btnName, stateGetter, toggleFn)
        pcall(function()
            if config[cfgKey] == true then
                if not stateGetter() then toggleFn() end
                local b = toggleBtnRefs[btnName]
                if b then
                    b.Text = btnName .. " ✓"
                    b.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
                end
            end
        end)
    end

    applyToggle("fly",        "Fly",         function() return flyEnabled end,          toggleFly)
    applyToggle("flyTool",    "Fly Tool",    function() return flyToolEnabled end,      toggleFlyTool)
    applyToggle("tptool",     "TP Tool",     function() return tpToolEnabled end,       toggleTPTool)
    applyToggle("infjump",    "Inf Jump",    function() return infiniteJumpEnabled end, toggleInfiniteJump)
    applyToggle("goodmode",   "Goodmode",    function() return goodmodeEnabled end,     toggleGoodmode)
    applyToggle("spectate",   "Spectate",    function() return spectateEnabled end,     toggleSpectate)
    applyToggle("noclip",     "Noclip",      function() return noclipEnabled end,       toggleNoclip)
    applyToggle("noclipTool", "Noclip Tool", function() return noclipToolEnabled end,   toggleNoclipTool)
    applyToggle("spin",       "Spin",        function() return spinEnabled end,         toggleSpin)
    applyToggle("headless",   "Headless",    function() return headlessEnabled end,     toggleHeadless)
    applyToggle("jerk",       "Jerk",        function() return jerkEnabled end,         toggleJerk)
    applyToggle("freecam",    "Freecam",     function() return freecamEnabled end,      toggleFreecam)

    pcall(function()
        if config.espMode and config.espMode > 0 then
            while espMode ~= config.espMode do toggleESP() end
            if espMenuBtn then
                if espMode == 1 then
                    espMenuBtn.Text = "ESP Menu ✓"
                    espMenuBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 50)
                elseif espMode == 2 then
                    espMenuBtn.Text = "ESP Menu ✓✓"
                    espMenuBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
                end
            end
        end
    end)

    if playerInfoLabel then
        playerInfoLabel.Text = "✅ Config Loaded!"
        task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end
end

end

-- ===== 31_VD STATE.lua =====
do
vdMenuGui = nil
vdMenuOpen = false

-- VD Feature State
VD = {

    WindowPalletESP = false,
    GeneratorESP = false,
    GeneratorText = false,
    KillerESP = false,
    SpeedBoost = false,
    SpeedBoostVal = 24,
    FastVault = false,
    FastVaultSpeed = 4.0,
    AutoStruggle = false,
    AutoHealAll = false,
    Crosshair = false,
    CrosshairShape = 1, -- 1: Dot, 2: Plus, 3: Circle
    Reach = false,
    ReachVal = 15,
    AntiBlind = false,
    NoFog = false,
    Fullbright = false,
    HitboxExpander = false,
    HitboxVal = 5,
    AutoSkillCheck = false,
    AutoParry = false,
    ParryCircle = false,
    ParryRange = 10,
    FakeLag = false,
    FakeLagV2 = false,
    FakeLagV2Speed = 30,
    KillerJump = false,
    KillerDance = false,
}

vdSpeedHotkey = nil
vdStruggleHotkey = nil
vdFastVaultHotkey = nil
moonwalkSpamHotkey = nil
moonwalkSpamEnabled = false
moonwalkSpamConn = nil
vdFakeLagHotkey = nil
fakeLagConn = nil
fakeLagFrozenCFrame = nil
vdFakeLagV2Hotkey = nil
fakeLagV2Conn = nil
fakeLagV2RenderConn = nil
fakeLagV2Part = nil
fakeLagV2OriginalCamType = Enum.CameraType.Custom
fakeLagV2OriginalCamSubject = nil
fakeLagV2FrozenCFrame = nil
vdKillerJumpHotkey = nil
vdKillerDanceHotkey = nil
killerDanceConn = nil
killerDanceAnimTrack = nil
killerJumpConn = nil

end

-- ===== 32_EMOTE HOTKEYS.lua =====
do
vdEmote1Hotkey = nil
vdEmote2Hotkey = nil
vdEmote3Hotkey = nil
vdEmote4Hotkey = nil

isCapturingVdHotkey = false
capturingVdHotkeyBtn = nil
capturingVdHotkeyTarget = nil


vdKillerHighlights = {}
vdWindowPalletHighlights = {}

vdSpeedConn = nil
vdVaultConn = nil
vdStruggleConn = nil
vdCrosshairGui = nil
vdReachConn = nil
vdAntiBlindConn = nil
vdNoFogConn = nil
vdHitboxConn = nil
vdSkillCheckConn = nil
vdParryConn = nil
vdParryCircleObj = nil
vdGeneratorESPConn = nil

end

-- ===== 33_FAKE LAG.lua =====
do
local function vdApplyFakeLag(state)
    -- Hentikan koneksi lama
    if fakeLagConn then fakeLagConn:Disconnect() fakeLagConn = nil end

    if state then
        -- Simpan posisi avatar saat ini sebagai "ghost freeze"
        local char = lp.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            fakeLagFrozenCFrame = hrp.CFrame
        end

        -- Setiap frame: paksa HRP kembali ke posisi frozen (di client)
        -- Ini membuat server melihat avatar tidak bergerak
        fakeLagConn = RunService.Heartbeat:Connect(function()
            if not VD.FakeLag then
                if fakeLagConn then fakeLagConn:Disconnect() fakeLagConn = nil end
                return
            end
            local c = lp.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if r and fakeLagFrozenCFrame then
                -- Kirim update posisi lama ke server (network replication paksa)
                r.CFrame = fakeLagFrozenCFrame
            end
        end)

        -- Notif
        if playerInfoLabel then
            playerInfoLabel.Text = "⚡ Fake Lag: ON"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    else
        -- Saat dimatikan: lepaskan posisi, avatar bisa gerak lagi
        fakeLagFrozenCFrame = nil
        if playerInfoLabel then
            playerInfoLabel.Text = "⚡ Fake Lag: OFF"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
end

end

-- ===== 34_FAKE LAG V2 (BLINK).lua =====
do
local function vdApplyFakeLagV2(state)
    local cam = workspace.CurrentCamera
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    
    if state then
        if not hrp then return end
        fakeLagV2FrozenCFrame = hrp.CFrame
        
        -- Setup Freecam
        fakeLagV2OriginalCamType = cam.CameraType
        fakeLagV2OriginalCamSubject = cam.CameraSubject
        
        fakeLagV2Part = Instance.new("Part")
        fakeLagV2Part.Anchored = true
        fakeLagV2Part.CanCollide = false
        fakeLagV2Part.Transparency = 1
        fakeLagV2Part.Size = Vector3.new(1,1,1)
        fakeLagV2Part.CFrame = cam.CFrame
        fakeLagV2Part.Parent = workspace
        
        cam.CameraType = Enum.CameraType.Scriptable
        
        local cCFrame = cam.CFrame
        local xAngle, yAngle, zAngle = cCFrame:ToEulerAnglesYXZ()
        local vel = Vector3.new(0,0,0)
        
        -- Loop Freecam
        fakeLagV2RenderConn = RunService.RenderStepped:Connect(function(dt)
            if not VD.FakeLagV2 then return end
            if GuiService.MenuIsOpen then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            else
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                local delta = UserInputService:GetMouseDelta()
                yAngle = yAngle - delta.X * 0.005
                xAngle = math.clamp(xAngle - delta.Y * 0.005, -math.pi/2 + 0.01, math.pi/2 - 0.01)
            end
            
            local rotation = CFrame.Angles(0, yAngle, 0) * CFrame.Angles(xAngle, 0, 0)
            local dir = Vector3.new(0,0,0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + rotation.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - rotation.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - rotation.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + rotation.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
            
            local target = dir.Magnitude > 0 and dir.Unit * VD.FakeLagV2Speed or Vector3.new(0,0,0)
            vel = vel:Lerp(target, math.min(1, dt * 8))
            
            local moveVector = vel * dt
            
            -- RAYCAST COLLISION (ANTI TEMBUS TEMBOK)
            local rayParams = RaycastParams.new()
            rayParams.FilterDescendantsInstances = {fakeLagV2Part, lp.Character}
            rayParams.FilterType = Enum.RaycastFilterType.Exclude
            -- Lakukan raycast dari posisi saat ini sejauh moveVector
            local hit = workspace:Raycast(cCFrame.Position, moveVector, rayParams)
            
            if hit then
                -- Jika menabrak, pindah hanya sampai titik tabrakan (dengan sedikit offset agar tidak nyangkut)
                local safeDistance = math.max(0, (hit.Position - cCFrame.Position).Magnitude - 0.5)
                cCFrame = cCFrame + (moveVector.Unit * safeDistance)
                vel = Vector3.new(0,0,0) -- Stop velocity saat nabrak
            else
                cCFrame = cCFrame + moveVector
            end

            if fakeLagV2Part then
                fakeLagV2Part.CFrame = CFrame.new(cCFrame.Position) * rotation
                cam.CFrame = fakeLagV2Part.CFrame
            end
        end)
        
        -- Loop Freeze Player Position (Like Fake Lag V1)
        fakeLagV2Conn = RunService.Heartbeat:Connect(function()
            if not VD.FakeLagV2 then return end
            local c = lp.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if r and fakeLagV2FrozenCFrame then
                r.CFrame = fakeLagV2FrozenCFrame
            end
        end)
        
        if playerInfoLabel then
            playerInfoLabel.Text = "⚡ Fake Lag V2 (Blink): ON"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    else
        -- Clean up loops
        if fakeLagV2Conn then fakeLagV2Conn:Disconnect() fakeLagV2Conn = nil end
        if fakeLagV2RenderConn then fakeLagV2RenderConn:Disconnect() fakeLagV2RenderConn = nil end
        
        -- Teleport character to ground properly (Tidak spawn di atas)
        if hrp and fakeLagV2Part then
            local rx, ry, rz = fakeLagV2Part.CFrame:ToEulerAnglesYXZ()
            local startPos = fakeLagV2Part.CFrame.Position
            
            -- Downward Raycast untuk mencari lantai
            local downRayParams = RaycastParams.new()
            downRayParams.FilterDescendantsInstances = {lp.Character, fakeLagV2Part}
            downRayParams.FilterType = Enum.RaycastFilterType.Exclude
            local groundHit = workspace:Raycast(startPos, Vector3.new(0, -500, 0), downRayParams)
            
            local finalPos = startPos
            if groundHit then
                local hipHeight = 2
                if char and char:FindFirstChild("Humanoid") then
                    hipHeight = char.Humanoid.HipHeight > 0 and char.Humanoid.HipHeight or 2
                end
                -- Set posisi di atas lantai yang di-hit
                finalPos = groundHit.Position + Vector3.new(0, hipHeight + (hrp.Size.Y/2), 0)
            end
            
            hrp.CFrame = CFrame.new(finalPos) * CFrame.Angles(0, ry, 0)
        end
        
        -- Clean up Freecam
        if fakeLagV2Part then fakeLagV2Part:Destroy() fakeLagV2Part = nil end
        
        cam.CameraType = fakeLagV2OriginalCamType or Enum.CameraType.Custom
        if fakeLagV2OriginalCamSubject then
            cam.CameraSubject = fakeLagV2OriginalCamSubject
        elseif char and char:FindFirstChild("Humanoid") then
            cam.CameraSubject = char.Humanoid
        end
        
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        fakeLagV2FrozenCFrame = nil
        
        if playerInfoLabel then
            playerInfoLabel.Text = "⚡ Fake Lag V2: OFF (Teleported!)"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
end


end

-- ===== 35_EMOTE VD.lua =====
do
-- Debounce flag agar emote hanya terpicu SEKALI per tombol tekan (tidak looping)
local vdEmoteBusy = false

local function vdPlayEmote(emoteNum)
    -- Cegah double-fire / looping
    if vdEmoteBusy then return end
    vdEmoteBusy = true

    -- Emote di Violence District: tekan F untuk buka emote menu, lalu tekan angka emote
    local emoteKeys = {
        [1] = Enum.KeyCode.One,
        [2] = Enum.KeyCode.Two,
        [3] = Enum.KeyCode.Three,
        [4] = Enum.KeyCode.Four,
    }
    local numKey = emoteKeys[emoteNum]
    if not numKey then vdEmoteBusy = false return end

    task.spawn(function()
        pcall(function()
            local vim = game:GetService('VirtualInputManager')
            -- Langkah 1: Tahan F (JANGAN dilepas dulu)
            vim:SendKeyEvent(true, Enum.KeyCode.F, false, game)
            -- Langkah 2: Tunggu emote wheel terbuka (~0.25s)
            task.wait(0.25)
            -- Langkah 3: Tekan angka emote SAAT F masih ditahan
            vim:SendKeyEvent(true,  numKey, false, game)
            task.wait(0.1)
            -- Langkah 4: Lepas angka
            vim:SendKeyEvent(false, numKey, false, game)
            task.wait(0.05)
            -- Langkah 5: Baru lepas F
            vim:SendKeyEvent(false, Enum.KeyCode.F, false, game)
        end)
        -- Cooldown sebelum emote boleh dipanggil lagi
        task.wait(0.7)
        vdEmoteBusy = false
    end)

    if playerInfoLabel then
        playerInfoLabel.Text = "🎭 Emote " .. emoteNum .. " dipanggil!"
        task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end
end


end

-- ===== 36_KILLER JUMP (SPASI).lua =====
do
-- Fungsi ini membuat karakter melompat tinggi menggunakan BodyVelocity
-- sehingga terlihat oleh semua player di server (server-side physics).
local killerJumpCooldown = false

local function vdKillerJump()
    if killerJumpCooldown then return end
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if not hrp or not hum then return end

    killerJumpCooldown = true

    -- Paksa humanoid state ke Jumping agar animasi lompat muncul
    pcall(function()
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end)

    -- Pakai BodyVelocity untuk dorongan ke atas yang terlihat di server
    local bv = Instance.new("BodyVelocity")
    bv.Velocity = Vector3.new(hrp.Velocity.X, 90, hrp.Velocity.Z)
    bv.MaxForce = Vector3.new(0, math.huge, 0)
    bv.P = 1e5
    bv.Parent = hrp

    task.delay(0.18, function()
        if bv and bv.Parent then bv:Destroy() end
    end)

    if playerInfoLabel then
        playerInfoLabel.Text = "🦘 Killer Jump!"
        task.delay(1.5, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end

    task.delay(0.6, function() killerJumpCooldown = false end)
end

-- Auto-trigger Killer Jump saat tekan Spasi (jika fitur aktif)
killerJumpConn = UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if VD.KillerJump and input.KeyCode == Enum.KeyCode.Space then
        vdKillerJump()
    end
    if vdKillerJumpHotkey and input.KeyCode == vdKillerJumpHotkey then
        VD.KillerJump = not VD.KillerJump
        local b = vdToggleBtnRefs["KillerJump"]
        if b then
            b.Text = (VD.KillerJump and "✓ " or "") .. "Killer Jump (Spasi)"
            b.BackgroundColor3 = VD.KillerJump and Color3.fromRGB(0,140,0) or Color3.fromRGB(45,45,45)
        end
        if playerInfoLabel then
            playerInfoLabel.Text = "Killer Jump: " .. (VD.KillerJump and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
    if vdKillerDanceHotkey and input.KeyCode == vdKillerDanceHotkey then
        VD.KillerDance = not VD.KillerDance
        vdToggleKillerDance()
        local b = vdToggleBtnRefs["KillerDance"]
        if b then
            b.Text = (VD.KillerDance and "✓ " or "") .. "Killer Dance (Joget)"
            b.BackgroundColor3 = VD.KillerDance and Color3.fromRGB(0,140,0) or Color3.fromRGB(45,45,45)
        end
        if playerInfoLabel then
            playerInfoLabel.Text = "Killer Dance: " .. (VD.KillerDance and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
end)

end

-- ===== 37_KILLER DANCE - ANIMASI JOGET.lua =====
do
-- Menggunakan AnimationTrack via Humanoid Animator agar
-- animasi joget terlihat ke semua pemain di server (replicated).
-- Daftar Animation ID joget/dance yang tersedia di Roblox:
local killerDanceAnimIds = {
    "rbxassetid://507770818",  -- Tilt (creepy sway)
    "rbxassetid://507776879",  -- Shrug
    "rbxassetid://507777813",  -- Laughing
    "rbxassetid://507783254",  -- Dance 1
    "rbxassetid://507785072",  -- Dance 2
    "rbxassetid://507788613",  -- Dance 3
    "rbxassetid://507791547",  -- Wave
}
local killerDanceIndex = 1

function vdToggleKillerDance()
    -- Stop animasi yang sedang berjalan dulu
    if killerDanceAnimTrack then
        pcall(function() killerDanceAnimTrack:Stop() end)
        killerDanceAnimTrack = nil
    end
    if killerDanceConn then
        killerDanceConn:Disconnect()
        killerDanceConn = nil
    end

    if not VD.KillerDance then return end

    local char = lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = hum
    end

    local anim = Instance.new("Animation")
    anim.AnimationId = killerDanceAnimIds[killerDanceIndex]

    local ok, track = pcall(function()
        return animator:LoadAnimation(anim)
    end)
    if not ok or not track then return end

    track.Priority = Enum.AnimationPriority.Action
    track.Looped = true
    track:Play()
    killerDanceAnimTrack = track

    -- Pastikan animasi tetap jalan saat karakter bergerak
    killerDanceConn = RunService.Heartbeat:Connect(function()
        if not VD.KillerDance then
            if killerDanceAnimTrack then
                pcall(function() killerDanceAnimTrack:Stop() end)
                killerDanceAnimTrack = nil
            end
            killerDanceConn:Disconnect()
            killerDanceConn = nil
            return
        end
        -- Jika track berhenti sendiri (end of loop), play lagi
        if killerDanceAnimTrack and not killerDanceAnimTrack.IsPlaying then
            pcall(function() killerDanceAnimTrack:Play() end)
        end
    end)

    if playerInfoLabel then
        playerInfoLabel.Text = "💃 Killer Dance ON! (Anim " .. killerDanceIndex .. ")"
        task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end
end

local vdGeneratorHighlights = {}
local vdGeneratorTexts = {}
-- Data map: objek generator -> label teks
local vdGeneratorLabelMap = {}
vdGeneratorESPConn = nil

-- Helper: cari nilai progress generator dari semua descendant numerik
local function getGeneratorProgress(obj)
    local best = nil
    local bestScore = -1
    pcall(function()
        for _, v in ipairs(obj:GetDescendants()) do
            if v:IsA("NumberValue") or v:IsA("IntValue") or v:IsA("IntConstrainedValue") or v:IsA("NumberRange") then
                local vn = v.Name:lower()
                local score = 0
                if vn:find("progress") then score = 10
                elseif vn:find("percent") then score = 9
                elseif vn:find("perc") then score = 8
                elseif vn:find("prog") then score = 7
                elseif vn:find("repair") then score = 6
                elseif vn:find("charge") then score = 5
                elseif vn:find("complete") then score = 4
                elseif vn:find("val") then score = 2
                elseif vn:find("amount") then score = 1
                end
                if score > bestScore then
                    local val = v.Value
                    -- Normalise: jika 0-1, kali 100
                    if val >= 0 then
                        best = val
                        bestScore = score
                    end
                end
            end
        end
    end)
    if best == nil then return nil end
    -- Normalise ke 0-100
    if best <= 1.0 and best >= 0 then best = best * 100 end
    return math.clamp(math.floor(best + 0.5), 0, 100)
end

local function vdRefreshGeneratorESP()
    for _, h in pairs(vdGeneratorHighlights) do pcall(function() h:Destroy() end) end
    for _, t in pairs(vdGeneratorTexts) do pcall(function() t:Destroy() end) end
    vdGeneratorHighlights = {}
    vdGeneratorTexts = {}
    vdGeneratorLabelMap = {}
    
    if type(vdGeneratorESPConn) == "thread" then task.cancel(vdGeneratorESPConn) elseif vdGeneratorESPConn then vdGeneratorESPConn:Disconnect() end
    vdGeneratorESPConn = nil
    if not VD.GeneratorESP then return end

    local trackedObjs = setmetatable({}, {__mode = "k"})

    vdGeneratorESPConn = task.spawn(function()
        while VD.GeneratorESP do
            pcall(function()
                for i = #vdGeneratorHighlights, 1, -1 do
                    local h = vdGeneratorHighlights[i]
                    if not h or not h.Parent then table.remove(vdGeneratorHighlights, i) end
                end
                
                local descendants = workspace:GetDescendants()
                for i, obj in ipairs(descendants) do
                    if not VD.GeneratorESP then break end
                    if i % 500 == 0 then task.wait() end
                    
                    if trackedObjs[obj] then continue end
                    if not obj:IsA("Model") then continue end
                    local n = obj.Name:lower()
                    if n:find("generator") or n == "gen" or n:match("^gen%d") or n:find("generat")
                        or n:find("mesin") or n:find("electric") or n:find("engine")
                        or n:find("obj_gen") or n:find("bp_gen") or n:find("generateur")
                    then
                        trackedObjs[obj] = true
                        local h = Instance.new("Highlight")
                        h.OutlineColor = Color3.fromRGB(255, 100, 0)
                        h.FillColor = Color3.fromRGB(255, 150, 0)
                        h.FillTransparency = 0.5
                        h.Adornee = obj
                        h.Parent = obj
                        table.insert(vdGeneratorHighlights, h)
                    end
                end
            end)
            task.wait(3)
        end
    end)
end

local vdKillerESPConn = nil
local function vdRefreshKillerESP()
    for _, h in pairs(vdKillerHighlights) do pcall(function() h:Destroy() end) end
    vdKillerHighlights = {}
    if type(vdKillerESPConn) == "thread" then task.cancel(vdKillerESPConn) elseif vdKillerESPConn then vdKillerESPConn:Disconnect() end
    vdKillerESPConn = nil
    
    if not VD.KillerESP then return end
    
    vdKillerESPConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            for i = #vdKillerHighlights, 1, -1 do
                local h = vdKillerHighlights[i]
                if not h or not h.Parent then table.remove(vdKillerHighlights, i) end
            end
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= lp and isEnemy(plr) then
                    local char = plr.Character
                    if char and not char:FindFirstChild("VDKillerHighlight") then
                        local h = Instance.new('Highlight')
                        h.Name = "VDKillerHighlight"
                        h.OutlineColor = Color3.fromRGB(220, 0, 0)
                        h.FillColor = Color3.fromRGB(150, 0, 0)
                        h.FillTransparency = 0.55
                        h.Adornee = char
                        h.Parent = char
                        table.insert(vdKillerHighlights, h)
                    end
                end
            end
        end)
    end)
end

local function vdRefreshWindowPalletESP()
    for _, h in pairs(vdWindowPalletHighlights) do pcall(function() h:Destroy() end) end
    vdWindowPalletHighlights = {}
    if type(vdWindowPalletESPConn) == "thread" then task.cancel(vdWindowPalletESPConn) elseif vdWindowPalletESPConn then vdWindowPalletESPConn:Disconnect() end
    vdWindowPalletESPConn = nil
    if not VD.WindowPalletESP then return end

    local trackedObjs = setmetatable({}, {__mode = "k"})

    vdWindowPalletESPConn = task.spawn(function()
        while VD.WindowPalletESP do
            pcall(function()
                for i = #vdWindowPalletHighlights, 1, -1 do
                    local h = vdWindowPalletHighlights[i]
                    if not h or not h.Parent then table.remove(vdWindowPalletHighlights, i) end
                end
                
                local descendants = workspace:GetDescendants()
                for i, obj in ipairs(descendants) do
                    if not VD.WindowPalletESP then break end
                    if i % 500 == 0 then task.wait() end
                    
                    if trackedObjs[obj] then continue end
                    local n = obj.Name:lower()
                    local isPallet = n:find("pallet")
                    local isWindow = n:find("window") or n:find("vault") or n == "win"
                    
                    if (isPallet or isWindow) and (obj:IsA("Model") or obj:IsA("BasePart")) then
                        trackedObjs[obj] = true
                        local h = Instance.new("Highlight")
                        h.OutlineColor = Color3.fromRGB(255, 255, 0) -- Kuning (seperti perks)
                        h.FillColor = Color3.fromRGB(255, 255, 0)
                        h.FillTransparency = 0.75
                        h.OutlineTransparency = 0
                        h.Adornee = obj
                        h.Parent = obj
                        table.insert(vdWindowPalletHighlights, h)
                    end
                end
            end)
            task.wait(3)
        end
    end)
end

end

-- ===== 38_NEW VD FEATURES.lua =====
do
local function vdApplyReach()
    if type(vdReachConn) == "thread" then task.cancel(vdReachConn) elseif vdReachConn then vdReachConn:Disconnect() end
    vdReachConn = nil
    if not VD.Reach then return end
    
    vdReachConn = task.spawn(function()
        while VD.Reach do
            pcall(function()
                local descendants = workspace:GetDescendants()
                for i, obj in ipairs(descendants) do
                    if not VD.Reach then break end
                    if i % 500 == 0 then task.wait() end
                    if obj:IsA('ProximityPrompt') then
                        obj.MaxActivationDistance = VD.ReachVal
                    end
                end
            end)
            task.wait(2)
        end
    end)
end

local function vdApplyAntiBlind()
    if vdAntiBlindConn then vdAntiBlindConn:Disconnect() vdAntiBlindConn = nil end
    if not VD.AntiBlind then return end
    vdAntiBlindConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            for _, v in pairs(game.Lighting:GetChildren()) do
                if v:IsA('ColorCorrectionEffect') or v:IsA('BlurEffect') then
                    v.Enabled = false
                end
            end
        end)
    end)
end

local function vdApplyNoFog()
    if vdNoFogConn then vdNoFogConn:Disconnect() vdNoFogConn = nil end
    if not VD.NoFog then return end
    
    vdNoFogConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            game.Lighting.FogEnd = 1000000
            game.Lighting.FogStart = 1000000
            for _, v in pairs(game.Lighting:GetDescendants()) do
                if v:IsA('Atmosphere') then
                    v.Density = 0
                end
            end
        end)
    end)
end

local function vdApplyFullbright()
    if not VD.Fullbright then
        game.Lighting.Ambient = Color3.fromRGB(127, 127, 127)
        game.Lighting.Brightness = 1
        return
    end
    game.Lighting.Ambient = Color3.new(1, 1, 1)
    game.Lighting.Brightness = 2
end

local function vdApplyHitboxExpander()
    if vdHitboxConn then vdHitboxConn:Disconnect() vdHitboxConn = nil end
    if not VD.HitboxExpander then
        -- Reset ukuran HRP semua player kembali ke default
        pcall(function()
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= lp and plr.Character then
                    local hrp = plr.Character:FindFirstChild('HumanoidRootPart')
                    if hrp then
                        hrp.Size = Vector3.new(2, 2, 1)
                        hrp.Transparency = 1
                    end
                end
            end
        end)
        return
    end
    vdHitboxConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= lp and plr.Character then
                    local hrp = plr.Character:FindFirstChild('HumanoidRootPart')
                    if hrp then
                        hrp.Size = Vector3.new(VD.HitboxVal, VD.HitboxVal, VD.HitboxVal)
                        hrp.Transparency = 0.8
                        hrp.CanCollide = false
                    end
                end
            end
        end)
    end)
end

end

-- ===== 39_PARRY CIRCLE (standalone, selalu update posisi).lua =====
do
local parryCirclePart = nil

local function vdApplyParryCircle()
    if vdParryConn then vdParryConn:Disconnect() vdParryConn = nil end
    if parryCirclePart then parryCirclePart:Destroy() parryCirclePart = nil end

    if not VD.ParryCircle then return end

    parryCirclePart = Instance.new("Part")
    parryCirclePart.Shape = Enum.PartType.Cylinder
    parryCirclePart.Size = Vector3.new(0.2, VD.ParryRange * 2, VD.ParryRange * 2)
    parryCirclePart.Transparency = 0.6
    parryCirclePart.Color = Color3.fromRGB(255, 50, 50)
    parryCirclePart.Material = Enum.Material.Neon
    parryCirclePart.CanCollide = false
    parryCirclePart.Anchored = true
    parryCirclePart.CastShadow = false
    parryCirclePart.Parent = workspace

    vdParryConn = RunService.Heartbeat:Connect(function()
        local char = lp.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp and parryCirclePart then
            parryCirclePart.CFrame = CFrame.new(hrp.Position - Vector3.new(0, 2.5, 0)) * CFrame.Angles(0, 0, math.rad(90))
            parryCirclePart.Size = Vector3.new(0.2, VD.ParryRange * 2, VD.ParryRange * 2)
        end
    end)
end

-- dummy agar tidak error saat dipanggil di loadConfig
local function vdApplyAutoParry() end
local function vdApplyAutoSkillCheck() end

end

-- ===== 40_SPEED BOOST.lua =====
do
local function vdApplySpeed()
    if vdSpeedConn then vdSpeedConn:Disconnect() vdSpeedConn = nil end
    if not VD.SpeedBoost then
        local char = lp.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if hum then hum.WalkSpeed = 16 end
        return
    end
    vdSpeedConn = RunService.Heartbeat:Connect(function()
        local char = lp.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if not hum or hum.Health <= 0 then return end
        
        local ws = hum.WalkSpeed
        local target = math.clamp(VD.SpeedBoostVal, 16, 100)
        
        -- Selama WalkSpeed tidak 0 (tidak sedang di-freeze/stun), paksakan ke target speed
        if ws > 0 and ws ~= target then
            hum.WalkSpeed = target
        end
    end)
end

end

-- ===== 41_FAST VAULT (ANIMATION SPEEDUP).lua =====
do
local function vdApplyFastVault()
    if vdVaultConn then vdVaultConn:Disconnect() vdVaultConn = nil end
    if not VD.FastVault then return end
    
    local function hookAnimations(char)
        local hum = char:WaitForChild("Humanoid", 5)
        local animator = hum and hum:WaitForChild("Animator", 5)
        if animator then
            vdVaultConn = animator.AnimationPlayed:Connect(function(track)
                local id = track.Animation and string.lower(track.Animation.AnimationId) or ""
                local name = string.lower(track.Name or "")
                if name:find("vault") or name:find("climb") or name:find("jump") or 
                   id:find("vault") or id:find("climb") or id:find("jump") then
                    task.wait(0.05)
                    track:AdjustSpeed(VD.FastVaultSpeed)
                end
            end)
        end
    end
    
    if lp.Character then hookAnimations(lp.Character) end
    lp.CharacterAdded:Connect(hookAnimations)
end

end

-- ===== 42_AUTO STRUGGLE.lua =====
do
local vdAutoHealAllConn = nil
local function vdApplyAutoHealAll()
    if vdAutoHealAllConn then vdAutoHealAllConn:Disconnect() vdAutoHealAllConn = nil end
    if not VD.AutoHealAll then return end

    -- Path remote dari remote spy: ReplicatedStorage > Remotes > Healing > HealEvent
    local rs = game:GetService("ReplicatedStorage")
    local healRemote = rs:FindFirstChild("Remotes")
        and rs.Remotes:FindFirstChild("Healing")
        and rs.Remotes.Healing:FindFirstChild("HealEvent")

    if not healRemote or not healRemote:IsA("RemoteEvent") then return end

    local lastHealTime = 0
    local HEAL_INTERVAL = 1 -- detik antar heal (throttle agar tidak spam)

    vdAutoHealAllConn = RunService.Heartbeat:Connect(function()
        local now = tick()
        if now - lastHealTime < HEAL_INTERVAL then return end
        lastHealTime = now

        pcall(function()
            for _, p in pairs(Players:GetPlayers()) do
                local char = p.Character
                if char then
                    local hum = char:FindFirstChild("Humanoid")
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    -- Kirim HumanoidRootPart + false, sesuai hasil remote spy
                    if hum and hrp and hum.Health < hum.MaxHealth then
                        healRemote:FireServer(hrp, false)
                    end
                end
            end
        end)
    end)
end

local function vdApplyAutoStruggle()
    if vdStruggleConn then vdStruggleConn:Disconnect() vdStruggleConn = nil end
    if not VD.AutoStruggle then
        pcall(function()
            local vim = game:GetService('VirtualInputManager')
            vim:SendKeyEvent(false, Enum.KeyCode.W, false, game)
            vim:SendKeyEvent(false, Enum.KeyCode.A, false, game)
            vim:SendKeyEvent(false, Enum.KeyCode.S, false, game)
            vim:SendKeyEvent(false, Enum.KeyCode.D, false, game)
        end)
        return
    end
    
    local keys = {Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D}
    local idx = 1
    
    vdStruggleConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            local vim = game:GetService('VirtualInputManager')
            -- Lepas semua key WASD sebelumnya
            for _, k in ipairs(keys) do
                vim:SendKeyEvent(false, k, false, game)
            end
            
            -- Tekan key secara bergantian dengan sangat cepat
            vim:SendKeyEvent(true, keys[idx], false, game)
            
            idx = idx + 1
            if idx > 4 then idx = 1 end
        end)
    end)
end

end

-- ===== 43_CROSSHAIR.lua =====
do
local function vdUpdateCrosshairTheme(accentColor)
    if not vdCrosshairGui then return end
    local f = vdCrosshairGui:FindFirstChild("CrosshairFrame")
    if f then
        for _, p in pairs(f:GetChildren()) do
            if p:IsA("Frame") then p.BackgroundColor3 = accentColor end
        end
    end
end
table.insert(themeCallbacks, vdUpdateCrosshairTheme)

local function vdRefreshCrosshair()
    if vdCrosshairGui then vdCrosshairGui:Destroy() vdCrosshairGui = nil end
    if not VD.Crosshair then return end
    
    vdCrosshairGui = Instance.new("ScreenGui")
    vdCrosshairGui.Name = "VdCrosshair"
    vdCrosshairGui.ResetOnSpawn = false
    vdCrosshairGui.IgnoreGuiInset = true
    vdCrosshairGui.DisplayOrder = 2147483647
    vdCrosshairGui.Parent = guiParent
    
    local cFrame = Instance.new("Frame")
    cFrame.Name = "CrosshairFrame"
    cFrame.Size = UDim2.new(0, 30, 0, 30)
    cFrame.Position = UDim2.new(0.5, -15, 0.5, -15)
    cFrame.BackgroundTransparency = 1
    cFrame.Parent = vdCrosshairGui
    
    local ac = getAccentColor()
    
    if VD.CrosshairShape == 1 then
        -- Dot
        local d = Instance.new("Frame")
        d.Size = UDim2.new(0, 6, 0, 6)
        d.Position = UDim2.new(0.5, -3, 0.5, -3)
        d.BackgroundColor3 = ac
        d.BorderSizePixel = 0
        d.Parent = cFrame
        Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
    elseif VD.CrosshairShape == 2 then
        -- Plus
        local d1 = Instance.new("Frame")
        d1.Size = UDim2.new(0, 16, 0, 2)
        d1.Position = UDim2.new(0.5, -8, 0.5, -1)
        d1.BackgroundColor3 = ac
        d1.BorderSizePixel = 0
        d1.Parent = cFrame
        local d2 = Instance.new("Frame")
        d2.Size = UDim2.new(0, 2, 0, 16)
        d2.Position = UDim2.new(0.5, -1, 0.5, -8)
        d2.BackgroundColor3 = ac
        d2.BorderSizePixel = 0
        d2.Parent = cFrame
    elseif VD.CrosshairShape == 3 then
        -- Circle
        local d = Instance.new("Frame")
        d.Size = UDim2.new(0, 14, 0, 14)
        d.Position = UDim2.new(0.5, -7, 0.5, -7)
        d.BackgroundColor3 = ac
        d.BackgroundTransparency = 0.5
        d.BorderSizePixel = 2
        d.BorderColor3 = ac
        d.Parent = cFrame
        Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
    elseif VD.CrosshairShape == 4 then
        -- X
        local d1 = Instance.new("Frame")
        d1.Size = UDim2.new(0, 16, 0, 2)
        d1.Position = UDim2.new(0.5, -8, 0.5, -1)
        d1.BackgroundColor3 = ac
        d1.BorderSizePixel = 0
        d1.Rotation = 45
        d1.Parent = cFrame
        local d2 = Instance.new("Frame")
        d2.Size = UDim2.new(0, 16, 0, 2)
        d2.Position = UDim2.new(0.5, -8, 0.5, -1)
        d2.BackgroundColor3 = ac
        d2.BorderSizePixel = 0
        d2.Rotation = -45
        d2.Parent = cFrame
    elseif VD.CrosshairShape == 5 then
        -- Square
        local d = Instance.new("Frame")
        d.Size = UDim2.new(0, 12, 0, 12)
        d.Position = UDim2.new(0.5, -6, 0.5, -6)
        d.BackgroundColor3 = ac
        d.BackgroundTransparency = 0.5
        d.BorderSizePixel = 2
        d.BorderColor3 = ac
        d.Parent = cFrame
    end
end

end

-- ===== 44_VD UI 3 POPUP.lua =====
do

end

-- ===== 45_KEYBIND LIST MENU (F1).lua =====
do
-- Stub v2 compat

end

-- ===== 46_EXECUTOR MENU POPUP.lua =====
do
executorMenuGui = nil
executorMenuOpen = false

end

-- ===== 47_SAVED SCRIPTS MANAGER UI.lua =====
do
savedScriptsGui = nil
local function openSavedScriptsUI(mainInput, statusFn)
    if savedScriptsGui and savedScriptsGui.Parent then
        savedScriptsGui:Destroy()
        savedScriptsGui = nil
    end
    
    local sg = Instance.new("ScreenGui")
    sg.Name = "SavedScriptsPopup"
    sg.ResetOnSpawn = false
    sg.DisplayOrder = 1000001
    sg.Parent = guiParent
    savedScriptsGui = sg

    local pop = Instance.new("Frame")
    pop.Size = UDim2.new(0, 320, 0, 420)
    pop.Position = UDim2.new(0.5, 300, 0.5, -210)
    pop.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    pop.BorderSizePixel = 0
    pop.Parent = sg
    Instance.new("UICorner", pop).CornerRadius = UDim.new(0, 12)

    local top = Instance.new("Frame")
    top.Size = UDim2.new(1, 0, 0, 40)
    top.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    top.Parent = pop
    Instance.new("UICorner", top).CornerRadius = UDim.new(0, 12)
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -40, 1, 0)
    title.Position = UDim2.new(0, 12, 0, 0)
    title.Text = "📁 My Saved Scripts"
    title.TextColor3 = Color3.fromRGB(255, 20, 147)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.BackgroundTransparency = 1
    title.Parent = top

    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 26, 0, 26)
    close.Position = UDim2.new(1, -33, 0.5, -13)
    close.Text = "X"
    close.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    close.TextColor3 = Color3.fromRGB(255, 255, 255)
    close.Font = Enum.Font.GothamBold
    close.Parent = top
    Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)
    close.MouseButton1Click:Connect(function() sg:Destroy() end)

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -10, 1, -50)
    scroll.Position = UDim2.new(0, 5, 0, 45)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 4
    scroll.Parent = pop
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.Parent = scroll

    local function refresh()
        for _, c in pairs(scroll:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
        for i, data in ipairs(executorSavedScripts) do
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, -8, 0, 36)
            row.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            row.Parent = scroll
            Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

            local nLabel = Instance.new("TextLabel")
            nLabel.Size = UDim2.new(0.5, 0, 1, 0)
            nLabel.Position = UDim2.new(0, 8, 0, 0)
            nLabel.Text = data.name
            nLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            nLabel.Font = Enum.Font.Gotham
            nLabel.TextSize = 11
            nLabel.TextXAlignment = Enum.TextXAlignment.Left
            nLabel.BackgroundTransparency = 1
            nLabel.Parent = row

            local function mkBtn(t, x, col, cb)
                local b = Instance.new("TextButton")
                b.Size = UDim2.new(0.14, 0, 0.7, 0)
                b.Position = UDim2.new(x, 0, 0.15, 0)
                b.Text = t
                b.BackgroundColor3 = col
                b.TextColor3 = Color3.fromRGB(255, 255, 255)
                b.Font = Enum.Font.GothamBold
                b.TextSize = 8
                b.Parent = row
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
                b.MouseButton1Click:Connect(cb)
            end

            mkBtn("LOAD", 0.52, Color3.fromRGB(0, 100, 200), function()
                mainInput.Text = data.script
                statusFn("Loaded: " .. data.name, Color3.fromRGB(50, 255, 50))
            end)
            mkBtn("RUN", 0.68, Color3.fromRGB(0, 150, 50), function()
                local f, e = loadstring(data.script)
                if f then 
                    task.spawn(function() pcall(f) end)
                    statusFn("Running: " .. data.name, Color3.fromRGB(50, 255, 50)) 
                else 
                    statusFn("Sintaks Error!", Color3.fromRGB(255, 50, 50)) 
                end
            end)
            mkBtn("X", 0.84, Color3.fromRGB(150, 0, 0), function()
                table.remove(executorSavedScripts, i)
                saveExecutorScripts()
                refresh()
            end)
        end
        scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 10)
    end
    refresh()

    -- Dragging Logic
    local drag, dStart, dPos = false, nil, nil
    top.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = true dStart = inp.Position dPos = pop.Position
            inp.Changed:Connect(function() if inp.UserInputState == Enum.UserInputState.End then drag = false end end)
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if drag and inp.UserInputType == Enum.UserInputType.MouseMovement then
            local d = inp.Position - dStart
            pop.Position = UDim2.new(dPos.X.Scale, dPos.X.Offset + d.X, dPos.Y.Scale, dPos.Y.Offset + d.Y)
        end
    end)
end

end

-- ===== 48_EXECUTOR MENU POPUP.lua =====
do
-- Stub v2 compat

end

-- ===== 49_TP MENU POPUP.lua =====
do
-- Stub v2 compat

end

-- ===== 50_HOTKEY LISTENER.lua =====
do
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if isCapturingHotkey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            guiHotkey = input.KeyCode
            isCapturingHotkey = false
            if hotkeyDisplayBtn then
                hotkeyDisplayBtn.Text = "Hotkey: " .. tostring(guiHotkey):gsub("Enum%.KeyCode%.", "")
                hotkeyDisplayBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
            end
            config.guiHotkey = tostring(guiHotkey)
            pcall(saveConfig)
        end
        return
    end

    if isCapturingFreecamHotkey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            freecamHotkey = input.KeyCode
            isCapturingFreecamHotkey = false
            if freecamHotkeyBtn then
                freecamHotkeyBtn.Text = "Hotkey Freecam: " .. tostring(freecamHotkey):gsub("Enum%.KeyCode%.", "")
                freecamHotkeyBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                freecamHotkeyBtn = nil
            end
            config.freecamHotkey = tostring(freecamHotkey)
            pcall(saveConfig)
        end
        return
    end

    if isCapturingKeybindMenuHotkey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            keybindMenuHotkey = input.KeyCode
            isCapturingKeybindMenuHotkey = false
            if keybindMenuHotkeyBtn then
                keybindMenuHotkeyBtn.Text = "Hotkey List: " .. tostring(keybindMenuHotkey):gsub("Enum%.KeyCode%.", "")
                keybindMenuHotkeyBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                -- JANGAN nil-kan agar loadConfig bisa update teks tombol nanti
            end
            pcall(saveConfig)
        end
        return
    end

    if isCapturingStreamerModeHotkey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            streamerModeHotkey = input.KeyCode
            isCapturingStreamerModeHotkey = false
            if streamerModeHotkeyBtn then
                streamerModeHotkeyBtn.Text = "Hotkey: " .. tostring(streamerModeHotkey):gsub("Enum%.KeyCode%.", "")
                streamerModeHotkeyBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                -- JANGAN nil-kan agar loadConfig bisa update teks tombol nanti
            end
            pcall(saveConfig)
        end
        return
    end

    if isCapturingTpPlayerHotkey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            tpPlayerHotkey = input.KeyCode
            isCapturingTpPlayerHotkey = false
            if capturingTpPlayerBtn then
                capturingTpPlayerBtn.Text = "Hotkey Player: " .. tostring(tpPlayerHotkey):gsub("Enum%.KeyCode%.", "")
                capturingTpPlayerBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                capturingTpPlayerBtn = nil
            end
            config.tpPlayerHotkey = tostring(tpPlayerHotkey)
            pcall(saveConfig)
        end
        return
    end

    if isCapturingTpHotkey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            local key = input.KeyCode
            if     capturingTpHotkeyTarget == "tpHome1"  then tpHome1Hotkey  = key
            elseif capturingTpHotkeyTarget == "tpHome2"  then tpHome2Hotkey  = key
            elseif capturingTpHotkeyTarget == "tpHome3"  then tpHome3Hotkey  = key
            elseif capturingTpHotkeyTarget == "setHome1" then setHome1Hotkey = key
            elseif capturingTpHotkeyTarget == "setHome2" then setHome2Hotkey = key
            elseif capturingTpHotkeyTarget == "setHome3" then setHome3Hotkey = key
            elseif capturingTpHotkeyTarget == "toggleMarker" then toggleMarkerHotkey = key
            elseif capturingTpHotkeyTarget == "toggleTpEffect" then toggleTpEffectHotkey = key
            end
            isCapturingTpHotkey = false
            if capturingTpHotkeyBtn then
                capturingTpHotkeyBtn.Text = tostring(key):gsub("Enum%.KeyCode%.", "")
                capturingTpHotkeyBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                capturingTpHotkeyBtn = nil
            end
            capturingTpHotkeyTarget = nil
        end
        return
    end

    if isCapturingVdHotkey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            local key = input.KeyCode
            if capturingVdHotkeyTarget == "vdSpeed" then vdSpeedHotkey = key
            elseif capturingVdHotkeyTarget == "vdStruggle" then vdStruggleHotkey = key
            elseif capturingVdHotkeyTarget == "vdFastVault" then vdFastVaultHotkey = key
            elseif capturingVdHotkeyTarget == "moonwalkSpam" then moonwalkSpamHotkey = key
            elseif capturingVdHotkeyTarget == "vdFakeLag" then vdFakeLagHotkey = key
            elseif capturingVdHotkeyTarget == "vdFakeLagV2" then vdFakeLagV2Hotkey = key
            elseif capturingVdHotkeyTarget == "vdEmote1" then vdEmote1Hotkey = key
            elseif capturingVdHotkeyTarget == "vdEmote2" then vdEmote2Hotkey = key
            elseif capturingVdHotkeyTarget == "vdEmote3" then vdEmote3Hotkey = key
            elseif capturingVdHotkeyTarget == "vdEmote4" then vdEmote4Hotkey = key
            elseif capturingVdHotkeyTarget == "vdKillerJump" then vdKillerJumpHotkey = key
            elseif capturingVdHotkeyTarget == "vdKillerDance" then vdKillerDanceHotkey = key
            end
            isCapturingVdHotkey = false
            if capturingVdHotkeyBtn then
                capturingVdHotkeyBtn.Text = tostring(key):gsub("Enum%.KeyCode%.", "")
                capturingVdHotkeyBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                capturingVdHotkeyBtn = nil
            end
            capturingVdHotkeyTarget = nil
        end
        return
    end

    -- (Speed Boost hotkey ditangani di listener terpisah di bawah agar works in-game)
    if vdStruggleHotkey and input.KeyCode == vdStruggleHotkey then
        VD.AutoStruggle = not VD.AutoStruggle
        vdApplyAutoStruggle()
        if playerInfoLabel then
            playerInfoLabel.Text = "Auto Struggle: " .. (VD.AutoStruggle and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
    if vdFastVaultHotkey and input.KeyCode == vdFastVaultHotkey then
        VD.FastVault = not VD.FastVault
        vdApplyFastVault()
        if playerInfoLabel then
            playerInfoLabel.Text = "Fast Vault Anim: " .. (VD.FastVault and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
    -- Moonwalk hotkeys
    if moonwalkSpamHotkey and input.KeyCode == moonwalkSpamHotkey then
        local state = toggleMoonwalkSpam()
        VD["_MW_Spam"] = state
        local b = toggleBtnRefs["Moonwalk AD"]
        if b then
            b.Text = state and "Moonwalk AD ✓" or "Moonwalk AD"
            b.BackgroundColor3 = state and Color3.fromRGB(0,180,0) or Color3.fromRGB(45,45,45)
        end
        if playerInfoLabel then
            playerInfoLabel.Text = "Moonwalk Spam: " .. (state and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
    -- Fake Lag hotkey
    if vdFakeLagHotkey and input.KeyCode == vdFakeLagHotkey then
        VD.FakeLag = not VD.FakeLag
        vdApplyFakeLag(VD.FakeLag)
        local b = vdToggleBtnRefs["FakeLag"]
        if b then
            local lbl = b:GetAttribute("label") or "Fake Lag (Freeze Avatar)"
            b.Text = (VD.FakeLag and "✓ " or "") .. lbl
            b.BackgroundColor3 = VD.FakeLag and Color3.fromRGB(0, 140, 0) or Color3.fromRGB(45, 45, 45)
        end
    end
    -- Fake Lag V2 hotkey
    if vdFakeLagV2Hotkey and input.KeyCode == vdFakeLagV2Hotkey then
        VD.FakeLagV2 = not VD.FakeLagV2
        vdApplyFakeLagV2(VD.FakeLagV2)
        local b = vdToggleBtnRefs["FakeLagV2"]
        if b then
            local lbl = b:GetAttribute("label") or "Fake Lag V2 (Blink/Ghost)"
            b.Text = (VD.FakeLagV2 and "✓ " or "") .. lbl
            b.BackgroundColor3 = VD.FakeLagV2 and Color3.fromRGB(0, 140, 0) or Color3.fromRGB(45, 45, 45)
        end
    end

    -- Emote Hotkeys
    if vdEmote1Hotkey and input.KeyCode == vdEmote1Hotkey then vdPlayEmote(1) end
    if vdEmote2Hotkey and input.KeyCode == vdEmote2Hotkey then vdPlayEmote(2) end
    if vdEmote3Hotkey and input.KeyCode == vdEmote3Hotkey then vdPlayEmote(3) end
    if vdEmote4Hotkey and input.KeyCode == vdEmote4Hotkey then vdPlayEmote(4) end

    if keybindMenuHotkey and input.KeyCode == keybindMenuHotkey then
        openKeybindMenu()
    end
    if input.KeyCode == guiHotkey then
        mainFrame.Visible = not mainFrame.Visible
    end

    if streamerModeHotkey and input.KeyCode == streamerModeHotkey then
        toggleStreamerMode()
    end

    if freecamHotkey and input.KeyCode == freecamHotkey then
        local state = toggleFreecam()
        local b = toggleBtnRefs["Freecam"]
        if b then
            b.Text = state and "Freecam ✓" or "Freecam"
            b.BackgroundColor3 = state and Color3.fromRGB(0,180,0) or Color3.fromRGB(45,45,45)
        end
    end

    if tpPlayerHotkey and input.KeyCode == tpPlayerHotkey then
        if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
            teleportWithEffect(selectedPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0,3,0))
        end
    end

    local tpSlotKeys = {tpHome1Hotkey, tpHome2Hotkey, tpHome3Hotkey}
    for i, hk in ipairs(tpSlotKeys) do
        if hk and input.KeyCode == hk then
            if homeSlots[i] then
                teleportWithEffect(homeSlots[i])
            end
        end
    end

    local setSlotKeys = {setHome1Hotkey, setHome2Hotkey, setHome3Hotkey}
    for i, hk in ipairs(setSlotKeys) do
        if hk and input.KeyCode == hk then
            if freecamEnabled and freecamPart then
                local cf = freecamPart.CFrame
                local rx, ry, rz = cf:ToEulerAnglesYXZ()
                homeSlots[i] = CFrame.new(cf.Position) * CFrame.Angles(0, ry, 0)
                if homeSlotLabels[i] then
                    local p = homeSlots[i].Position
                    homeSlotLabels[i].Text = string.format("Slot %d: (%.0f, %.0f, %.0f)", i, p.X, p.Y, p.Z)
                end
                createHomeMarker(i, homeSlots[i])
                if playerInfoLabel then
                    playerInfoLabel.Text = "Home " .. i .. " saved via hotkey (Freecam)!"
                    task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
                end
            else
                local myChar = lp.Character
                if myChar and myChar:FindFirstChild("HumanoidRootPart") then
                    homeSlots[i] = myChar.HumanoidRootPart.CFrame
                    if homeSlotLabels[i] then
                        local p = homeSlots[i].Position
                        homeSlotLabels[i].Text = string.format("Slot %d: (%.0f, %.0f, %.0f)", i, p.X, p.Y, p.Z)
                    end
                    createHomeMarker(i, homeSlots[i])
                    if playerInfoLabel then
                        playerInfoLabel.Text = "Home " .. i .. " saved via hotkey!"
                        task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
                    end
                end
            end
        end
    end

    if toggleMarkerHotkey and input.KeyCode == toggleMarkerHotkey then
        markerTpEnabled = not markerTpEnabled
        for slot, model in pairs(homeMarkers) do
            if model then
                for _, p in ipairs(model:GetChildren()) do
                    if p:IsA("Part") then
                        p.Transparency = markerTpEnabled and 0.2 or 1
                        local bb = p:FindFirstChildOfClass("BillboardGui")
                        if bb then bb.Enabled = markerTpEnabled end
                    end
                end
            end
        end
        if playerInfoLabel then
            playerInfoLabel.Text = "Marker TP: " .. (markerTpEnabled and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end

    if toggleTpEffectHotkey and input.KeyCode == toggleTpEffectHotkey then
        tpEffectEnabled = not tpEffectEnabled
        if playerInfoLabel then
            playerInfoLabel.Text = "Teleport Effect: " .. (tpEffectEnabled and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
end)

end

-- ===== 51_SPEED BOOST HOTKEY (WORKS IN-GAME).lua =====
do
-- Listener ini TIDAK mengecek gameProcessed sehingga hotkey tetap berfungsi
-- saat player sedang bermain di dalam game (bukan hanya di lobby).
UserInputService.InputBegan:Connect(function(input, _gp)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
    if vdSpeedHotkey and input.KeyCode == vdSpeedHotkey then
        VD.SpeedBoost = not VD.SpeedBoost
        vdApplySpeed()
        local b = vdToggleBtnRefs["SpeedBoost"]
        if b then
            local lbl = b:GetAttribute("label") or "Speed Boost (dikejar killer)"
            b.Text = (VD.SpeedBoost and "✓ " or "") .. lbl
            b.BackgroundColor3 = VD.SpeedBoost and Color3.fromRGB(0,140,0) or Color3.fromRGB(45,45,45)
        end
        if playerInfoLabel then
            playerInfoLabel.Text = "Speed Boost: " .. (VD.SpeedBoost and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
end)

end

-- ===== 52_HOTKEY ROW (Toggle GUI).lua =====
do
-- HOTKEY ROWS v2 (semua hotkey row digabung jadi satu file)
-- Dipanggil dari tab Settings builder

local function createHotkeyRow()
    -- Dummy: logic dihandle di Settings tab builder
    -- hotkeyDisplayBtn tetap dibuat untuk compat dengan 50_HOTKEY LISTENER
    hotkeyDisplayBtn = Instance.new("TextButton")
    hotkeyDisplayBtn.Visible = false
    hotkeyDisplayBtn.Parent = screenGui
end

local function createFreecamHotkeyRow()
    freecamHotkeyBtn = Instance.new("TextButton")
    freecamHotkeyBtn.Visible = false
    freecamHotkeyBtn.Parent = screenGui
end

local function createKeybindMenuHotkeyRow()
    keybindMenuHotkeyBtn = Instance.new("TextButton")
    keybindMenuHotkeyBtn.Visible = false
    keybindMenuHotkeyBtn.Parent = screenGui
end

local function createStreamerModeHotkeyRow()
    streamerModeHotkeyBtn = Instance.new("TextButton")
    streamerModeHotkeyBtn.Visible = false
    streamerModeHotkeyBtn.Parent = screenGui
end

local function createTpPlayerHotkeyRow()
    tpPlayerHotkeyBtn = Instance.new("TextButton")
    tpPlayerHotkeyBtn.Visible = false
    tpPlayerHotkeyBtn.Parent = screenGui
end

end

-- ===== 53_FREECAM HOTKEY ROW.lua =====
do
-- Stub files untuk compat v1 → v2

end

-- ===== 54_KEYBIND LIST HOTKEY ROW.lua =====
do
﻿-- Stub v2 compat


end

-- ===== 55_STREAMER MODE HOTKEY ROW.lua =====
do
﻿-- Stub v2 compat


end

-- ===== 56_HOTKEY PLAYER ROW.lua =====
do
﻿-- Stub v2 compat


end

-- ===== 57_SLIDERS.lua =====
do
-- SLIDERS v2 (dipanggil dari tab builder, bukan langsung ke extraScrolling)

local function makeSlider(parent, labelTxt, defaultVal, placeholder, onChanged)
    local row = mkSliderRow(parent, labelTxt, 0, 999, defaultVal, function(val)
        onChanged(val)
    end)

    -- Override dengan TextBox langsung (simple input)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, 0, 0, 38)
    wrap.BackgroundTransparency = 1
    wrap.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.5, 0, 0, 22)
    lbl.Position = UDim2.new(0, 0, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt .. defaultVal
    lbl.TextColor3 = Color3.fromRGB(226, 226, 240)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = wrap

    local sbox = Instance.new("TextBox")
    sbox.Size = UDim2.new(0.48, 0, 0, 22)
    sbox.Position = UDim2.new(0.51, 0, 0, 0)
    sbox.Text = tostring(defaultVal)
    sbox.PlaceholderText = placeholder
    sbox.BackgroundColor3 = Color3.fromRGB(26, 26, 40)
    sbox.TextColor3 = Color3.fromRGB(255, 255, 255)
    sbox.Font = Enum.Font.GothamBold
    sbox.TextSize = 11
    sbox.Parent = wrap
    Instance.new("UICorner", sbox).CornerRadius = UDim.new(0, 5)
    local ss = Instance.new("UIStroke", sbox)
    ss.Color = Color3.fromRGB(35, 35, 53)
    ss.Thickness = 1

    makeNote(wrap, "default: " .. defaultVal)

    sbox:GetPropertyChangedSignal("Text"):Connect(function()
        local val = tonumber(sbox.Text)
        if val then
            lbl.Text = labelTxt .. val
            onChanged(val, lbl)
        end
    end)

    -- Remove the mkSliderRow we added (use our own wrap instead)
    row:Destroy()
    return sbox
end

-- Exposed so tab builders can call these
function createSlidersInParent(parent)
    wsSlider = makeSlider(parent, "WalkSpeed: ", 16, "Speed", function(val)
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.WalkSpeed = val
        end
    end)

    jsSlider = makeSlider(parent, "JumpPower: ", 50, "Jump Power", function(val)
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.JumpPower = val
        end
    end)

    makeSlider(parent, "FlySpeed: ", flySpeed, "Fly Speed", function(val) flySpeed = val end)

    local currentMaxZoom = 400
    RunService.Heartbeat:Connect(function()
        local cam = workspace.CurrentCamera
        if cam and cam.MaxZoomDistance ~= currentMaxZoom then cam.MaxZoomDistance = currentMaxZoom end
    end)
    makeSlider(parent, "MaxZoom: ", 400, "Max Zoom", function(val)
        currentMaxZoom = val
        workspace.CurrentCamera.MaxZoomDistance = val
    end)

    local currentFOV = 70
    local fovConn = nil
    makeSlider(parent, "FOV: ", 70, "FOV", function(val)
        currentFOV = val
        if fovConn then fovConn:Disconnect() fovConn = nil end
        if val ~= 70 then
            fovConn = RunService.RenderStepped:Connect(function()
                local cam = workspace.CurrentCamera
                if cam then cam.FieldOfView = currentFOV end
            end)
        else
            workspace.CurrentCamera.FieldOfView = 70
        end
    end)

    makeSlider(parent, "SpinSpeed: ", spinSpeed, "Spin Speed", function(val) spinSpeed = val end)
    makeSlider(parent, "FreecamSpeed: ", freecamSpeed, "Freecam Speed", function(val) freecamSpeed = val end)
end

function createSliders()
    createSlidersInParent(extraScrolling)
end

end

-- ===== 58_PLAYER INFO & COPY COORD.lua =====
do
-- PLAYER INFO & COPY COORD v2

function createPlayerInfo()
    playerInfoLabel = Instance.new("TextLabel")
    playerInfoLabel.Size = UDim2.new(1, 0, 0, 20)
    playerInfoLabel.BackgroundTransparency = 1
    playerInfoLabel.Text = "Player Info: -"
    playerInfoLabel.TextColor3 = Color3.fromRGB(226, 226, 240)
    playerInfoLabel.Font = Enum.Font.Gotham
    playerInfoLabel.TextSize = 10
    playerInfoLabel.TextXAlignment = Enum.TextXAlignment.Left
    playerInfoLabel.Parent = extraScrolling

    RunService.Heartbeat:Connect(function()
        if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("Humanoid") then
            local hum = selectedPlayer.Character.Humanoid
            playerInfoLabel.Text = string.format("Player: %s | HP: %.0f/%.0f | Team: %s",
                useDisplayName and selectedPlayer.DisplayName or selectedPlayer.Name,
                hum.Health, hum.MaxHealth,
                selectedPlayer.Team and selectedPlayer.Team.Name or "None")
        end
    end)
end

function createCopyCoord()
    local accent = themes[themeNames[themeIndex]].accent
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 28)
    btn.BackgroundColor3 = Color3.fromRGB(26, 26, 40)
    btn.TextColor3 = accent
    btn.Text = "📋  Copy Coordinates"
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.AutoButtonColor = false
    btn.Parent = extraScrolling
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local s = Instance.new("UIStroke", btn)
    s.Color = Color3.fromRGB(35, 35, 53)
    s.Thickness = 1

    btn.MouseEnter:Connect(function() btn.BackgroundTransparency = 0.3 end)
    btn.MouseLeave:Connect(function() btn.BackgroundTransparency = 0 end)

    btn.MouseButton1Click:Connect(function()
        if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
            local pos = lp.Character.HumanoidRootPart.Position
            local ct = string.format("(%.1f, %.1f, %.1f)", pos.X, pos.Y, pos.Z)
            pcall(function() setclipboard(ct) end)
            if playerInfoLabel then
                playerInfoLabel.Text = "Copied: " .. ct
                task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
            end
        end
    end)
    copyCoordBtn = btn
end

function autoRejoin()
    pcall(function() TeleportService:Teleport(game.PlaceId, lp) end)
end

end

-- ===== 59_MOONWALK.lua =====
do

function toggleMoonwalkSpam()
    moonwalkSpamEnabled = not moonwalkSpamEnabled
    if moonwalkSpamConn then moonwalkSpamConn:Disconnect() moonwalkSpamConn = nil end
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if moonwalkSpamEnabled then
        if hum then hum.AutoRotate = false end
        -- Lock rotasi karakter agar benar-benar kaku tidak bisa dibelokkan
        if hrp then
            local bg = hrp:FindFirstChild("MoonwalkGyro")
            if not bg then
                bg = Instance.new("BodyGyro")
                bg.Name = "MoonwalkGyro"
                bg.MaxTorque = Vector3.new(0, 9e9, 0)
                bg.P = 50000
                bg.D = 500
                bg.CFrame = hrp.CFrame
                bg.Parent = hrp
            end
        end

        local altKey = false
        local lastSwitch = tick()
        moonwalkSpamConn = RunService.Heartbeat:Connect(function()
            if not moonwalkSpamEnabled then return end
            
            -- pastikan AutoRotate tetap false dan Gyro tetap ada selama spam nyala
            local c = lp.Character
            local h = c and c:FindFirstChild("Humanoid")
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if h then h.AutoRotate = false end
            if r and not r:FindFirstChild("MoonwalkGyro") then
                local bg = Instance.new("BodyGyro")
                bg.Name = "MoonwalkGyro"
                bg.MaxTorque = Vector3.new(0, 9e9, 0)
                bg.P = 50000
                bg.D = 500
                bg.CFrame = r.CFrame
                bg.Parent = r
            end
            
            local now = tick()
            -- Interval diperlambat jadi 0.09s agar ada waktu untuk player zigzag secara fisik
            if now - lastSwitch >= 0.09 then
                lastSwitch = now
                altKey = not altKey
                pcall(function()
                    local vim = game:GetService('VirtualInputManager')
                    local key = altKey and Enum.KeyCode.A or Enum.KeyCode.D
                    vim:SendKeyEvent(true, key, false, game)
                    -- Tahan selama 0.04s lalu lepas, agar gerakan ke kiri/kanan nyata
                    task.delay(0.04, function()
                        pcall(function() vim:SendKeyEvent(false, key, false, game) end)
                    end)
                end)
            end
        end)
    else
        if hum then hum.AutoRotate = true end
        local r = char and char:FindFirstChild("HumanoidRootPart")
        if r then
            local bg = r:FindFirstChild("MoonwalkGyro")
            if bg then bg:Destroy() end
        end
        pcall(function()
            local vim = game:GetService('VirtualInputManager')
            vim:SendKeyEvent(false, Enum.KeyCode.A, false, game)
            vim:SendKeyEvent(false, Enum.KeyCode.D, false, game)
        end)
    end
    return moonwalkSpamEnabled
end


end

-- ===== 60_KEYSTROKES UI.lua =====
do
local function createKeystrokesGui()
    if keystrokesGui then keystrokesGui:Destroy() end
    keystrokesGui = Instance.new("ScreenGui")
    keystrokesGui.Name = "KeystrokesGui"
    keystrokesGui.ResetOnSpawn = false
    keystrokesGui.Enabled = keystrokesEnabled and not streamerModeEnabled
    keystrokesGui.Parent = guiParent

    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 180, 0, 110)
    mainFrame.Position = UDim2.new(0.02, 0, 0.7, 0)
    mainFrame.BackgroundTransparency = 1
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = keystrokesGui

    local function makeKey(name, text, pos, size)
        local frame = Instance.new("Frame")
        frame.Name = name
        frame.Size = size
        frame.Position = pos
        frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        frame.BackgroundTransparency = 0.4
        frame.BorderSizePixel = 0
        frame.Parent = mainFrame
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = frame
        
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Thickness = 1.5
        stroke.Transparency = 0.5
        stroke.Parent = frame
        
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = text
        lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 16
        lbl.Parent = frame
        
        keystrokeFrames[name] = frame
        return frame
    end

    -- W, A, S, D
    makeKey("W", "W", UDim2.new(0.2, 0, 0, 0), UDim2.new(0.18, 0, 0.3, 0))
    makeKey("A", "A", UDim2.new(0, 0, 0.35, 0), UDim2.new(0.18, 0, 0.3, 0))
    makeKey("S", "S", UDim2.new(0.2, 0, 0.35, 0), UDim2.new(0.18, 0, 0.3, 0))
    makeKey("D", "D", UDim2.new(0.4, 0, 0.35, 0), UDim2.new(0.18, 0, 0.3, 0))
    
    -- Space
    makeKey("Space", "—", UDim2.new(0, 0, 0.7, 0), UDim2.new(0.58, 0, 0.2, 0))
    
    -- Mouse
    local function makeMouseKey(name, text, pos, size, rad)
        local frame = Instance.new("Frame")
        frame.Name = name
        frame.Size = size
        frame.Position = pos
        frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        frame.BackgroundTransparency = 0.4
        frame.BorderSizePixel = 0
        frame.Parent = mainFrame
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(rad, 0)
        corner.Parent = frame
        
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Thickness = 1.5
        stroke.Transparency = 0.5
        stroke.Parent = frame
        
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = text
        lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 14
        lbl.Parent = frame
        
        keystrokeFrames[name] = frame
        return frame
    end
    
    makeMouseKey("LMB", "L", UDim2.new(0.65, 0, 0, 0), UDim2.new(0.16, 0, 0.4, 0), 0.3)
    makeMouseKey("RMB", "R", UDim2.new(0.83, 0, 0, 0), UDim2.new(0.16, 0, 0.4, 0), 0.3)
    
    -- Mouse Body
    local mb = Instance.new("Frame")
    mb.Size = UDim2.new(0.34, 0, 0.4, 0)
    mb.Position = UDim2.new(0.65, 0, 0.45, 0)
    mb.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    mb.BackgroundTransparency = 0.4
    mb.BorderSizePixel = 0
    mb.Parent = mainFrame
    local mbc = Instance.new("UICorner")
    mbc.CornerRadius = UDim.new(0.4, 0)
    mbc.Parent = mb
    local mbs = Instance.new("UIStroke")
    mbs.Color = Color3.fromRGB(255, 255, 255)
    mbs.Thickness = 1.5
    mbs.Transparency = 0.5
    mbs.Parent = mb
end

local function toggleKeystrokes()
    keystrokesEnabled = not keystrokesEnabled
    if keystrokesGui then
        keystrokesGui.Enabled = keystrokesEnabled and not streamerModeEnabled
    end
    return keystrokesEnabled
end

local function setKeystrokeColor(keyName, active)
    local frame = keystrokeFrames[keyName]
    if frame then
        local tc = active and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(20, 20, 20)
        local tt = active and 0.2 or 0.4
        TweenService:Create(frame, TweenInfo.new(0.15), {BackgroundColor3 = tc, BackgroundTransparency = tt}):Play()
    end
end

UserInputService.InputBegan:Connect(function(input, gp)
    if input.KeyCode == Enum.KeyCode.W then setKeystrokeColor("W", true)
    elseif input.KeyCode == Enum.KeyCode.A then setKeystrokeColor("A", true)
    elseif input.KeyCode == Enum.KeyCode.S then setKeystrokeColor("S", true)
    elseif input.KeyCode == Enum.KeyCode.D then setKeystrokeColor("D", true)
    elseif input.KeyCode == Enum.KeyCode.Space then setKeystrokeColor("Space", true)
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then setKeystrokeColor("LMB", true)
    elseif input.UserInputType == Enum.UserInputType.MouseButton2 then setKeystrokeColor("RMB", true)
    end
end)

UserInputService.InputEnded:Connect(function(input, gp)
    if input.KeyCode == Enum.KeyCode.W then setKeystrokeColor("W", false)
    elseif input.KeyCode == Enum.KeyCode.A then setKeystrokeColor("A", false)
    elseif input.KeyCode == Enum.KeyCode.S then setKeystrokeColor("S", false)
    elseif input.KeyCode == Enum.KeyCode.D then setKeystrokeColor("D", false)
    elseif input.KeyCode == Enum.KeyCode.Space then setKeystrokeColor("Space", false)
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then setKeystrokeColor("LMB", false)
    elseif input.UserInputType == Enum.UserInputType.MouseButton2 then setKeystrokeColor("RMB", false)
    end
end)

end

-- ===== 61_TOGGLE BUTTONS.lua =====
do
-- TOGGLE BUTTONS v2 (grid 3 kolom, dipanggil dari tab builder)

local function createToggleButtons()
    local accent = themes[themeNames[themeIndex]].accent
    local BG_CARD = Color3.fromRGB(26, 26, 40)
    local BORDER  = Color3.fromRGB(35, 35, 53)
    local TEXT_PRI= Color3.fromRGB(226, 226, 240)

    local toggles = {
        {name="Keystrokes",  callback=toggleKeystrokes},
        {name="Fly",         callback=toggleFly},
        {name="Fly Tool",    callback=toggleFlyTool},
        {name="TP Tool",     callback=toggleTPTool},
        {name="Inf Jump",    callback=toggleInfiniteJump},
        {name="Goodmode",    callback=toggleGoodmode},
        {name="Spectate",    callback=toggleSpectate},
        {name="Freecam",     callback=toggleFreecam},
        {name="Jerk",        callback=toggleJerk},
        {name="Theme",       callback=toggleTheme},
        {name="Auto Rejoin", callback=autoRejoin},
        {name="Save Config", callback=saveConfig},
        {name="Load Config", callback=loadConfig},
        {name="Noclip",      callback=toggleNoclip},
        {name="Noclip Tool", callback=toggleNoclipTool},
        {name="Spin",        callback=toggleSpin},
        {name="Headless",    callback=toggleHeadless},
        {name="VD Fitur",    callback=openVdMenu},
        {name="Executor",    callback=openExecutorMenu},
    }

    local rows = {{1,2,3},{4,5,6},{7,8,9},{10,11,12},{13,14,15},{16,17,18},{19}}
    local parent = extraScrolling

    for _, indices in ipairs(rows) do
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 34)
        row.BackgroundTransparency = 1
        row.Parent = parent

        local layout = Instance.new("UIListLayout")
        layout.FillDirection = Enum.FillDirection.Horizontal
        layout.Padding = UDim.new(0, 6)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
        layout.VerticalAlignment = Enum.VerticalAlignment.Center
        layout.Parent = row

        for _, idx in ipairs(indices) do
            if toggles[idx] then
                local btn = Instance.new("TextButton")
                btn.Text = toggles[idx].name
                btn.BackgroundColor3 = BG_CARD
                btn.TextColor3 = TEXT_PRI
                btn.Font = Enum.Font.GothamBold
                btn.TextSize = 10
                btn.Size = UDim2.new(0, 108, 1, 0)
                btn.AutoButtonColor = false
                btn.Parent = row
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
                local stroke = Instance.new("UIStroke", btn)
                stroke.Color = BORDER
                stroke.Thickness = 1

                toggleBtnRefs[toggles[idx].name] = btn
                local tName = toggles[idx].name
                local tCb   = toggles[idx].callback

                btn.MouseEnter:Connect(function() btn.BackgroundTransparency = 0.3 end)
                btn.MouseLeave:Connect(function() btn.BackgroundTransparency = 0 end)

                btn.MouseButton1Click:Connect(function()
                    if tName == "Theme" or tName == "Auto Rejoin"
                        or tName == "Save Config" or tName == "Load Config"
                        or tName == "VD Fitur" or tName == "Executor" then
                        tCb()
                        return
                    end
                    local state = tCb()
                    if state == true then
                        btn.Text = "✓ " .. tName
                        btn.BackgroundColor3 = Color3.fromRGB(0, 120, 60)
                        stroke.Color = Color3.fromRGB(0, 180, 90)
                        btn.TextColor3 = Color3.fromRGB(100, 255, 180)
                    elseif state == false then
                        btn.Text = tName
                        btn.BackgroundColor3 = BG_CARD
                        stroke.Color = BORDER
                        btn.TextColor3 = TEXT_PRI
                    else
                        local on = state
                        btn.Text = (on and "✓ " or "") .. tName
                        btn.BackgroundColor3 = on and Color3.fromRGB(0, 120, 60) or BG_CARD
                        stroke.Color = on and Color3.fromRGB(0, 180, 90) or BORDER
                        btn.TextColor3 = on and Color3.fromRGB(100, 255, 180) or TEXT_PRI
                    end
                end)
            end
        end
    end
end

end

-- ===== 62_DRAG & MINIMIZE.lua =====
do
-- ================================================
-- DRAG & MINIMIZE (v2 - compatible dengan topBar baru)
-- ================================================

local dragging, dragStart, startPos = false, nil, nil
topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + d.X,
            startPos.Y.Scale, startPos.Y.Offset + d.Y
        )
    end
end)

isMinimized = false
local fullBodySize = mainFrame.Size

minBtn.MouseButton1Click:Connect(function()
    if isMinimized then
        -- Restore
        mainFrame.Size = fullBodySize
        mainFrame.ClipsDescendants = false
        task.wait(0.01)
        mainFrame.ClipsDescendants = true
        minBtn.Text = "—"
        isMinimized = false
    else
        fullBodySize = mainFrame.Size
        mainFrame.Size = UDim2.new(
            fullBodySize.X.Scale, fullBodySize.X.Offset,
            0, 44
        )
        minBtn.Text = "□"
        isMinimized = true
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

end

-- ===== 63_TP TO PLAYER.lua =====
do
tpToPlayerBtn.MouseButton1Click:Connect(function()
    if not selectedPlayer then
        if playerInfoLabel then
            playerInfoLabel.Text = "Pilih player dulu!"
            task.delay(1.5, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
        return
    end
    if selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
        teleportWithEffect(selectedPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0,3,0))
        if playerInfoLabel then
            playerInfoLabel.Text = "Teleported ke " .. (useDisplayName and selectedPlayer.DisplayName or selectedPlayer.Name) .. "!"
            task.delay(1.5, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    else
        if playerInfoLabel then
            playerInfoLabel.Text = "Player belum load character!"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
end)

end

-- ===== 64_FOLLOW PLAYER.lua =====
do
followBtn.MouseButton1Click:Connect(function()
    if not selectedPlayer then
        if playerInfoLabel then
            playerInfoLabel.Text = "Pilih player dulu!"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
        return
    end
    if followConnection then followConnection:Disconnect() end
    if not isFollowing then
        isFollowing = true
        followConnection = RunService.Heartbeat:Connect(function()
            if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local myChar = lp.Character
                if myChar and myChar:FindFirstChild("HumanoidRootPart") then
                    myChar.HumanoidRootPart.CFrame = selectedPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0,3,0)
                end
            end
        end)
        followBtn.BackgroundColor3 = Color3.fromRGB(0,180,0)
        followBtn.Text = "follow player ✓"
    else
        isFollowing = false
        if followConnection then followConnection:Disconnect() end
        followBtn.BackgroundColor3 = btnColor
        followBtn.Text = "follow player"
    end
end)

end

-- ===== 65_ESP AUTO HANDLE PLAYER.lua =====
do
for _, plr in pairs(Players:GetPlayers()) do
    if plr ~= lp then
        if espMode > 0 and plr.Character then pcall(function() applyESP(plr) end) end
        plr.CharacterAdded:Connect(function()
            if espMode > 0 then task.wait(0.5) pcall(function() applyESP(plr) end) end
        end)
    end
end

Players.PlayerAdded:Connect(function(plr)
    if plr ~= lp then
        plr.CharacterAdded:Connect(function()
            if espMode > 0 then task.wait(0.5) pcall(function() applyESP(plr) end) end
        end)
    end
    -- Auto refresh player list
    task.delay(0.5, function() updatePlayerList(searchBox.Text) end)
end)

Players.PlayerRemoving:Connect(function(plr)
    if espObjects[plr] then
        if espObjects[plr].highlight and espObjects[plr].highlight.Parent then
            pcall(function() espObjects[plr].highlight:Destroy() end)
        end
        if espObjects[plr].billboard and espObjects[plr].billboard.Parent then
            pcall(function() espObjects[plr].billboard:Destroy() end)
        end
        espObjects[plr] = nil
    end
    -- Auto refresh player list
    task.delay(0.5, function() updatePlayerList(searchBox.Text) end)
end)

end

-- ===== 66_ESP MENU BUTTON.lua =====
do
espMenuBtn.MouseButton1Click:Connect(function()
    local mode = toggleESP()
    if mode == 0 then
        espMenuBtn.Text = "ESP Menu"
        espMenuBtn.BackgroundColor3 = btnColor
    elseif mode == 1 then
        espMenuBtn.Text = "ESP Menu ✓"
        espMenuBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 50)
    else
        espMenuBtn.Text = "ESP Menu ✓✓"
        espMenuBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    end
end)

end

-- ===== 67_REFRESH & SEARCH.lua =====
do
refreshBtn.MouseButton1Click:Connect(function() updatePlayerList(searchBox.Text) end)
searchBox:GetPropertyChangedSignal("Text"):Connect(function() updatePlayerList(searchBox.Text) end)
toggleNameBtn.MouseButton1Click:Connect(function()
    useDisplayName = not useDisplayName
    toggleNameBtn.Text = useDisplayName and "Name Mode: Tampilan" or "Name Mode: Asli"
    if playerInfoLabel then
        playerInfoLabel.Text = useDisplayName and "Mode nama tampilan" or "Mode nama asli"
        task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end
    updatePlayerList(searchBox.Text)
end)

end

-- ===== 68_INISIALISASI.lua =====
do
-- ================================================
-- INISIALISASI v2 - Tab Builders & Setup
-- ================================================

tabBuilders = {}

tabBuilders["main"] = function()
    local parent = scrolling
    
    mkSectionHeader(parent, "Player Info")
    createPlayerInfo() -- Uses the updated 58_PLAYER INFO
    
    local wsRow = mkSliderRow(parent, "WalkSpeed:", 0, 100, 16, function(val)
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.WalkSpeed = val
        end
    end)
    local jpRow = mkSliderRow(parent, "JumpPower:", 0, 300, 50, function(val)
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.JumpPower = val
        end
    end)
    
    mkToggleRow(parent, "Infinite Jump", infiniteJumpEnabled, function(state) toggleInfiniteJump() end)
    mkToggleRow(parent, "Noclip", noclipEnabled, function(state) toggleNoclip() end)
    
    mkSectionHeader(parent, "Quick Actions")
    mkBtnRow(parent, {
        {text="Rejoin Server", bg=Color3.fromRGB(26, 26, 40), onClick=autoRejoin},
        {text="Server Hop", bg=Color3.fromRGB(26, 26, 40), onClick=function() print("Hop") end}
    })
    
    mkBtnRow(parent, {
        {text="📍 TP Menu", col=Color3.fromRGB(255,255,255), bg=Color3.fromRGB(76, 29, 149), onClick=function() switchToTab("world", "🌐", "World") end},
        {text="👁 ESP Menu", col=Color3.fromRGB(255,255,255), bg=Color3.fromRGB(29, 78, 216), onClick=function() switchToTab("esp", "👁️", "ESP") end},
        {text="⚔ VD Menu", col=Color3.fromRGB(255,255,255), bg=Color3.fromRGB(6, 95, 70), onClick=function() switchToTab("vdmenu", "⚔️", "VD Menu") end}
    })
    
    mkSectionHeader(parent, "Status")
    mkStatCard(parent, Color3.fromRGB(34, 197, 94), "Anti-Fling aktif otomatis (limit 200 st/s)", "AUTO", Color3.fromRGB(34, 197, 94))
end

tabBuilders["movement"] = function()
    local parent = scrolling
    
    mkSectionHeader(parent, "Fly")
    mkToggleRow(parent, "Fly (WASD+Space/Shift)", flyEnabled, function() toggleFly() end)
    mkToggleRow(parent, "Fly Tool (di backpack)", flyToolEnabled, function() toggleFlyTool() end)
    mkSliderRow(parent, "Fly Speed", 10, 200, flySpeed, function(val) flySpeed = val end)
    
    mkSectionHeader(parent, "Speed & Movement")
    mkToggleRow(parent, "Speed Boost", VD.SpeedBoost, function() VD.SpeedBoost = not VD.SpeedBoost; vdApplySpeed() end)
    mkSliderRow(parent, "Boost Speed", 16, 100, VD.SpeedBoostVal, function(val) VD.SpeedBoostVal = val; vdApplySpeed() end)
    mkToggleRow(parent, "Fast Vault (Anim Speedup)", VD.FastVault, function() VD.FastVault = not VD.FastVault; vdApplyFastVault() end)
    mkSliderRow(parent, "Vault Speed", 1, 10, VD.FastVaultSpeed, function(val) VD.FastVaultSpeed = val; vdApplyFastVault() end)
    mkToggleRow(parent, "Moonwalk AD (Spam A/D)", VD["_MW_Spam"], function() VD["_MW_Spam"] = not VD["_MW_Spam"]; toggleMoonwalkSpam() end)
    mkToggleRow(parent, "Spin Tool", spinEnabled, function() toggleSpin() end)
    mkSliderRow(parent, "Spin Speed", 10, 200, spinSpeed, function(val) spinSpeed = val end)
    
    mkSectionHeader(parent, "Teleport")
    mkToggleRow(parent, "Click Teleport Tool", tpToolEnabled, function() toggleTPTool() end)
    
    mkSectionHeader(parent, "Fake Lag")
    mkToggleRow(parent, "Fake Lag V1 (Freeze Avatar)", VD.FakeLag, function(s) VD.FakeLag = not VD.FakeLag; vdApplyFakeLag(VD.FakeLag) end)
    mkToggleRow(parent, "Fake Lag V2 (Blink / Ghost)", VD.FakeLagV2, function(s) VD.FakeLagV2 = not VD.FakeLagV2; vdApplyFakeLagV2(VD.FakeLagV2) end)
    mkSliderRow(parent, "V2 Speed", 10, 150, VD.FakeLagV2Speed, function(val) VD.FakeLagV2Speed = val end)
end

tabBuilders["vdmenu"] = function()
    local parent = scrolling
    
    mkSectionHeader(parent, "Killer Actions")
    mkToggleRow(parent, "Killer Jump (Space)", VD.KillerJump, function(s) VD.KillerJump = not VD.KillerJump end)
    mkToggleRow(parent, "Killer Dance (Joget)", VD.KillerDance, function(s) VD.KillerDance = not VD.KillerDance; vdToggleKillerDance() end)
    
    makeNote(parent, "Emote Hotkeys (Tekan F + angka)")
    mkBtnRow(parent, {
        {text="Emote 1", bg=Color3.fromRGB(76, 29, 149)},
        {text="Emote 2", bg=Color3.fromRGB(76, 29, 149)},
        {text="Emote 3", bg=Color3.fromRGB(76, 29, 149)},
        {text="Emote 4", bg=Color3.fromRGB(76, 29, 149)}
    })
    
    mkSectionHeader(parent, "Survivor Actions")
    mkToggleRow(parent, "Auto Struggle / Wiggle", VD.AutoStruggle, function(s) VD.AutoStruggle = not VD.AutoStruggle; vdApplyAutoStruggle() end)
    mkToggleRow(parent, "Auto Heal All", VD.AutoHealAll, function(s) VD.AutoHealAll = not VD.AutoHealAll; vdApplyAutoHealAll() end)
    mkToggleRow(parent, "Jerk Tool", jerkEnabled, function() toggleJerk() end)
    
    mkSectionHeader(parent, "Hitbox")
    mkToggleRow(parent, "Hitbox Expander (Musuh)", VD.HitboxExpander, function(s) VD.HitboxExpander = not VD.HitboxExpander; vdApplyHitboxExpander() end)
    mkSliderRow(parent, "Hitbox Size", 5, 30, VD.HitboxVal, function(val) VD.HitboxVal = val; vdApplyHitboxExpander() end)
    
    mkSectionHeader(parent, "Appearance")
    mkToggleRow(parent, "Headless (Kepala Hilang)", headlessEnabled, function() toggleHeadless() end)
    
    mkSectionHeader(parent, "Protection")
    mkStatCard(parent, Color3.fromRGB(34, 197, 94), "Anti-Fling AKTIF (limit 200 st/s)", "AUTO", Color3.fromRGB(34, 197, 94))
end

tabBuilders["esp"] = function()
    local parent = scrolling
    
    mkSectionHeader(parent, "ESP Mode")
    local espModes = {"OFF", "Highlight", "Name + Highlight"}
    local espCols = {Color3.fromRGB(58, 58, 90), Color3.fromRGB(37, 99, 235), Color3.fromRGB(34, 197, 94)}
    
    local espRow = Instance.new("Frame")
    espRow.Size = UDim2.new(1, 0, 0, 32)
    espRow.BackgroundTransparency = 1
    espRow.Parent = parent
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.4, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "ESP Mode:"
    lbl.TextColor3 = Color3.fromRGB(226, 226, 240)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = espRow
    
    local modeTag = Instance.new("TextLabel")
    modeTag.Size = UDim2.new(0, 80, 0, 20)
    modeTag.Position = UDim2.new(0.4, 0, 0.5, -10)
    modeTag.BackgroundColor3 = espCols[espMode + 1] or espCols[1]
    modeTag.Text = espModes[espMode + 1] or espModes[1]
    modeTag.TextColor3 = Color3.fromRGB(255, 255, 255)
    modeTag.Font = Enum.Font.GothamBold
    modeTag.TextSize = 9
    modeTag.Parent = espRow
    Instance.new("UICorner", modeTag).CornerRadius = UDim.new(0, 10)
    
    local nextBtn = mkActionBtn(espRow, "Next →", Color3.fromRGB(37, 99, 235))
    nextBtn.Size = UDim2.new(0, 60, 0, 22)
    nextBtn.Position = UDim2.new(0.4, 90, 0.5, -11)
    nextBtn.MouseButton1Click:Connect(function()
        espMode = (espMode + 1) % 3
        modeTag.Text = espModes[espMode + 1]
        modeTag.BackgroundColor3 = espCols[espMode + 1]
        applyEspMode(espMode)
    end)
    
    mkSectionHeader(parent, "ESP Objects")
    mkToggleRow(parent, "Killer ESP", VD.KillerESP, function(s) VD.KillerESP = not VD.KillerESP; vdRefreshKillerESP() end)
    mkToggleRow(parent, "Generator ESP", VD.GeneratorESP, function(s) VD.GeneratorESP = not VD.GeneratorESP; vdRefreshGeneratorESP() end)
    mkToggleRow(parent, "Window / Pallet ESP", VD.WindowPalletESP, function(s) VD.WindowPalletESP = not VD.WindowPalletESP; vdRefreshWindowPalletESP() end)
    
    mkSectionHeader(parent, "Crosshair")
    mkToggleRow(parent, "Tampilkan Crosshair", VD.Crosshair, function(s) VD.Crosshair = not VD.Crosshair; vdRefreshCrosshair() end)
    
    mkSectionHeader(parent, "Overlay")
    mkToggleRow(parent, "Keystrokes Display", keystrokesEnabled, function() toggleKeystrokes() end)
    mkToggleRow(parent, "Parry Range Circle", VD.ParryCircle, function(s) VD.ParryCircle = not VD.ParryCircle; vdApplyParryCircle() end)
    mkSliderRow(parent, "Parry Range", 5, 30, VD.ParryRange, function(val) VD.ParryRange = val; vdApplyParryCircle() end)
end

tabBuilders["player"] = function()
    local parent = scrolling
    local accent = themes[themeNames[themeIndex]].accent
    
    mkSectionHeader(parent, "Player List")
    
    local searchRow = Instance.new("Frame")
    searchRow.Size = UDim2.new(1, 0, 0, 28)
    searchRow.BackgroundTransparency = 1
    searchRow.Parent = parent
    
    searchBox.Parent = searchRow
    searchBox.Size = UDim2.new(1, -36, 1, 0)
    searchBox.Position = UDim2.new(0, 0, 0, 0)
    searchBox.Visible = true
    
    refreshBtn.Parent = searchRow
    refreshBtn.Size = UDim2.new(0, 28, 1, 0)
    refreshBtn.Position = UDim2.new(1, -28, 0, 0)
    refreshBtn.Visible = true
    refreshBtn.Text = "⟳"
    
    local listContainer = Instance.new("Frame")
    listContainer.Size = UDim2.new(1, 0, 0, 120)
    listContainer.BackgroundColor3 = Color3.fromRGB(26, 26, 40)
    listContainer.Parent = parent
    Instance.new("UICorner", listContainer).CornerRadius = UDim.new(0, 6)
    local lcStroke = Instance.new("UIStroke", listContainer)
    lcStroke.Color = Color3.fromRGB(35, 35, 53)
    
    local innerScroll = Instance.new("ScrollingFrame")
    innerScroll.Size = UDim2.new(1, 0, 1, 0)
    innerScroll.BackgroundTransparency = 1
    innerScroll.ScrollBarThickness = 4
    innerScroll.Parent = listContainer
    
    listLayout.Parent = innerScroll
    
    -- Player list gets populated here via updatePlayerList
    -- The items themselves are generated by 28_UPDATE PLAYER LIST.lua
    
    local actionsContainer = Instance.new("Frame")
    actionsContainer.Size = UDim2.new(1, 0, 0, 60)
    actionsContainer.BackgroundColor3 = Color3.fromRGB(26, 26, 40)
    actionsContainer.Parent = parent
    Instance.new("UICorner", actionsContainer).CornerRadius = UDim.new(0, 6)
    local acStroke = Instance.new("UIStroke", actionsContainer)
    acStroke.Color = accent
    
    selectedLabel.Parent = actionsContainer
    selectedLabel.Size = UDim2.new(1, -16, 0, 20)
    selectedLabel.Position = UDim2.new(0, 8, 0, 5)
    selectedLabel.Visible = true
    
    tpToPlayerBtn.Parent = actionsContainer
    tpToPlayerBtn.Size = UDim2.new(0.3, 0, 0, 24)
    tpToPlayerBtn.Position = UDim2.new(0, 8, 0, 30)
    tpToPlayerBtn.Visible = true
    
    followBtn.Parent = actionsContainer
    followBtn.Size = UDim2.new(0.3, 0, 0, 24)
    followBtn.Position = UDim2.new(0.35, 0, 0, 30)
    followBtn.Visible = true
    
    -- Spectate handled similarly
    local spectateBtn = mkActionBtn(actionsContainer, "Spectate", Color3.fromRGB(6, 95, 70), Color3.fromRGB(255,255,255))
    spectateBtn.Size = UDim2.new(0.3, 0, 0, 24)
    spectateBtn.Position = UDim2.new(0.68, 0, 0, 30)
    spectateBtn.MouseButton1Click:Connect(function() toggleSpectate() end)
    
    mkSectionHeader(parent, "Modes")
    mkToggleRow(parent, "Follow Mode", isFollowing, function() toggleFollow() end)
    mkToggleRow(parent, "Spectate Mode", spectateEnabled, function() toggleSpectate() end)
    
    mkSectionHeader(parent, "Name Display")
    toggleNameBtn.Parent = parent
    toggleNameBtn.Size = UDim2.new(1, 0, 0, 30)
    toggleNameBtn.Position = UDim2.new(0, 0, 0, 0)
    toggleNameBtn.Visible = true
end

tabBuilders["world"] = function()
    local parent = scrolling
    local accent = themes[themeNames[themeIndex]].accent
    
    mkSectionHeader(parent, "Home Slots (TP Menu)")
    
    local function formatSlotPos(idx)
        if homeSlots[idx] then
            local p = homeSlots[idx].Position
            return string.format("(%.0f, %.0f, %.0f)", p.X, p.Y, p.Z)
        end
        return "Belum di-set"
    end
    
    for i = 1, 3 do
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 28)
        row.BackgroundTransparency = 1
        row.Parent = parent
        
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(0, 48, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "Slot #"..i
        lbl.TextColor3 = Color3.fromRGB(112, 112, 160)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 10
        lbl.Parent = row
        
        local posLbl = Instance.new("TextLabel")
        posLbl.Size = UDim2.new(1, -150, 1, 0)
        posLbl.Position = UDim2.new(0, 50, 0, 0)
        posLbl.BackgroundColor3 = Color3.fromRGB(26, 26, 40)
        posLbl.Text = formatSlotPos(i)
        posLbl.TextColor3 = Color3.fromRGB(58, 58, 90)
        posLbl.Font = Enum.Font.Gotham
        posLbl.TextSize = 10
        posLbl.Parent = row
        Instance.new("UICorner", posLbl).CornerRadius = UDim.new(0, 5)
        local posStroke = Instance.new("UIStroke", posLbl)
        posStroke.Color = Color3.fromRGB(35, 35, 53)
        
        local setBtn = mkActionBtn(row, "Set", accent, Color3.fromRGB(255,255,255))
        setBtn.Size = UDim2.new(0, 40, 1, 0)
        setBtn.Position = UDim2.new(1, -90, 0, 0)
        setBtn.MouseButton1Click:Connect(function()
            local slot = i
            if freecamEnabled and freecamPart then
                local cf = freecamPart.CFrame
                local rx, ry, rz = cf:ToEulerAnglesYXZ()
                homeSlots[slot] = CFrame.new(cf.Position) * CFrame.Angles(0, ry, 0)
                posLbl.Text = formatSlotPos(slot)
                createHomeMarker(slot, homeSlots[slot])
            else
                local char = lp.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    homeSlots[slot] = char.HumanoidRootPart.CFrame
                    posLbl.Text = formatSlotPos(slot)
                    createHomeMarker(slot, homeSlots[slot])
                end
            end
        end)
        
        local tpBtn = mkActionBtn(row, "TP", Color3.fromRGB(29, 78, 216), Color3.fromRGB(255,255,255))
        tpBtn.Size = UDim2.new(0, 40, 1, 0)
        tpBtn.Position = UDim2.new(1, -40, 0, 0)
        tpBtn.MouseButton1Click:Connect(function()
            if homeSlots[i] then teleportWithEffect(homeSlots[i]) end
        end)
    end
    
    mkBtnRow(parent, {
        {text="Toggle Marker", bg=Color3.fromRGB(26, 26, 40), onClick=function() markerTpEnabled = not markerTpEnabled end},
        {text="Toggle TP Effect", bg=Color3.fromRGB(26, 26, 40), onClick=function() tpEffectEnabled = not tpEffectEnabled end}
    })
    
    mkSectionHeader(parent, "Reach & Interaction")
    mkToggleRow(parent, "Interaction Reach", VD.Reach, function(s) VD.Reach = not VD.Reach; vdApplyReach() end)
    mkSliderRow(parent, "Jarak Reach", 5, 30, VD.ReachVal, function(val) VD.ReachVal = val end)
    
    mkSectionHeader(parent, "Server")
    mkBtnRow(parent, {
        {text="Rejoin Server", col=Color3.fromRGB(255,255,255), bg=Color3.fromRGB(29, 78, 216), onClick=autoRejoin},
        {text="Server Hop", col=Color3.fromRGB(255,255,255), bg=Color3.fromRGB(6, 95, 70), onClick=function() end}
    })
end

tabBuilders["misc"] = function()
    local parent = scrolling
    local accent = themes[themeNames[themeIndex]].accent
    
    mkSectionHeader(parent, "Executor")
    local execBox = Instance.new("TextBox")
    execBox.Size = UDim2.new(1, 0, 0, 75)
    execBox.BackgroundColor3 = Color3.fromRGB(26, 26, 40)
    execBox.TextColor3 = Color3.fromRGB(226, 226, 240)
    execBox.PlaceholderText = "-- Masukkan script Lua di sini..."
    execBox.Text = ""
    execBox.TextXAlignment = Enum.TextXAlignment.Left
    execBox.TextYAlignment = Enum.TextYAlignment.Top
    execBox.ClearTextOnFocus = false
    execBox.MultiLine = true
    execBox.Font = Enum.Font.Code
    execBox.TextSize = 10
    execBox.Parent = parent
    Instance.new("UICorner", execBox).CornerRadius = UDim.new(0, 6)
    local ebStroke = Instance.new("UIStroke", execBox)
    ebStroke.Color = Color3.fromRGB(35, 35, 53)
    local ebPad = Instance.new("UIPadding", execBox)
    ebPad.PaddingLeft = UDim.new(0, 8)
    ebPad.PaddingTop = UDim.new(0, 6)
    
    mkBtnRow(parent, {
        {text="EXECUTE", bg=Color3.fromRGB(34, 197, 94), col=Color3.fromRGB(255,255,255), onClick=function()
            local t = execBox.Text
            if t == "" then return end
            local f, e = loadstring(t)
            if f then task.spawn(function() pcall(f) end) end
        end},
        {text="COPY", bg=Color3.fromRGB(26, 26, 40), onClick=function() if execBox.Text ~= "" then pcall(setclipboard, execBox.Text) end end},
        {text="CLEAR", bg=Color3.fromRGB(239, 68, 68), col=Color3.fromRGB(255,255,255), onClick=function() execBox.Text = "" end},
        {text="SAVE", bg=Color3.fromRGB(29, 78, 216), col=Color3.fromRGB(255,255,255), onClick=function()
            local t = execBox.Text
            if t == "" then return end
            local n = "Script " .. (#executorSavedScripts + 1)
            table.insert(executorSavedScripts, {name = n, script = t})
            if saveExecutorScripts then saveExecutorScripts() end
        end},
        {text="LOAD", bg=Color3.fromRGB(120, 0, 200), col=Color3.fromRGB(255,255,255), onClick=function()
            if openSavedScriptsUI then openSavedScriptsUI(execBox, function() end) end
        end},
    })
    
    mkSectionHeader(parent, "Theme")
    local themeRow = Instance.new("Frame")
    themeRow.Size = UDim2.new(1, 0, 0, 30)
    themeRow.BackgroundTransparency = 1
    themeRow.Parent = parent
    
    local trLayout = Instance.new("UIListLayout")
    trLayout.FillDirection = Enum.FillDirection.Horizontal
    trLayout.Padding = UDim.new(0, 5)
    trLayout.Parent = themeRow
    
    local thmCount = #themeNames
    for _, tName in ipairs(themeNames) do
        local isActive = (themeIndex == _G.getThemeIndex(tName))
        local tDef = themes[tName]
        local btn = mkActionBtn(themeRow, tName, isActive and tDef.accent or Color3.fromRGB(26, 26, 40), isActive and Color3.fromRGB(255,255,255) or Color3.fromRGB(112, 112, 160))
        btn.Size = UDim2.new(1/thmCount, -(5*(thmCount-1)/thmCount), 1, 0)
        btn.MouseButton1Click:Connect(function()
            for i, name in ipairs(themeNames) do if name == tName then themeIndex = i end end
            applyTheme()
        end)
    end
    
    mkSectionHeader(parent, "Streamer Mode")
    mkToggleRow(parent, "Sembunyikan semua UI", streamerModeEnabled, function() toggleStreamerMode() end, "F4")
    
    mkSectionHeader(parent, "Info")
    local info = makeNote(parent, "Chizuez Hub → Allzzy Hub\nv2 FIXED FULL · Anti-Fling AUTO\nModular Architecture · 4 Themes")
    info.Size = UDim2.new(1, 0, 0, 45)
    info.TextYAlignment = Enum.TextYAlignment.Top
end

_G.getThemeIndex = function(name)
    for i, n in ipairs(themeNames) do if n == name then return i end end
    return 1
end

tabBuilders["settings"] = function()
    local parent = scrolling
    local accent = themes[themeNames[themeIndex]].accent
    
    mkSectionHeader(parent, "Hotkeys")
    makeNote(parent, "Klik tombol untuk ganti keybind")
    
    local function doCapture(btn, varName)
        if isCapturingHotkey or isCapturingTpHotkey or isCapturingVdHotkey then return end
        isCapturingHotkey = true
        _G.captureTarget = varName
        _G.captureBtn = btn
        btn.Text = "Tekan..."
        btn.BackgroundColor3 = Color3.fromRGB(120, 80, 0)
    end
    
    mkHotkeyRow(parent, "Toggle UI", guiHotkey, function(btn) doCapture(btn, "guiHotkey") end, function() guiHotkey = nil end)
    mkHotkeyRow(parent, "Freecam", freecamHotkey, function(btn) doCapture(btn, "freecamHotkey") end, function() freecamHotkey = nil end)
    mkHotkeyRow(parent, "Streamer Mode", streamerModeHotkey, function(btn) doCapture(btn, "streamerModeHotkey") end, function() streamerModeHotkey = nil end)
    mkHotkeyRow(parent, "TP Player", tpPlayerHotkey, function(btn) doCapture(btn, "tpPlayerHotkey") end, function() tpPlayerHotkey = nil end)
    mkHotkeyRow(parent, "Speed Boost", vdSpeedHotkey, function(btn) doCapture(btn, "vdSpeedHotkey") end, function() vdSpeedHotkey = nil end)
    mkHotkeyRow(parent, "Auto Struggle", vdStruggleHotkey, function(btn) doCapture(btn, "vdStruggleHotkey") end, function() vdStruggleHotkey = nil end)
    mkHotkeyRow(parent, "Fake Lag V1", vdFakeLagHotkey, function(btn) doCapture(btn, "vdFakeLagHotkey") end, function() vdFakeLagHotkey = nil end)
    mkHotkeyRow(parent, "Fake Lag V2", vdFakeLagV2Hotkey, function(btn) doCapture(btn, "vdFakeLagV2Hotkey") end, function() vdFakeLagV2Hotkey = nil end)
    mkHotkeyRow(parent, "Moonwalk AD", moonwalkSpamHotkey, function(btn) doCapture(btn, "moonwalkSpamHotkey") end, function() moonwalkSpamHotkey = nil end)
    mkHotkeyRow(parent, "Killer Jump", vdKillerJumpHotkey, function(btn) doCapture(btn, "vdKillerJumpHotkey") end, function() vdKillerJumpHotkey = nil end)
    mkHotkeyRow(parent, "Killer Dance", vdKillerDanceHotkey, function(btn) doCapture(btn, "vdKillerDanceHotkey") end, function() vdKillerDanceHotkey = nil end)
end

-- Dummy popups (since we moved everything to tabs)
function openKeybindMenu() switchToTab("settings", "⚙️", "Settings") end
function openVdMenu() switchToTab("vdmenu", "⚔️", "VD Menu") end
function openTpMenu() switchToTab("world", "🌐", "World") end
function openExecutorMenu() switchToTab("misc", "🔩", "Misc") end


-- Initialize
createToggleButtons()
createSliders()
createKeystrokesGui()

-- Wait before switching to first tab
task.delay(0.1, function()
    switchToTab("main", "⊞", "Main")
    applyTheme()
end)

updatePlayerList("")

task.spawn(function()
    while screenGui.Parent do
        updateNearestPlayer()
        task.wait(1)
    end
end)

end

-- ===== 69_ANTI-FLING (Otomatis aktif, tanpa tombol).lua =====
do
-- Anti-Fling mencegah fling exploit dari pemain lain yang menggunakan script curang.
-- Cara kerja: monitor kecepatan HumanoidRootPart setiap frame.
-- Jika kecepatan > batas normal (200 studs/s), langsung di-reset ke 0.
-- Fling exploit biasanya melontarkan karakter dengan kecepatan 1000+ studs/s.
-- Fly/Freecam dikecualikan karena memang butuh kecepatan tinggi.

local ANTI_FLING_LIMIT     = 200   -- Batas kecepatan max sebelum dianggap kena fling (studs/s)
local antiFlingConn        = nil
local antiFlingActive      = true  -- Selalu aktif, tidak ada toggle

local function startAntiFling(char)
    -- Putus koneksi lama jika ada
    if antiFlingConn then antiFlingConn:Disconnect() antiFlingConn = nil end

    local hrp = char and char:WaitForChild("HumanoidRootPart", 5)
    local hum = char and char:WaitForChild("Humanoid", 5)
    if not hrp or not hum then return end

    antiFlingConn = RunService.Heartbeat:Connect(function()
        -- Tidak aktif jika fly atau freecam sedang berjalan (intentional velocity)
        if flyEnabled or freecamEnabled then return end
        if not hrp or not hrp.Parent then return end
        if hum.Health <= 0 then return end

        pcall(function()
            local vel = hrp.AssemblyLinearVelocity
            -- Jika kecepatan melebihi batas fling, reset segera
            if vel.Magnitude > ANTI_FLING_LIMIT then
                -- Stop velocity
                hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                -- Jika humanoid state berubah ke Physics karena fling, kembalikan ke normal
                local state = hum:GetState()
                if state == Enum.HumanoidStateType.Physics then
                    hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
                    task.delay(0.15, function()
                        pcall(function()
                            hum:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
                            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                        end)
                    end)
                end
            end
        end)
    end)
end

-- Auto-start saat script pertama kali dijalankan
task.spawn(function()
    if lp.Character then
        startAntiFling(lp.Character)
    end
end)

-- Auto-reconnect setiap kali karakter spawn ulang
lp.CharacterAdded:Connect(function(char)
    task.wait(0.5) -- Tunggu character selesai load
    startAntiFling(char)
end)

end

-- ===== 70_UI DI ATAS LAYER SAAT MENU ROBLOX (ESC).lua =====
do
-- Jangan matikan ScreenGui saat menu terbuka (itu bikin UI "hilang").
-- DisplayOrder hanya mengatur urutan antar ScreenGui di PlayerGui; menu pause Roblox (CoreGui)
-- dirender di layer terpisah dan di klien resmi biasanya tetap di atas—bukan bug script ini.
TOP_DISPLAY_ORDER = 2147483647
local function refreshScriptGuiDisplayOrder()
    pcall(function()
        if screenGui and screenGui.Parent then screenGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if tpMenuGui and tpMenuGui.Parent then tpMenuGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if vdMenuGui and vdMenuGui.Parent then vdMenuGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if executorMenuGui and executorMenuGui.Parent then executorMenuGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if savedScriptsGui and savedScriptsGui.Parent then savedScriptsGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if freecamGui and freecamGui.Parent then freecamGui.DisplayOrder = TOP_DISPLAY_ORDER end
    end)
end
GuiService.MenuOpened:Connect(refreshScriptGuiDisplayOrder)
GuiService.MenuClosed:Connect(refreshScriptGuiDisplayOrder)

print("✅ Script loaded v5 FIXED FULL | Anti-Fling AUTO aktif | Jerk Tool included | PlayerGui DisplayOrder refresh on menu")
end
