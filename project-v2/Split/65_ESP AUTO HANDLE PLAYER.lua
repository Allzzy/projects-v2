for _, plr in pairs(Players:GetPlayers()) do
    if plr ~= lp then
        if espMode > 0 and plr.Character then pcall(function() applyESP(plr) end) end
        plr.CharacterAdded:Connect(function()
            if espMode > 0 then task.wait(0.5) pcall(function() applyESP(plr) end) end
        end)
    end
end

Players.PlayerAdded:Connect(function(plr)
    if plr ~= lp then
        plr.CharacterAdded:Connect(function()
            if espMode > 0 then task.wait(0.5) pcall(function() applyESP(plr) end) end
        end)
    end
    -- Auto refresh player list
    task.delay(0.5, function() updatePlayerList(searchBox.Text) end)
end)

Players.PlayerRemoving:Connect(function(plr)
    if espObjects[plr] then
        if espObjects[plr].highlight and espObjects[plr].highlight.Parent then
            pcall(function() espObjects[plr].highlight:Destroy() end)
        end
        if espObjects[plr].billboard and espObjects[plr].billboard.Parent then
            pcall(function() espObjects[plr].billboard:Destroy() end)
        end
        espObjects[plr] = nil
    end
    -- Auto refresh player list
    task.delay(0.5, function() updatePlayerList(searchBox.Text) end)
end)
