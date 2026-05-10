local function createKeystrokesGui()
    if keystrokesGui then keystrokesGui:Destroy() end
    keystrokesGui = Instance.new("ScreenGui")
    keystrokesGui.Name = "KeystrokesGui"
    keystrokesGui.ResetOnSpawn = false
    keystrokesGui.Enabled = keystrokesEnabled and not streamerModeEnabled
    keystrokesGui.Parent = guiParent

    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 180, 0, 110)
    mainFrame.Position = UDim2.new(0.02, 0, 0.7, 0)
    mainFrame.BackgroundTransparency = 1
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = keystrokesGui

    local function makeKey(name, text, pos, size)
        local frame = Instance.new("Frame")
        frame.Name = name
        frame.Size = size
        frame.Position = pos
        frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        frame.BackgroundTransparency = 0.4
        frame.BorderSizePixel = 0
        frame.Parent = mainFrame
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = frame
        
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Thickness = 1.5
        stroke.Transparency = 0.5
        stroke.Parent = frame
        
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = text
        lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 16
        lbl.Parent = frame
        
        keystrokeFrames[name] = frame
        return frame
    end

    -- W, A, S, D
    makeKey("W", "W", UDim2.new(0.2, 0, 0, 0), UDim2.new(0.18, 0, 0.3, 0))
    makeKey("A", "A", UDim2.new(0, 0, 0.35, 0), UDim2.new(0.18, 0, 0.3, 0))
    makeKey("S", "S", UDim2.new(0.2, 0, 0.35, 0), UDim2.new(0.18, 0, 0.3, 0))
    makeKey("D", "D", UDim2.new(0.4, 0, 0.35, 0), UDim2.new(0.18, 0, 0.3, 0))
    
    -- Space
    makeKey("Space", "—", UDim2.new(0, 0, 0.7, 0), UDim2.new(0.58, 0, 0.2, 0))
    
    -- Mouse
    local function makeMouseKey(name, text, pos, size, rad)
        local frame = Instance.new("Frame")
        frame.Name = name
        frame.Size = size
        frame.Position = pos
        frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        frame.BackgroundTransparency = 0.4
        frame.BorderSizePixel = 0
        frame.Parent = mainFrame
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(rad, 0)
        corner.Parent = frame
        
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Thickness = 1.5
        stroke.Transparency = 0.5
        stroke.Parent = frame
        
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = text
        lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 14
        lbl.Parent = frame
        
        keystrokeFrames[name] = frame
        return frame
    end
    
    makeMouseKey("LMB", "L", UDim2.new(0.65, 0, 0, 0), UDim2.new(0.16, 0, 0.4, 0), 0.3)
    makeMouseKey("RMB", "R", UDim2.new(0.83, 0, 0, 0), UDim2.new(0.16, 0, 0.4, 0), 0.3)
    
    -- Mouse Body
    local mb = Instance.new("Frame")
    mb.Size = UDim2.new(0.34, 0, 0.4, 0)
    mb.Position = UDim2.new(0.65, 0, 0.45, 0)
    mb.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    mb.BackgroundTransparency = 0.4
    mb.BorderSizePixel = 0
    mb.Parent = mainFrame
    local mbc = Instance.new("UICorner")
    mbc.CornerRadius = UDim.new(0.4, 0)
    mbc.Parent = mb
    local mbs = Instance.new("UIStroke")
    mbs.Color = Color3.fromRGB(255, 255, 255)
    mbs.Thickness = 1.5
    mbs.Transparency = 0.5
    mbs.Parent = mb
end

local function toggleKeystrokes()
    keystrokesEnabled = not keystrokesEnabled
    if keystrokesGui then
        keystrokesGui.Enabled = keystrokesEnabled and not streamerModeEnabled
    end
    return keystrokesEnabled
end

local function setKeystrokeColor(keyName, active)
    local frame = keystrokeFrames[keyName]
    if frame then
        local tc = active and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(20, 20, 20)
        local tt = active and 0.2 or 0.4
        TweenService:Create(frame, TweenInfo.new(0.15), {BackgroundColor3 = tc, BackgroundTransparency = tt}):Play()
    end
end

UserInputService.InputBegan:Connect(function(input, gp)
    if input.KeyCode == Enum.KeyCode.W then setKeystrokeColor("W", true)
    elseif input.KeyCode == Enum.KeyCode.A then setKeystrokeColor("A", true)
    elseif input.KeyCode == Enum.KeyCode.S then setKeystrokeColor("S", true)
    elseif input.KeyCode == Enum.KeyCode.D then setKeystrokeColor("D", true)
    elseif input.KeyCode == Enum.KeyCode.Space then setKeystrokeColor("Space", true)
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then setKeystrokeColor("LMB", true)
    elseif input.UserInputType == Enum.UserInputType.MouseButton2 then setKeystrokeColor("RMB", true)
    end
end)

UserInputService.InputEnded:Connect(function(input, gp)
    if input.KeyCode == Enum.KeyCode.W then setKeystrokeColor("W", false)
    elseif input.KeyCode == Enum.KeyCode.A then setKeystrokeColor("A", false)
    elseif input.KeyCode == Enum.KeyCode.S then setKeystrokeColor("S", false)
    elseif input.KeyCode == Enum.KeyCode.D then setKeystrokeColor("D", false)
    elseif input.KeyCode == Enum.KeyCode.Space then setKeystrokeColor("Space", false)
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then setKeystrokeColor("LMB", false)
    elseif input.UserInputType == Enum.UserInputType.MouseButton2 then setKeystrokeColor("RMB", false)
    end
end)
