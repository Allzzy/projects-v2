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
