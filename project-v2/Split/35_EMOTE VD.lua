-- Debounce flag agar emote hanya terpicu SEKALI per tombol tekan (tidak looping)
local vdEmoteBusy = false

local function vdPlayEmote(emoteNum)
    -- Cegah double-fire / looping
    if vdEmoteBusy then return end
    vdEmoteBusy = true

    -- Emote di Violence District: tekan F untuk buka emote menu, lalu tekan angka emote
    local emoteKeys = {
        [1] = Enum.KeyCode.One,
        [2] = Enum.KeyCode.Two,
        [3] = Enum.KeyCode.Three,
        [4] = Enum.KeyCode.Four,
    }
    local numKey = emoteKeys[emoteNum]
    if not numKey then vdEmoteBusy = false return end

    task.spawn(function()
        pcall(function()
            local vim = game:GetService('VirtualInputManager')
            -- Langkah 1: Tahan F (JANGAN dilepas dulu)
            vim:SendKeyEvent(true, Enum.KeyCode.F, false, game)
            -- Langkah 2: Tunggu emote wheel terbuka (~0.25s)
            task.wait(0.25)
            -- Langkah 3: Tekan angka emote SAAT F masih ditahan
            vim:SendKeyEvent(true,  numKey, false, game)
            task.wait(0.1)
            -- Langkah 4: Lepas angka
            vim:SendKeyEvent(false, numKey, false, game)
            task.wait(0.05)
            -- Langkah 5: Baru lepas F
            vim:SendKeyEvent(false, Enum.KeyCode.F, false, game)
        end)
        -- Cooldown sebelum emote boleh dipanggil lagi
        task.wait(0.7)
        vdEmoteBusy = false
    end)

    if playerInfoLabel then
        playerInfoLabel.Text = "🎭 Emote " .. emoteNum .. " dipanggil!"
        task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
    end
end

