local function createNoclipTool()
    if noclipTool and noclipTool.Parent then return end
    local tool = Instance.new("Tool")
    tool.Name = "Noclip Tool"
    tool.RequiresHandle = false
    tool.Parent = lp.Backpack
    local noclipping = false
    tool.Equipped:Connect(function()
        noclipping = true
        if noclipToolConnection then noclipToolConnection:Disconnect() end
        noclipToolConnection = RunService.Stepped:Connect(function()
            if not noclipping then return end
            local char = lp.Character
            if char then
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    end)
    tool.Unequipped:Connect(function()
        noclipping = false
        if noclipToolConnection then noclipToolConnection:Disconnect() noclipToolConnection = nil end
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
    end)
    noclipTool = tool
end

local function toggleNoclipTool()
    noclipToolEnabled = not noclipToolEnabled
    if noclipToolEnabled then
        createNoclipTool()
    else
        if noclipTool and noclipTool.Parent then noclipTool:Destroy() noclipTool = nil end
        if noclipToolConnection then noclipToolConnection:Disconnect() noclipToolConnection = nil end
    end
    return noclipToolEnabled
end
