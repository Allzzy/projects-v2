local vdAutoHealAllConn = nil
local function vdApplyAutoHealAll()
    if vdAutoHealAllConn then vdAutoHealAllConn:Disconnect() vdAutoHealAllConn = nil end
    if not VD.AutoHealAll then return end

    -- Path remote dari remote spy: ReplicatedStorage > Remotes > Healing > HealEvent
    local rs = game:GetService("ReplicatedStorage")
    local healRemote = rs:FindFirstChild("Remotes")
        and rs.Remotes:FindFirstChild("Healing")
        and rs.Remotes.Healing:FindFirstChild("HealEvent")

    if not healRemote or not healRemote:IsA("RemoteEvent") then return end

    local lastHealTime = 0
    local HEAL_INTERVAL = 1 -- detik antar heal (throttle agar tidak spam)

    vdAutoHealAllConn = RunService.Heartbeat:Connect(function()
        local now = tick()
        if now - lastHealTime < HEAL_INTERVAL then return end
        lastHealTime = now

        pcall(function()
            for _, p in pairs(Players:GetPlayers()) do
                local char = p.Character
                if char then
                    local hum = char:FindFirstChild("Humanoid")
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    -- Kirim HumanoidRootPart + false, sesuai hasil remote spy
                    if hum and hrp and hum.Health < hum.MaxHealth then
                        healRemote:FireServer(hrp, false)
                    end
                end
            end
        end)
    end)
end

local function vdApplyAutoStruggle()
    if vdStruggleConn then vdStruggleConn:Disconnect() vdStruggleConn = nil end
    if not VD.AutoStruggle then
        pcall(function()
            local vim = game:GetService('VirtualInputManager')
            vim:SendKeyEvent(false, Enum.KeyCode.W, false, game)
            vim:SendKeyEvent(false, Enum.KeyCode.A, false, game)
            vim:SendKeyEvent(false, Enum.KeyCode.S, false, game)
            vim:SendKeyEvent(false, Enum.KeyCode.D, false, game)
        end)
        return
    end
    
    local keys = {Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D}
    local idx = 1
    
    vdStruggleConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            local vim = game:GetService('VirtualInputManager')
            -- Lepas semua key WASD sebelumnya
            for _, k in ipairs(keys) do
                vim:SendKeyEvent(false, k, false, game)
            end
            
            -- Tekan key secara bergantian dengan sangat cepat
            vim:SendKeyEvent(true, keys[idx], false, game)
            
            idx = idx + 1
            if idx > 4 then idx = 1 end
        end)
    end)
end
