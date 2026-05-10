local function r15check(plr)
    local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    return hum and hum.RigType == Enum.HumanoidRigType.R15
end

local function createJerkTool()
    if jerkTool and jerkTool.Parent then return jerkTool end
    local tool = Instance.new("Tool")
    tool.Name = "Jerk Tool"
    tool.RequiresHandle = false
    tool.Parent = lp.Backpack
    local jerking = false
    local track = nil
    local function stopJerk()
        jerking = false
        if track then track:Stop() track = nil end
    end
    tool.Equipped:Connect(function() jerking = true end)
    tool.Unequipped:Connect(stopJerk)
    task.spawn(function()
        while tool and tool.Parent do
            if not jerking then task.wait(0.1) continue end
            local char = lp.Character
            local hum = char and char:FindFirstChildWhichIsA("Humanoid")
            if not hum then task.wait(0.1) continue end
            local isR15 = r15check(lp)
            if not track then
                local anim = Instance.new("Animation")
                anim.AnimationId = not isR15 and "rbxassetid://72042024" or "rbxassetid://698251653"
                track = hum:LoadAnimation(anim)
            end
            track:Play()
            track:AdjustSpeed(isR15 and 0.7 or 0.65)
            track.TimePosition = 0.6
            task.wait(0.1)
            while track and track.TimePosition < (not isR15 and 0.65 or 0.7) do task.wait(0.1) end
            if track then track:Stop() track = nil end
            task.wait(0.05)
        end
    end)
    jerkTool = tool
    return tool
end

local function toggleJerk()
    jerkEnabled = not jerkEnabled
    if jerkEnabled then
        createJerkTool()
    else
        if jerkTool and jerkTool.Parent then jerkTool:Destroy() jerkTool = nil end
    end
    return jerkEnabled
end

lp.CharacterAdded:Connect(function()
    task.wait(0.6)
    if jerkEnabled then createJerkTool() end
end)
