-- Menggunakan AnimationTrack via Humanoid Animator agar
-- animasi joget terlihat ke semua pemain di server (replicated).
-- Daftar Animation ID joget/dance yang tersedia di Roblox:
local killerDanceAnimIds = {
    "rbxassetid://507770818",  -- Tilt (creepy sway)
    "rbxassetid://507776879",  -- Shrug
    "rbxassetid://507777813",  -- Laughing
    "rbxassetid://507783254",  -- Dance 1
    "rbxassetid://507785072",  -- Dance 2
    "rbxassetid://507788613",  -- Dance 3
    "rbxassetid://507791547",  -- Wave
}
local killerDanceIndex = 1

function vdToggleKillerDance()
    -- Stop animasi yang sedang berjalan dulu
    if killerDanceAnimTrack then
        pcall(function() killerDanceAnimTrack:Stop() end)
        killerDanceAnimTrack = nil
    end
    if killerDanceConn then
        killerDanceConn:Disconnect()
        killerDanceConn = nil
    end

    if not VD.KillerDance then return end

    local char = lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = hum
    end

    local anim = Instance.new("Animation")
    anim.AnimationId = killerDanceAnimIds[killerDanceIndex]

    local ok, track = pcall(function()
        return animator:LoadAnimation(anim)
    end)
    if not ok or not track then return end

    track.Priority = Enum.AnimationPriority.Action
    track.Looped = true
    track:Play()
    killerDanceAnimTrack = track

    -- Pastikan animasi tetap jalan saat karakter bergerak
    killerDanceConn = RunService.Heartbeat:Connect(function()
        if not VD.KillerDance then
            if killerDanceAnimTrack then
                pcall(function() killerDanceAnimTrack:Stop() end)
                killerDanceAnimTrack = nil
            end
            killerDanceConn:Disconnect()
            killerDanceConn = nil
            return
        end
        -- Jika track berhenti sendiri (end of loop), play lagi
        if killerDanceAnimTrack and not killerDanceAnimTrack.IsPlaying then
            pcall(function() killerDanceAnimTrack:Play() end)
        end
    end)

    if playerInfoLabel then
        playerInfoLabel.Text = "💃 Killer Dance ON! (Anim " .. killerDanceIndex .. ")"
        task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end
end

local vdGeneratorHighlights = {}
local vdGeneratorTexts = {}
-- Data map: objek generator -> label teks
local vdGeneratorLabelMap = {}
vdGeneratorESPConn = nil

-- Helper: cari nilai progress generator dari semua descendant numerik
local function getGeneratorProgress(obj)
    local best = nil
    local bestScore = -1
    pcall(function()
        for _, v in ipairs(obj:GetDescendants()) do
            if v:IsA("NumberValue") or v:IsA("IntValue") or v:IsA("IntConstrainedValue") or v:IsA("NumberRange") then
                local vn = v.Name:lower()
                local score = 0
                if vn:find("progress") then score = 10
                elseif vn:find("percent") then score = 9
                elseif vn:find("perc") then score = 8
                elseif vn:find("prog") then score = 7
                elseif vn:find("repair") then score = 6
                elseif vn:find("charge") then score = 5
                elseif vn:find("complete") then score = 4
                elseif vn:find("val") then score = 2
                elseif vn:find("amount") then score = 1
                end
                if score > bestScore then
                    local val = v.Value
                    -- Normalise: jika 0-1, kali 100
                    if val >= 0 then
                        best = val
                        bestScore = score
                    end
                end
            end
        end
    end)
    if best == nil then return nil end
    -- Normalise ke 0-100
    if best <= 1.0 and best >= 0 then best = best * 100 end
    return math.clamp(math.floor(best + 0.5), 0, 100)
end

local function vdRefreshGeneratorESP()
    for _, h in pairs(vdGeneratorHighlights) do pcall(function() h:Destroy() end) end
    for _, t in pairs(vdGeneratorTexts) do pcall(function() t:Destroy() end) end
    vdGeneratorHighlights = {}
    vdGeneratorTexts = {}
    vdGeneratorLabelMap = {}
    
    if type(vdGeneratorESPConn) == "thread" then task.cancel(vdGeneratorESPConn) elseif vdGeneratorESPConn then vdGeneratorESPConn:Disconnect() end
    vdGeneratorESPConn = nil
    if not VD.GeneratorESP then return end

    local trackedObjs = setmetatable({}, {__mode = "k"})

    vdGeneratorESPConn = task.spawn(function()
        while VD.GeneratorESP do
            pcall(function()
                for i = #vdGeneratorHighlights, 1, -1 do
                    local h = vdGeneratorHighlights[i]
                    if not h or not h.Parent then table.remove(vdGeneratorHighlights, i) end
                end
                
                local descendants = workspace:GetDescendants()
                for i, obj in ipairs(descendants) do
                    if not VD.GeneratorESP then break end
                    if i % 500 == 0 then task.wait() end
                    
                    if trackedObjs[obj] then continue end
                    if not obj:IsA("Model") then continue end
                    local n = obj.Name:lower()
                    if n:find("generator") or n == "gen" or n:match("^gen%d") or n:find("generat")
                        or n:find("mesin") or n:find("electric") or n:find("engine")
                        or n:find("obj_gen") or n:find("bp_gen") or n:find("generateur")
                    then
                        trackedObjs[obj] = true
                        local h = Instance.new("Highlight")
                        h.OutlineColor = Color3.fromRGB(255, 100, 0)
                        h.FillColor = Color3.fromRGB(255, 150, 0)
                        h.FillTransparency = 0.5
                        h.Adornee = obj
                        h.Parent = obj
                        table.insert(vdGeneratorHighlights, h)
                    end
                end
            end)
            task.wait(3)
        end
    end)
end

local vdKillerESPConn = nil
local function vdRefreshKillerESP()
    for _, h in pairs(vdKillerHighlights) do pcall(function() h:Destroy() end) end
    vdKillerHighlights = {}
    if type(vdKillerESPConn) == "thread" then task.cancel(vdKillerESPConn) elseif vdKillerESPConn then vdKillerESPConn:Disconnect() end
    vdKillerESPConn = nil
    
    if not VD.KillerESP then return end
    
    vdKillerESPConn = RunService.Heartbeat:Connect(function()
        pcall(function()
            for i = #vdKillerHighlights, 1, -1 do
                local h = vdKillerHighlights[i]
                if not h or not h.Parent then table.remove(vdKillerHighlights, i) end
            end
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= lp and isEnemy(plr) then
                    local char = plr.Character
                    if char and not char:FindFirstChild("VDKillerHighlight") then
                        local h = Instance.new('Highlight')
                        h.Name = "VDKillerHighlight"
                        h.OutlineColor = Color3.fromRGB(220, 0, 0)
                        h.FillColor = Color3.fromRGB(150, 0, 0)
                        h.FillTransparency = 0.55
                        h.Adornee = char
                        h.Parent = char
                        table.insert(vdKillerHighlights, h)
                    end
                end
            end
        end)
    end)
end

local function vdRefreshWindowPalletESP()
    for _, h in pairs(vdWindowPalletHighlights) do pcall(function() h:Destroy() end) end
    vdWindowPalletHighlights = {}
    if type(vdWindowPalletESPConn) == "thread" then task.cancel(vdWindowPalletESPConn) elseif vdWindowPalletESPConn then vdWindowPalletESPConn:Disconnect() end
    vdWindowPalletESPConn = nil
    if not VD.WindowPalletESP then return end

    local trackedObjs = setmetatable({}, {__mode = "k"})

    vdWindowPalletESPConn = task.spawn(function()
        while VD.WindowPalletESP do
            pcall(function()
                for i = #vdWindowPalletHighlights, 1, -1 do
                    local h = vdWindowPalletHighlights[i]
                    if not h or not h.Parent then table.remove(vdWindowPalletHighlights, i) end
                end
                
                local descendants = workspace:GetDescendants()
                for i, obj in ipairs(descendants) do
                    if not VD.WindowPalletESP then break end
                    if i % 500 == 0 then task.wait() end
                    
                    if trackedObjs[obj] then continue end
                    local n = obj.Name:lower()
                    local isPallet = n:find("pallet")
                    local isWindow = n:find("window") or n:find("vault") or n == "win"
                    
                    if (isPallet or isWindow) and (obj:IsA("Model") or obj:IsA("BasePart")) then
                        trackedObjs[obj] = true
                        local h = Instance.new("Highlight")
                        h.OutlineColor = Color3.fromRGB(255, 255, 0) -- Kuning (seperti perks)
                        h.FillColor = Color3.fromRGB(255, 255, 0)
                        h.FillTransparency = 0.75
                        h.OutlineTransparency = 0
                        h.Adornee = obj
                        h.Parent = obj
                        table.insert(vdWindowPalletHighlights, h)
                    end
                end
            end)
            task.wait(3)
        end
    end)
end
