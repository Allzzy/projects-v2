local function toggleGoodmode()
    goodmodeEnabled = not goodmodeEnabled
    if goodmodeConnection then goodmodeConnection:Disconnect() goodmodeConnection = nil end
    if goodmodeEnabled then
        local function applyGodmodeLite(char)
            if not char then return end
            local hum = char:FindFirstChild("Humanoid")
            if not hum then return end
            hum.BreakJointsOnDeath = false
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            hum.HealthChanged:Connect(function(hp)
                if goodmodeEnabled and hp < hum.MaxHealth then hum.Health = hum.MaxHealth end
            end)
        end
        applyGodmodeLite(lp.Character)
        lp.CharacterAdded:Connect(function(char)
            if goodmodeEnabled then char:WaitForChild("Humanoid") applyGodmodeLite(char) end
        end)
        goodmodeConnection = RunService.Heartbeat:Connect(function()
            local char = lp.Character
            local hum = char and char:FindFirstChild("Humanoid")
            if hum and hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
        end)
    else
        local char = lp.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if hum then
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
            hum.BreakJointsOnDeath = true
        end
    end
    return goodmodeEnabled
end
