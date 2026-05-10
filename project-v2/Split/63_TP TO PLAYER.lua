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
