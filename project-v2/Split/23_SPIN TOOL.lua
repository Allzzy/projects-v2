local function createSpinTool()
    if spinTool and spinTool.Parent then return end
    local tool = Instance.new("Tool")
    tool.Name = "Spin Tool"
    tool.RequiresHandle = false
    tool.Parent = lp.Backpack
    local spinning = false
    local spinConn
    tool.Equipped:Connect(function()
        spinning = true
        spinConn = RunService.Heartbeat:Connect(function()
            if not spinning then return end
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(spinSpeed), 0) end
        end)
    end)
    tool.Unequipped:Connect(function()
        spinning = false
        if spinConn then spinConn:Disconnect() spinConn = nil end
    end)
    spinTool = tool
end

local function toggleSpin()
    spinEnabled = not spinEnabled
    if spinEnabled then createSpinTool()
    else
        if spinTool and spinTool.Parent then spinTool:Destroy() spinTool = nil end
    end
    return spinEnabled
end
