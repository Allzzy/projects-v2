themes = {
    pink  = {top=Color3.fromRGB(30,30,30),  accent=Color3.fromRGB(255,20,147)},
    blue  = {top=Color3.fromRGB(20,30,50),  accent=Color3.fromRGB(0,150,255)},
    dark  = {top=Color3.fromRGB(20,20,20),  accent=Color3.fromRGB(200,200,200)},
    green = {top=Color3.fromRGB(20,40,20),  accent=Color3.fromRGB(0,255,100)},
}
themeNames = {"pink","blue","dark","green"}

local function getAccentColor()
    return themes[themeNames[themeIndex]].accent or Color3.fromRGB(255,20,147)
end

homeMarkers = {}
local function createHomeMarker(slot, cframe)
    if homeMarkers[slot] then pcall(function() homeMarkers[slot]:Destroy() end) end
    
    local model = Instance.new("Model")
    model.Name = "HomeMarker_" .. slot
    
    local accentColor = getAccentColor()
    local rx, ry, rz = cframe:ToEulerAnglesYXZ()
    local flatCFrame = CFrame.new(cframe.Position) * CFrame.Angles(0, ry, 0)
    
    for i = 1, 3 do
        local angle = math.rad((i - 1) * 120)
        local offset = Vector3.new(math.cos(angle) * 1.5, 2, math.sin(angle) * 1.5)
        
        local p = Instance.new("Part")
        p.Size = Vector3.new(0.1, 4, 0.1)
        p.Anchored = true
        p.CanCollide = false
        p.CFrame = flatCFrame * CFrame.new(offset)
        p.Color = accentColor
        p.Material = Enum.Material.Neon
        p.Transparency = markerTpEnabled and 0.2 or 1
        p.Parent = model
        
        if i == 1 then
            local bb = Instance.new("BillboardGui")
            bb.Size = UDim2.new(0, 60, 0, 60)
            bb.StudsOffset = Vector3.new(0, 3, 0)
            bb.AlwaysOnTop = true
            bb.Enabled = markerTpEnabled
            bb.Parent = p
            
            local f = Instance.new("Frame")
            f.Size = UDim2.new(1,0,1,0)
            f.BackgroundColor3 = Color3.fromRGB(0,0,0)
            f.BackgroundTransparency = 0.6
            f.BorderSizePixel = 0
            f.Parent = bb
            local uic = Instance.new("UICorner")
            uic.CornerRadius = UDim.new(0, 8)
            uic.Parent = f
            
            local txt = Instance.new("TextLabel")
            txt.Size = UDim2.new(1,0,1,0)
            txt.BackgroundTransparency = 1
            txt.Text = "#" .. slot
            txt.TextColor3 = accentColor
            txt.TextStrokeTransparency = 0
            txt.TextStrokeColor3 = Color3.fromRGB(0,0,0)
            txt.Font = Enum.Font.GothamBold
            txt.TextSize = 24
            txt.Parent = f
        end
    end
    
    model.Parent = workspace
    homeMarkers[slot] = model
end

local function updateMarkerColors(accentColor)
    for slot, model in pairs(homeMarkers) do
        if model and model.Parent then
            for _, p in ipairs(model:GetChildren()) do
                if p:IsA("Part") then
                    p.Color = accentColor
                    local bb = p:FindFirstChildOfClass("BillboardGui")
                    if bb then
                        local f = bb:FindFirstChildOfClass("Frame")
                        if f then
                            local txt = f:FindFirstChildOfClass("TextLabel")
                            if txt then txt.TextColor3 = accentColor end
                        end
                    end
                end
            end
        end
    end
end
table.insert(themeCallbacks, updateMarkerColors)

local function teleportWithEffect(targetCFrame)
    if not tpEffectEnabled then
        local char = lp.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = targetCFrame
        end
        return
    end
    
    local sg = Instance.new("ScreenGui")
    sg.Name = "TeleportEffectGui"
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 9999999
    
    sg.Parent = guiParent
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Parent = sg
    
    local ti = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local fadeOut = TweenService:Create(frame, ti, {BackgroundTransparency = 0})
    fadeOut:Play()
    fadeOut.Completed:Wait()
    
    local char = lp.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = targetCFrame
    end
    
    local fadeIn = TweenService:Create(frame, ti, {BackgroundTransparency = 1})
    fadeIn:Play()
    fadeIn.Completed:Wait()
    
    sg:Destroy()
end
