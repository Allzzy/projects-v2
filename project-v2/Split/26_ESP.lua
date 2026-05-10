
-- Deteksi apakah player adalah musuh (Killer)
local function isEnemy(plr)
    if not lp then return false end
    
    if plr.Team then
        local tName = string.lower(plr.Team.Name)
        if tName:find("killer") or tName:find("murder") or tName:find("slasher") or tName:find("enemy") then return true end
        if tName:find("survivor") then return false end
    end
    
    if plr.TeamColor ~= lp.TeamColor then
        local myTeamCount = 0
        local theirTeamCount = 0
        for _, p in pairs(Players:GetPlayers()) do
            if p.TeamColor == lp.TeamColor then myTeamCount = myTeamCount + 1 end
            if p.TeamColor == plr.TeamColor then theirTeamCount = theirTeamCount + 1 end
        end
        if theirTeamCount < myTeamCount then
            return true
        end
    end
    
    return false
end

local function clearESP()
    for _, objs in pairs(espObjects) do
        if objs.highlight and objs.highlight.Parent then pcall(function() objs.highlight:Destroy() end) end
        if objs.billboard and objs.billboard.Parent then pcall(function() objs.billboard:Destroy() end) end
    end
    espObjects = {}
end

local function updateESPColors(accentColor)
    local ac = accentColor or getAccentColor()
    for _, objs in pairs(espObjects) do
        if objs.highlight and objs.highlight.Parent then
            pcall(function() objs.highlight.OutlineColor = ac end)
        end
        if objs.billboard and objs.billboard.Parent then
            local lbl = objs.billboard:FindFirstChildOfClass("TextLabel")
            if lbl then lbl.TextColor3 = ac end
        end
    end
end
table.insert(themeCallbacks, updateESPColors)

local function applyESP(plr)
    if plr == lp then return end
    if isEnemy(plr) then return end  -- ESP menu tidak kena ke killer (musuh)
    local char = plr.Character
    if not char then return end
    if espObjects[plr] then
        if espObjects[plr].highlight and espObjects[plr].highlight.Parent then pcall(function() espObjects[plr].highlight:Destroy() end) end
        if espObjects[plr].billboard and espObjects[plr].billboard.Parent then pcall(function() espObjects[plr].billboard:Destroy() end) end
        espObjects[plr] = nil
    end
    local ac = getAccentColor()
    local hl = Instance.new("Highlight")
    hl.OutlineColor = ac
    hl.FillColor = Color3.fromRGB(0,0,0)
    hl.FillTransparency = 0.85
    hl.OutlineTransparency = 0
    hl.Adornee = char
    hl.Parent = char
    local billboard = nil
    if espMode == 2 then
        local head = char:FindFirstChild("Head")
        if head then
            billboard = Instance.new("BillboardGui")
            billboard.Name = "ESPBillboard"
            billboard.Size = UDim2.new(0, 130, 0, 44)
            billboard.StudsOffset = Vector3.new(0, 2.8, 0)
            billboard.AlwaysOnTop = true
            billboard.Parent = head
            local lbl = Instance.new("TextLabel")
            lbl.Name = "ESPInfoLabel"
            lbl.Size = UDim2.new(1,0,1,0)
            lbl.BackgroundTransparency = 1
            lbl.TextColor3 = ac
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 11
            lbl.TextStrokeTransparency = 0.5
            lbl.TextStrokeColor3 = Color3.fromRGB(0,0,0)
            lbl.Text = plr.Name
            lbl.Parent = billboard
            local hum = char:FindFirstChild("Humanoid")
            if hum then lbl.Text = plr.Name .. "\nHP: " .. math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth) end
        end
    end
    espObjects[plr] = {highlight = hl, billboard = billboard}
end

local function refreshESP()
    clearESP()
    if espMode == 0 then return end
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= lp then pcall(function() applyESP(plr) end) end
    end
end

lastESPCheck = 0
RunService.Heartbeat:Connect(function()
    local now = tick()
    if espMode > 0 and now - lastESPCheck > 1 then
        lastESPCheck = now
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= lp then
                local char = plr.Character
                if char then
                    local objs = espObjects[plr]
                    local needReapply = not objs
                        or not objs.highlight or not objs.highlight.Parent
                        or (espMode == 2 and (not objs.billboard or not objs.billboard.Parent))
                    if needReapply then pcall(function() applyESP(plr) end) end
                end
            end
        end
    end
    if espMode == 2 then
        for plr, objs in pairs(espObjects) do
            if not plr or not plr.Parent then
                if objs.highlight and objs.highlight.Parent then pcall(function() objs.highlight:Destroy() end) end
                if objs.billboard and objs.billboard.Parent then pcall(function() objs.billboard:Destroy() end) end
                espObjects[plr] = nil
            elseif objs.billboard and objs.billboard.Parent then
                local lbl = objs.billboard:FindFirstChild("ESPInfoLabel")
                local char = plr.Character
                if lbl and char then
                    local hum = char:FindFirstChild("Humanoid")
                    if hum then lbl.Text = plr.Name .. "\nHP: " .. math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth) end
                end
            end
        end
    end
end)

local function toggleESP()
    espMode = espMode + 1
    if espMode > 2 then espMode = 0 end
    refreshESP()
    return espMode
end

