
function toggleMoonwalkSpam()
    moonwalkSpamEnabled = not moonwalkSpamEnabled
    if moonwalkSpamConn then moonwalkSpamConn:Disconnect() moonwalkSpamConn = nil end
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if moonwalkSpamEnabled then
        if hum then hum.AutoRotate = false end
        -- Lock rotasi karakter agar benar-benar kaku tidak bisa dibelokkan
        if hrp then
            local bg = hrp:FindFirstChild("MoonwalkGyro")
            if not bg then
                bg = Instance.new("BodyGyro")
                bg.Name = "MoonwalkGyro"
                bg.MaxTorque = Vector3.new(0, 9e9, 0)
                bg.P = 50000
                bg.D = 500
                bg.CFrame = hrp.CFrame
                bg.Parent = hrp
            end
        end

        local altKey = false
        local lastSwitch = tick()
        moonwalkSpamConn = RunService.Heartbeat:Connect(function()
            if not moonwalkSpamEnabled then return end
            
            -- pastikan AutoRotate tetap false dan Gyro tetap ada selama spam nyala
            local c = lp.Character
            local h = c and c:FindFirstChild("Humanoid")
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if h then h.AutoRotate = false end
            if r and not r:FindFirstChild("MoonwalkGyro") then
                local bg = Instance.new("BodyGyro")
                bg.Name = "MoonwalkGyro"
                bg.MaxTorque = Vector3.new(0, 9e9, 0)
                bg.P = 50000
                bg.D = 500
                bg.CFrame = r.CFrame
                bg.Parent = r
            end
            
            local now = tick()
            -- Interval diperlambat jadi 0.09s agar ada waktu untuk player zigzag secara fisik
            if now - lastSwitch >= 0.09 then
                lastSwitch = now
                altKey = not altKey
                pcall(function()
                    local vim = game:GetService('VirtualInputManager')
                    local key = altKey and Enum.KeyCode.A or Enum.KeyCode.D
                    vim:SendKeyEvent(true, key, false, game)
                    -- Tahan selama 0.04s lalu lepas, agar gerakan ke kiri/kanan nyata
                    task.delay(0.04, function()
                        pcall(function() vim:SendKeyEvent(false, key, false, game) end)
                    end)
                end)
            end
        end)
    else
        if hum then hum.AutoRotate = true end
        local r = char and char:FindFirstChild("HumanoidRootPart")
        if r then
            local bg = r:FindFirstChild("MoonwalkGyro")
            if bg then bg:Destroy() end
        end
        pcall(function()
            local vim = game:GetService('VirtualInputManager')
            vim:SendKeyEvent(false, Enum.KeyCode.A, false, game)
            vim:SendKeyEvent(false, Enum.KeyCode.D, false, game)
        end)
    end
    return moonwalkSpamEnabled
end

