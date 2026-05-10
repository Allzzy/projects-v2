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
