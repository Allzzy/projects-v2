local function vdUpdateCrosshairTheme(accentColor)
    if not vdCrosshairGui then return end
    local f = vdCrosshairGui:FindFirstChild("CrosshairFrame")
    if f then
        for _, p in pairs(f:GetChildren()) do
            if p:IsA("Frame") then p.BackgroundColor3 = accentColor end
        end
    end
end
table.insert(themeCallbacks, vdUpdateCrosshairTheme)

local function vdRefreshCrosshair()
    if vdCrosshairGui then vdCrosshairGui:Destroy() vdCrosshairGui = nil end
    if not VD.Crosshair then return end
    
    vdCrosshairGui = Instance.new("ScreenGui")
    vdCrosshairGui.Name = "VdCrosshair"
    vdCrosshairGui.ResetOnSpawn = false
    vdCrosshairGui.IgnoreGuiInset = true
    vdCrosshairGui.DisplayOrder = 2147483647
    vdCrosshairGui.Parent = guiParent
    
    local cFrame = Instance.new("Frame")
    cFrame.Name = "CrosshairFrame"
    cFrame.Size = UDim2.new(0, 30, 0, 30)
    cFrame.Position = UDim2.new(0.5, -15, 0.5, -15)
    cFrame.BackgroundTransparency = 1
    cFrame.Parent = vdCrosshairGui
    
    local ac = getAccentColor()
    
    if VD.CrosshairShape == 1 then
        -- Dot
        local d = Instance.new("Frame")
        d.Size = UDim2.new(0, 6, 0, 6)
        d.Position = UDim2.new(0.5, -3, 0.5, -3)
        d.BackgroundColor3 = ac
        d.BorderSizePixel = 0
        d.Parent = cFrame
        Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
    elseif VD.CrosshairShape == 2 then
        -- Plus
        local d1 = Instance.new("Frame")
        d1.Size = UDim2.new(0, 16, 0, 2)
        d1.Position = UDim2.new(0.5, -8, 0.5, -1)
        d1.BackgroundColor3 = ac
        d1.BorderSizePixel = 0
        d1.Parent = cFrame
        local d2 = Instance.new("Frame")
        d2.Size = UDim2.new(0, 2, 0, 16)
        d2.Position = UDim2.new(0.5, -1, 0.5, -8)
        d2.BackgroundColor3 = ac
        d2.BorderSizePixel = 0
        d2.Parent = cFrame
    elseif VD.CrosshairShape == 3 then
        -- Circle
        local d = Instance.new("Frame")
        d.Size = UDim2.new(0, 14, 0, 14)
        d.Position = UDim2.new(0.5, -7, 0.5, -7)
        d.BackgroundColor3 = ac
        d.BackgroundTransparency = 0.5
        d.BorderSizePixel = 2
        d.BorderColor3 = ac
        d.Parent = cFrame
        Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
    elseif VD.CrosshairShape == 4 then
        -- X
        local d1 = Instance.new("Frame")
        d1.Size = UDim2.new(0, 16, 0, 2)
        d1.Position = UDim2.new(0.5, -8, 0.5, -1)
        d1.BackgroundColor3 = ac
        d1.BorderSizePixel = 0
        d1.Rotation = 45
        d1.Parent = cFrame
        local d2 = Instance.new("Frame")
        d2.Size = UDim2.new(0, 16, 0, 2)
        d2.Position = UDim2.new(0.5, -8, 0.5, -1)
        d2.BackgroundColor3 = ac
        d2.BorderSizePixel = 0
        d2.Rotation = -45
        d2.Parent = cFrame
    elseif VD.CrosshairShape == 5 then
        -- Square
        local d = Instance.new("Frame")
        d.Size = UDim2.new(0, 12, 0, 12)
        d.Position = UDim2.new(0.5, -6, 0.5, -6)
        d.BackgroundColor3 = ac
        d.BackgroundTransparency = 0.5
        d.BorderSizePixel = 2
        d.BorderColor3 = ac
        d.Parent = cFrame
    end
end
