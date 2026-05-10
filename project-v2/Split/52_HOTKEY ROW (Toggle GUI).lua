-- HOTKEY ROWS v2 (semua hotkey row digabung jadi satu file)
-- Dipanggil dari tab Settings builder

local function createHotkeyRow()
    -- Dummy: logic dihandle di Settings tab builder
    -- hotkeyDisplayBtn tetap dibuat untuk compat dengan 50_HOTKEY LISTENER
    hotkeyDisplayBtn = Instance.new("TextButton")
    hotkeyDisplayBtn.Visible = false
    hotkeyDisplayBtn.Parent = screenGui
end

local function createFreecamHotkeyRow()
    freecamHotkeyBtn = Instance.new("TextButton")
    freecamHotkeyBtn.Visible = false
    freecamHotkeyBtn.Parent = screenGui
end

local function createKeybindMenuHotkeyRow()
    keybindMenuHotkeyBtn = Instance.new("TextButton")
    keybindMenuHotkeyBtn.Visible = false
    keybindMenuHotkeyBtn.Parent = screenGui
end

local function createStreamerModeHotkeyRow()
    streamerModeHotkeyBtn = Instance.new("TextButton")
    streamerModeHotkeyBtn.Visible = false
    streamerModeHotkeyBtn.Parent = screenGui
end

local function createTpPlayerHotkeyRow()
    tpPlayerHotkeyBtn = Instance.new("TextButton")
    tpPlayerHotkeyBtn.Visible = false
    tpPlayerHotkeyBtn.Parent = screenGui
end
