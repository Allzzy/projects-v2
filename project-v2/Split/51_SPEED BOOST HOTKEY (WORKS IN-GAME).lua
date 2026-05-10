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
