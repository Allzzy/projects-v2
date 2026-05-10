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
