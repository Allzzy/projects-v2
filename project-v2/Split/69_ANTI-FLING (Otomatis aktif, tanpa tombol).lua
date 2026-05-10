-- Anti-Fling mencegah fling exploit dari pemain lain yang menggunakan script curang.
-- Cara kerja: monitor kecepatan HumanoidRootPart setiap frame.
-- Jika kecepatan > batas normal (200 studs/s), langsung di-reset ke 0.
-- Fling exploit biasanya melontarkan karakter dengan kecepatan 1000+ studs/s.
-- Fly/Freecam dikecualikan karena memang butuh kecepatan tinggi.

local ANTI_FLING_LIMIT     = 200   -- Batas kecepatan max sebelum dianggap kena fling (studs/s)
local antiFlingConn        = nil
local antiFlingActive      = true  -- Selalu aktif, tidak ada toggle

local function startAntiFling(char)
    -- Putus koneksi lama jika ada
    if antiFlingConn then antiFlingConn:Disconnect() antiFlingConn = nil end

    local hrp = char and char:WaitForChild("HumanoidRootPart", 5)
    local hum = char and char:WaitForChild("Humanoid", 5)
    if not hrp or not hum then return end

    antiFlingConn = RunService.Heartbeat:Connect(function()
        -- Tidak aktif jika fly atau freecam sedang berjalan (intentional velocity)
        if flyEnabled or freecamEnabled then return end
        if not hrp or not hrp.Parent then return end
        if hum.Health <= 0 then return end

        pcall(function()
            local vel = hrp.AssemblyLinearVelocity
            -- Jika kecepatan melebihi batas fling, reset segera
            if vel.Magnitude > ANTI_FLING_LIMIT then
                -- Stop velocity
                hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                -- Jika humanoid state berubah ke Physics karena fling, kembalikan ke normal
                local state = hum:GetState()
                if state == Enum.HumanoidStateType.Physics then
                    hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
                    task.delay(0.15, function()
                        pcall(function()
                            hum:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
                            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                        end)
                    end)
                end
            end
        end)
    end)
end

-- Auto-start saat script pertama kali dijalankan
task.spawn(function()
    if lp.Character then
        startAntiFling(lp.Character)
    end
end)

-- Auto-reconnect setiap kali karakter spawn ulang
lp.CharacterAdded:Connect(function(char)
    task.wait(0.5) -- Tunggu character selesai load
    startAntiFling(char)
end)
