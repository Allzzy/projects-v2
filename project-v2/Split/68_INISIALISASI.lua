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
