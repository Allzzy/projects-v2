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
