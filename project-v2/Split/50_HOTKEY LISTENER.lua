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
