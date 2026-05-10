local function createFlyTool()
    if flyTool and flyTool.Parent then return end
    local tool = Instance.new("Tool")
    tool.Name = "Fly Tool"
    tool.RequiresHandle = false
    tool.Parent = lp.Backpack
    local flying = false
    local bv, bg
    tool.Equipped:Connect(function()
        flying = true
        local char = lp.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        if not hrp or not hum then return end
        bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(9e9,9e9,9e9)
        bv.Velocity = Vector3.new(0,0,0)
        bv.Parent = hrp
        bg = Instance.new("BodyGyro")
        bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
        bg.D = 100
        bg.P = 10000
        bg.Parent = hrp
        hum.PlatformStand = true
        RunService.Heartbeat:Connect(function(dt)
            if not flying then return end
            local dir = Vector3.new(0,0,0)
            local cam = workspace.CurrentCamera.CFrame
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
            local target = dir.Magnitude > 0 and dir.Unit * flySpeed or Vector3.new(0,0,0)
            bv.Velocity = bv.Velocity:Lerp(target, math.min(1, dt*10))
            bg.CFrame = cam
        end)
    end)
    tool.Unequipped:Connect(function()
        flying = false
        local char = lp.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.PlatformStand = false end
        end
        if bv and bv.Parent then bv:Destroy() end
        if bg and bg.Parent then bg:Destroy() end
    end)
    flyTool = tool
end

local function toggleFlyTool()
    flyToolEnabled = not flyToolEnabled
    if flyToolEnabled then createFlyTool()
    else
        if flyTool and flyTool.Parent then flyTool:Destroy() flyTool = nil end
    end
    return flyToolEnabled
end
