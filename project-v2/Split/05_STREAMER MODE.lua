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
