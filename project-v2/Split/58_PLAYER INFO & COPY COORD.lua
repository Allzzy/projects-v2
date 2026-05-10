-- PLAYER INFO & COPY COORD v2

function createPlayerInfo()
    playerInfoLabel = Instance.new("TextLabel")
    playerInfoLabel.Size = UDim2.new(1, 0, 0, 20)
    playerInfoLabel.BackgroundTransparency = 1
    playerInfoLabel.Text = "Player Info: -"
    playerInfoLabel.TextColor3 = Color3.fromRGB(226, 226, 240)
    playerInfoLabel.Font = Enum.Font.Gotham
    playerInfoLabel.TextSize = 10
    playerInfoLabel.TextXAlignment = Enum.TextXAlignment.Left
    playerInfoLabel.Parent = extraScrolling

    RunService.Heartbeat:Connect(function()
        if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("Humanoid") then
            local hum = selectedPlayer.Character.Humanoid
            playerInfoLabel.Text = string.format("Player: %s | HP: %.0f/%.0f | Team: %s",
                useDisplayName and selectedPlayer.DisplayName or selectedPlayer.Name,
                hum.Health, hum.MaxHealth,
                selectedPlayer.Team and selectedPlayer.Team.Name or "None")
        end
    end)
end

function createCopyCoord()
    local accent = themes[themeNames[themeIndex]].accent
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 28)
    btn.BackgroundColor3 = Color3.fromRGB(26, 26, 40)
    btn.TextColor3 = accent
    btn.Text = "📋  Copy Coordinates"
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.AutoButtonColor = false
    btn.Parent = extraScrolling
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local s = Instance.new("UIStroke", btn)
    s.Color = Color3.fromRGB(35, 35, 53)
    s.Thickness = 1

    btn.MouseEnter:Connect(function() btn.BackgroundTransparency = 0.3 end)
    btn.MouseLeave:Connect(function() btn.BackgroundTransparency = 0 end)

    btn.MouseButton1Click:Connect(function()
        if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
            local pos = lp.Character.HumanoidRootPart.Position
            local ct = string.format("(%.1f, %.1f, %.1f)", pos.X, pos.Y, pos.Z)
            pcall(function() setclipboard(ct) end)
            if playerInfoLabel then
                playerInfoLabel.Text = "Copied: " .. ct
                task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
            end
        end
    end)
    copyCoordBtn = btn
end

function autoRejoin()
    pcall(function() TeleportService:Teleport(game.PlaceId, lp) end)
end
