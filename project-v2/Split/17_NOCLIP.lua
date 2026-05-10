local function applyNoclipToCharacter(char)
    if not noclipEnabled then return end
    if noclipConnection then noclipConnection:Disconnect() noclipConnection = nil end
    noclipConnection = RunService.Stepped:Connect(function()
        if not noclipEnabled then return end
        if char then
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end)
end

local function toggleNoclip()
    noclipEnabled = not noclipEnabled
    if noclipConnection then noclipConnection:Disconnect() noclipConnection = nil end
    if noclipEnabled then
        applyNoclipToCharacter(lp.Character)
    else
        local char = lp.Character
        if char then
            local partsToReset = {"HumanoidRootPart", "Head", "Torso", "UpperTorso", "LowerTorso"}
            for _, name in ipairs(partsToReset) do
                local p = char:FindFirstChild(name)
                if p and p:IsA("BasePart") then p.CanCollide = true end
            end
            task.delay(0.1, function()
                local hum = char:FindFirstChild("Humanoid")
                if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
            end)
        end
    end
    return noclipEnabled
end

lp.CharacterAdded:Connect(function(char)
    if noclipEnabled then task.wait(0.5) applyNoclipToCharacter(char) end
end)
