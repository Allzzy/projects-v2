local function vdApplyFakeLag(state)
    -- Hentikan koneksi lama
    if fakeLagConn then fakeLagConn:Disconnect() fakeLagConn = nil end

    if state then
        -- Simpan posisi avatar saat ini sebagai "ghost freeze"
        local char = lp.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            fakeLagFrozenCFrame = hrp.CFrame
        end

        -- Setiap frame: paksa HRP kembali ke posisi frozen (di client)
        -- Ini membuat server melihat avatar tidak bergerak
        fakeLagConn = RunService.Heartbeat:Connect(function()
            if not VD.FakeLag then
                if fakeLagConn then fakeLagConn:Disconnect() fakeLagConn = nil end
                return
            end
            local c = lp.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if r and fakeLagFrozenCFrame then
                -- Kirim update posisi lama ke server (network replication paksa)
                r.CFrame = fakeLagFrozenCFrame
            end
        end)

        -- Notif
        if playerInfoLabel then
            playerInfoLabel.Text = "⚡ Fake Lag: ON"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    else
        -- Saat dimatikan: lepaskan posisi, avatar bisa gerak lagi
        fakeLagFrozenCFrame = nil
        if playerInfoLabel then
            playerInfoLabel.Text = "⚡ Fake Lag: OFF"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
end
