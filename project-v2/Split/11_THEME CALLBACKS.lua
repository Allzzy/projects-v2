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
