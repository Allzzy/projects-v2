local function toggleFly()
    flyEnabled = not flyEnabled
    if flyConnection then flyConnection:Disconnect() end
    if flyEnabled then
        local bv, bg
        local currentVelocity = Vector3.new(0,0,0)
        flyConnection = RunService.Heartbeat:Connect(function(dt)
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChild("Humanoid")
            if not hrp or not hum then return end
            if not bv or not bv.Parent then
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
            end
            local dir = Vector3.new(0,0,0)
            local cam = workspace.CurrentCamera.CFrame
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
            local target = dir.Magnitude > 0 and dir.Unit * flySpeed or Vector3.new(0,0,0)
            currentVelocity = currentVelocity:Lerp(target, math.min(1, dt*10))
            bv.Velocity = currentVelocity
            bg.CFrame = cam
        end)
    else
        local char = lp.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then hum.PlatformStand = false end
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BodyVelocity") or v:IsA("BodyGyro") then v:Destroy() end
            end
        end
    end
    return flyEnabled
end

local function toggleTPTool()
    tpToolEnabled = not tpToolEnabled
    local toolName = "Click Teleport"
    local tool = lp.Backpack:FindFirstChild(toolName)
        or (lp.Character and lp.Character:FindFirstChild(toolName))
    if tpToolEnabled and not tool then
        local newTool = Instance.new("Tool")
        newTool.RequiresHandle = false
        newTool.Name = toolName
        newTool.Activated:Connect(function()
            if lp.Character then
                lp.Character:MoveTo(lp:GetMouse().Hit.p + Vector3.new(0,3,0))
            end
        end)
        newTool.Parent = lp.Backpack
    elseif not tpToolEnabled and tool then
        tool:Destroy()
    end
    return tpToolEnabled
end

local function toggleInfiniteJump()
    infiniteJumpEnabled = not infiniteJumpEnabled
    if infJumpConnection then infJumpConnection:Disconnect() infJumpConnection = nil end
    if infiniteJumpEnabled then
        local function attachJump(char)
            local hum = char and char:FindFirstChild("Humanoid")
            if not hum then return end
            if infJumpConnection then infJumpConnection:Disconnect() end
            infJumpConnection = hum:GetPropertyChangedSignal("Jump"):Connect(function()
                if infiniteJumpEnabled and hum.Jump then
                    hum:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        end
        attachJump(lp.Character)
        lp.CharacterAdded:Connect(function(char)
            if infiniteJumpEnabled then char:WaitForChild("Humanoid") attachJump(char) end
        end)
    end
    return infiniteJumpEnabled
end

local function toggleSpectate()
    spectateEnabled = not spectateEnabled
    local camera = workspace.CurrentCamera
    if spectateConnection then spectateConnection:Disconnect() spectateConnection = nil end
    if spectateEnabled then
        spectateConnection = RunService.RenderStepped:Connect(function()
            if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("Humanoid") then
                camera.CameraSubject = selectedPlayer.Character.Humanoid
                if camera.CameraType ~= Enum.CameraType.Custom then
                    camera.CameraType = Enum.CameraType.Custom
                end
            end
        end)
    else
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            camera.CameraSubject = lp.Character.Humanoid
            camera.CameraType = Enum.CameraType.Custom
        end
    end
    return spectateEnabled
end
