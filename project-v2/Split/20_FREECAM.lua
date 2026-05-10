freecamSpeed = 30
freecamPart = nil

local originalWalkSpeed = 16
local originalJumpPower = 50
local originalAutoRotate = true
local originalCameraType = Enum.CameraType.Custom
local originalCameraSubject = nil

local function stopFreecam()
    freecamEnabled = false
    if freecamConn then freecamConn:Disconnect() freecamConn = nil end
    if freecamPart and freecamPart.Parent then freecamPart:Destroy() freecamPart = nil end
    
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.Anchored = false end
    
    local hum = char and char:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed = originalWalkSpeed
        hum.JumpPower = originalJumpPower
        hum.AutoRotate = originalAutoRotate
    end
    
    local cam = workspace.CurrentCamera
    cam.CameraType = originalCameraType or Enum.CameraType.Custom
    if originalCameraSubject then
        cam.CameraSubject = originalCameraSubject
    elseif char and char:FindFirstChild("Humanoid") then
        cam.CameraSubject = char.Humanoid
    end
    
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    
    if freecamGui and freecamGui.Parent then
        freecamGui:Destroy()
        freecamGui = nil
    end
end

local function startFreecam()
    freecamEnabled = true
    local cam = workspace.CurrentCamera
    
    originalCameraType = cam.CameraType
    originalCameraSubject = cam.CameraSubject
    
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    
    if hum then
        originalWalkSpeed = hum.WalkSpeed
        originalJumpPower = hum.JumpPower
        originalAutoRotate = hum.AutoRotate
        hum.WalkSpeed = 0
        hum.JumpPower = 0
        hum.AutoRotate = false
    end
    if hrp then hrp.Anchored = true end -- Karakter di-freeze dan tidak akan jatuh
    
    freecamPart = Instance.new("Part")
    freecamPart.Anchored = true
    freecamPart.CanCollide = false
    freecamPart.Transparency = 1
    freecamPart.Size = Vector3.new(1,1,1)
    freecamPart.CFrame = cam.CFrame
    freecamPart.Parent = workspace
    
    cam.CameraType = Enum.CameraType.Scriptable
    
    local cCFrame = cam.CFrame
    local xAngle, yAngle, zAngle = cCFrame:ToEulerAnglesYXZ()
    local vel = Vector3.new(0,0,0)
    
    freecamConn = RunService.RenderStepped:Connect(function(dt)
        if not freecamEnabled then return end
        
        -- Fitur pergerakan mouse PC untuk mengatur angle rotasi freecam langsung tanpa klik kanan
        if GuiService.MenuIsOpen then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        else
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            local delta = UserInputService:GetMouseDelta()
            yAngle = yAngle - delta.X * 0.005
            xAngle = math.clamp(xAngle - delta.Y * 0.005, -math.pi/2 + 0.01, math.pi/2 - 0.01)
        end
        
        local rotation = CFrame.Angles(0, yAngle, 0) * CFrame.Angles(xAngle, 0, 0)
        
        local dir = Vector3.new(0,0,0)
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + rotation.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - rotation.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - rotation.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + rotation.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
        
        local target = dir.Magnitude > 0 and dir.Unit * freecamSpeed or Vector3.new(0,0,0)
        vel = vel:Lerp(target, math.min(1, dt * 8))
        
        cCFrame = cCFrame + vel * dt
        freecamPart.CFrame = CFrame.new(cCFrame.Position) * rotation
        cam.CFrame = freecamPart.CFrame
    end)
    
    if UserInputService.TouchEnabled then
        freecamGui = Instance.new("ScreenGui")
        freecamGui.Name = "FreecamAndroidUI"
        freecamGui.ResetOnSpawn = false
        local ok2, _ = pcall(function() freecamGui.Parent = guiParent end)
        if not ok2 then freecamGui.Parent = guiParent end
        local camIcon = Instance.new("TextLabel")
        camIcon.Size = UDim2.new(0, 70, 0, 70)
        camIcon.Position = UDim2.new(0, 10, 0.5, -35)
        camIcon.BackgroundColor3 = Color3.fromRGB(20,20,20)
        camIcon.BackgroundTransparency = 0.3
        camIcon.Text = "📷\nFreecam"
        camIcon.TextColor3 = Color3.fromRGB(255,20,147)
        camIcon.Font = Enum.Font.GothamBold
        camIcon.TextSize = 12
        camIcon.Parent = freecamGui
        Instance.new("UICorner", camIcon).CornerRadius = UDim.new(0, 10)
    end
end

local function toggleFreecam()
    if freecamEnabled then stopFreecam() else startFreecam() end
    return freecamEnabled
end
