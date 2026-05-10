-- Fungsi ini membuat karakter melompat tinggi menggunakan BodyVelocity
-- sehingga terlihat oleh semua player di server (server-side physics).
local killerJumpCooldown = false

local function vdKillerJump()
    if killerJumpCooldown then return end
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if not hrp or not hum then return end

    killerJumpCooldown = true

    -- Paksa humanoid state ke Jumping agar animasi lompat muncul
    pcall(function()
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end)

    -- Pakai BodyVelocity untuk dorongan ke atas yang terlihat di server
    local bv = Instance.new("BodyVelocity")
    bv.Velocity = Vector3.new(hrp.Velocity.X, 90, hrp.Velocity.Z)
    bv.MaxForce = Vector3.new(0, math.huge, 0)
    bv.P = 1e5
    bv.Parent = hrp

    task.delay(0.18, function()
        if bv and bv.Parent then bv:Destroy() end
    end)

    if playerInfoLabel then
        playerInfoLabel.Text = "🦘 Killer Jump!"
        task.delay(1.5, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end

    task.delay(0.6, function() killerJumpCooldown = false end)
end

-- Auto-trigger Killer Jump saat tekan Spasi (jika fitur aktif)
killerJumpConn = UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if VD.KillerJump and input.KeyCode == Enum.KeyCode.Space then
        vdKillerJump()
    end
    if vdKillerJumpHotkey and input.KeyCode == vdKillerJumpHotkey then
        VD.KillerJump = not VD.KillerJump
        local b = vdToggleBtnRefs["KillerJump"]
        if b then
            b.Text = (VD.KillerJump and "✓ " or "") .. "Killer Jump (Spasi)"
            b.BackgroundColor3 = VD.KillerJump and Color3.fromRGB(0,140,0) or Color3.fromRGB(45,45,45)
        end
        if playerInfoLabel then
            playerInfoLabel.Text = "Killer Jump: " .. (VD.KillerJump and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
    if vdKillerDanceHotkey and input.KeyCode == vdKillerDanceHotkey then
        VD.KillerDance = not VD.KillerDance
        vdToggleKillerDance()
        local b = vdToggleBtnRefs["KillerDance"]
        if b then
            b.Text = (VD.KillerDance and "✓ " or "") .. "Killer Dance (Joget)"
            b.BackgroundColor3 = VD.KillerDance and Color3.fromRGB(0,140,0) or Color3.fromRGB(45,45,45)
        end
        if playerInfoLabel then
            playerInfoLabel.Text = "Killer Dance: " .. (VD.KillerDance and "ON" or "OFF")
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
end)
