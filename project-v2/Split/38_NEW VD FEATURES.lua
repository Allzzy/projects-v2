local function vdApplyReach()
    if type(vdReachConn) == "thread" then task.cancel(vdReachConn) elseif vdReachConn then vdReachConn:Disconnect() end
    vdReachConn = nil
    if not VD.Reach then return end
    
    vdReachConn = task.spawn(function()
        while VD.Reach do
            pcall(function()
                local descendants = workspace:GetDescendants()
                for i, obj in ipairs(descendants) do
                    if not VD.Reach then break end
                    if i % 500 == 0 then task.wait() end
                    if obj:IsA('ProximityPrompt') then
                        obj.MaxActivationDistance = VD.ReachVal
                    end
                end
            end)
            task.wait(2)
        end
    end)
end

local function vdApplyAntiBlind()
    if vdAntiBlindConn then vdAntiBlindConn:Disconnect() vdAntiBlindConn = nil end
    if not VD.AntiBlind then return end
    vdAntiBlindConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            for _, v in pairs(game.Lighting:GetChildren()) do
                if v:IsA('ColorCorrectionEffect') or v:IsA('BlurEffect') then
                    v.Enabled = false
                end
            end
        end)
    end)
end

local function vdApplyNoFog()
    if vdNoFogConn then vdNoFogConn:Disconnect() vdNoFogConn = nil end
    if not VD.NoFog then return end
    
    vdNoFogConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            game.Lighting.FogEnd = 1000000
            game.Lighting.FogStart = 1000000
            for _, v in pairs(game.Lighting:GetDescendants()) do
                if v:IsA('Atmosphere') then
                    v.Density = 0
                end
            end
        end)
    end)
end

local function vdApplyFullbright()
    if not VD.Fullbright then
        game.Lighting.Ambient = Color3.fromRGB(127, 127, 127)
        game.Lighting.Brightness = 1
        return
    end
    game.Lighting.Ambient = Color3.new(1, 1, 1)
    game.Lighting.Brightness = 2
end

local function vdApplyHitboxExpander()
    if vdHitboxConn then vdHitboxConn:Disconnect() vdHitboxConn = nil end
    if not VD.HitboxExpander then
        -- Reset ukuran HRP semua player kembali ke default
        pcall(function()
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= lp and plr.Character then
                    local hrp = plr.Character:FindFirstChild('HumanoidRootPart')
                    if hrp then
                        hrp.Size = Vector3.new(2, 2, 1)
                        hrp.Transparency = 1
                    end
                end
            end
        end)
        return
    end
    vdHitboxConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= lp and plr.Character then
                    local hrp = plr.Character:FindFirstChild('HumanoidRootPart')
                    if hrp then
                        hrp.Size = Vector3.new(VD.HitboxVal, VD.HitboxVal, VD.HitboxVal)
                        hrp.Transparency = 0.8
                        hrp.CanCollide = false
                    end
                end
            end
        end)
    end)
end
