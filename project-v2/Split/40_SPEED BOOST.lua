local function vdApplySpeed()
    if vdSpeedConn then vdSpeedConn:Disconnect() vdSpeedConn = nil end
    if not VD.SpeedBoost then
        local char = lp.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if hum then hum.WalkSpeed = 16 end
        return
    end
    vdSpeedConn = RunService.Heartbeat:Connect(function()
        local char = lp.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if not hum or hum.Health <= 0 then return end
        
        local ws = hum.WalkSpeed
        local target = math.clamp(VD.SpeedBoostVal, 16, 100)
        
        -- Selama WalkSpeed tidak 0 (tidak sedang di-freeze/stun), paksakan ke target speed
        if ws > 0 and ws ~= target then
            hum.WalkSpeed = target
        end
    end)
end
