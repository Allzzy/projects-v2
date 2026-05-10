-- ================================================
-- v2 UI HELPERS - Section Headers, Cards, Toggles, Sliders
-- ================================================

local BG_CARD    = Color3.fromRGB(26, 26, 40)
local BG_DARK    = Color3.fromRGB(17, 17, 24)
local BORDER     = Color3.fromRGB(35, 35, 53)
local TEXT_PRI   = Color3.fromRGB(226, 226, 240)
local TEXT_MUT   = Color3.fromRGB(112, 112, 160)
local TEXT_DIM   = Color3.fromRGB(58, 58, 90)

local function getAccent()
    return themes[themeNames[themeIndex]].accent
end

-- Section header (like .shdr in HTML)
function mkSectionHeader(parent, txt)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 18)
    lbl.BackgroundTransparency = 1
    lbl.Text = txt:upper()
    lbl.TextColor3 = TEXT_MUT
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 9
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.BorderSizePixel = 0
    lbl.Parent = parent

    local line = Instance.new("Frame")
    line.Size = UDim2.new(1, 0, 0, 1)
    line.BackgroundColor3 = BORDER
    line.BorderSizePixel = 0
    line.Parent = parent

    return lbl
end

-- Toggle row (label + switch)
function mkToggleRow(parent, labelTxt, currentState, onChange, noteText)
    local accent = getAccent()

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 28)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local labelContainer = Instance.new("Frame")
    labelContainer.Size = UDim2.new(1, -52, 1, 0)
    labelContainer.BackgroundTransparency = 1
    labelContainer.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt .. (noteText and ("  " .. noteText) or "")
    lbl.TextColor3 = TEXT_PRI
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = labelContainer

    -- Toggle switch background
    local toggleBg = Instance.new("TextButton")
    toggleBg.Size = UDim2.new(0, 40, 0, 22)
    toggleBg.Position = UDim2.new(1, -42, 0.5, -11)
    toggleBg.BackgroundColor3 = currentState and accent or Color3.fromRGB(58, 58, 90)
    toggleBg.BorderSizePixel = 0
    toggleBg.Text = ""
    toggleBg.AutoButtonColor = false
    toggleBg.Parent = row
    Instance.new("UICorner", toggleBg).CornerRadius = UDim.new(0, 11)

    local stroke = Instance.new("UIStroke", toggleBg)
    stroke.Color = currentState and accent or BORDER
    stroke.Thickness = 1

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, currentState and 21 or 3, 0.5, -8)
    knob.BackgroundColor3 = currentState and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(140, 140, 140)
    knob.BorderSizePixel = 0
    knob.ZIndex = 2
    knob.Parent = toggleBg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local state = currentState
    local function updateVisual(newState)
        local a = getAccent()
        toggleBg.BackgroundColor3 = newState and a or Color3.fromRGB(58, 58, 90)
        stroke.Color = newState and a or BORDER
        knob.BackgroundColor3 = newState and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(140, 140, 140)
        knob.Position = UDim2.new(0, newState and 21 or 3, 0.5, -8)
    end

    toggleBg.MouseButton1Click:Connect(function()
        state = not state
        updateVisual(state)
        if onChange then onChange(state) end
    end)

    return {frame = row, updateFn = updateVisual, getState = function() return state end}
end

-- Slider row (label + track + value)
function mkSliderRow(parent, labelTxt, minVal, maxVal, defaultVal, onChange)
    local accent = getAccent()
    local pct = (defaultVal - minVal) / (maxVal - minVal)

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 32)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.4, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt
    lbl.TextColor3 = TEXT_MUT
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local trackBg = Instance.new("Frame")
    trackBg.Size = UDim2.new(0.45, 0, 0, 4)
    trackBg.Position = UDim2.new(0.4, 0, 0.5, -2)
    trackBg.BackgroundColor3 = Color3.fromRGB(58, 58, 90)
    trackBg.BorderSizePixel = 0
    trackBg.Parent = row
    Instance.new("UICorner", trackBg).CornerRadius = UDim.new(0, 2)

    local trackFill = Instance.new("Frame")
    trackFill.Size = UDim2.new(pct, 0, 1, 0)
    trackFill.BackgroundColor3 = accent
    trackFill.BorderSizePixel = 0
    trackFill.Parent = trackBg
    Instance.new("UICorner", trackFill).CornerRadius = UDim.new(0, 2)

    local thumb = Instance.new("Frame")
    thumb.Size = UDim2.new(0, 12, 0, 12)
    thumb.Position = UDim2.new(pct, -6, 0.5, -6)
    thumb.BackgroundColor3 = accent
    thumb.BorderSizePixel = 0
    thumb.ZIndex = 2
    thumb.Parent = trackBg
    Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0.15, 0, 1, 0)
    valLbl.Position = UDim2.new(0.85, 0, 0, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(defaultVal)
    valLbl.TextColor3 = accent
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 11
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.Parent = row

    -- Invisible input box for value entry
    local inputBox = Instance.new("TextBox")
    inputBox.Size = UDim2.new(0.45, 0, 1, 0)
    inputBox.Position = UDim2.new(0.4, 0, 0, 0)
    inputBox.BackgroundTransparency = 1
    inputBox.Text = ""
    inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    inputBox.PlaceholderText = tostring(defaultVal)
    inputBox.Font = Enum.Font.Gotham
    inputBox.TextSize = 11
    inputBox.ZIndex = 3
    inputBox.Parent = row

    inputBox:GetPropertyChangedSignal("Text"):Connect(function()
        local val = tonumber(inputBox.Text)
        if val then
            val = math.clamp(val, minVal, maxVal)
            local p = (val - minVal) / (maxVal - minVal)
            trackFill.Size = UDim2.new(p, 0, 1, 0)
            thumb.Position = UDim2.new(p, -6, 0.5, -6)
            valLbl.Text = tostring(val)
            if onChange then onChange(val) end
        end
    end)

    return row
end

-- Stat / info card row
function mkStatCard(parent, dotColor, message, tagText, tagColor)
    local accent = getAccent()

    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 30)
    card.BackgroundColor3 = BG_CARD
    card.BorderSizePixel = 0
    card.Parent = parent
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)
    local cardStroke = Instance.new("UIStroke", card)
    cardStroke.Color = BORDER
    cardStroke.Thickness = 1

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 8, 0, 8)
    dot.Position = UDim2.new(0, 8, 0.5, -4)
    dot.BackgroundColor3 = dotColor or Color3.fromRGB(34, 197, 94)
    dot.BorderSizePixel = 0
    dot.Parent = card
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local msgLbl = Instance.new("TextLabel")
    msgLbl.Size = UDim2.new(1, -80, 1, 0)
    msgLbl.Position = UDim2.new(0, 22, 0, 0)
    msgLbl.BackgroundTransparency = 1
    msgLbl.Text = message
    msgLbl.TextColor3 = TEXT_MUT
    msgLbl.Font = Enum.Font.Gotham
    msgLbl.TextSize = 10
    msgLbl.TextXAlignment = Enum.TextXAlignment.Left
    msgLbl.Parent = card

    if tagText then
        local tag = Instance.new("TextLabel")
        tag.Size = UDim2.new(0, 50, 0, 16)
        tag.Position = UDim2.new(1, -56, 0.5, -8)
        tag.BackgroundColor3 = (tagColor or Color3.fromRGB(34, 197, 94))
        tag.BackgroundTransparency = 0.8
        tag.BorderSizePixel = 0
        tag.Text = tagText
        tag.TextColor3 = tagColor or Color3.fromRGB(34, 197, 94)
        tag.Font = Enum.Font.GothamBold
        tag.TextSize = 8
        tag.Parent = card
        Instance.new("UICorner", tag).CornerRadius = UDim.new(0, 8)
    end

    return card
end

-- Action button
function mkActionBtn(parent, txt, bgColor, textColor, fullWidth)
    local btn = Instance.new("TextButton")
    btn.Size = fullWidth and UDim2.new(1, 0, 0, 30) or UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = bgColor or BG_CARD
    btn.BorderSizePixel = 0
    btn.Text = txt
    btn.TextColor3 = textColor or TEXT_PRI
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.AutoButtonColor = false
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = bgColor or BORDER
    stroke.Thickness = 1

    btn.MouseEnter:Connect(function()
        btn.BackgroundTransparency = 0.3
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundTransparency = 0
    end)

    return btn
end

-- Button row (multiple buttons side by side)
function mkBtnRow(parent, btnDefs)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 30)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local rowLayout = Instance.new("UIListLayout")
    rowLayout.FillDirection = Enum.FillDirection.Horizontal
    rowLayout.Padding = UDim.new(0, 6)
    rowLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    rowLayout.Parent = row

    local btnCount = #btnDefs
    for _, def in ipairs(btnDefs) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1/btnCount, -(6*(btnCount-1)/btnCount), 1, 0)
        btn.BackgroundColor3 = def.bg or BG_CARD
        btn.BorderSizePixel = 0
        btn.Text = def.text or ""
        btn.TextColor3 = def.col or TEXT_PRI
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 10
        btn.AutoButtonColor = false
        btn.Parent = row
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
        local s = Instance.new("UIStroke", btn)
        s.Color = def.bg or BORDER
        s.Thickness = 1
        btn.MouseEnter:Connect(function() btn.BackgroundTransparency = 0.3 end)
        btn.MouseLeave:Connect(function() btn.BackgroundTransparency = 0 end)
        if def.onClick then
            btn.MouseButton1Click:Connect(def.onClick)
        end
    end

    return row
end

-- Hotkey row (like Settings tab)
function mkHotkeyRow(parent, labelTxt, currentKey, onCapture, onClear)
    local accent = getAccent()

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 28)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.55, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt
    lbl.TextColor3 = TEXT_PRI
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 10
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local keyBtn = Instance.new("TextButton")
    keyBtn.Size = UDim2.new(0.3, 0, 0.85, 0)
    keyBtn.Position = UDim2.new(0.56, 0, 0.075, 0)
    keyBtn.BackgroundColor3 = BG_CARD
    keyBtn.BorderSizePixel = 0
    keyBtn.Text = currentKey or "None"
    keyBtn.TextColor3 = accent
    keyBtn.Font = Enum.Font.GothamBold
    keyBtn.TextSize = 9
    keyBtn.AutoButtonColor = false
    keyBtn.Parent = row
    Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 5)
    local ks = Instance.new("UIStroke", keyBtn)
    ks.Color = BORDER
    ks.Thickness = 1

    local clrBtn = Instance.new("TextButton")
    clrBtn.Size = UDim2.new(0.1, -2, 0.85, 0)
    clrBtn.Position = UDim2.new(0.87, 2, 0.075, 0)
    clrBtn.BackgroundColor3 = Color3.fromRGB(69, 10, 10)
    clrBtn.BorderSizePixel = 0
    clrBtn.Text = "✕"
    clrBtn.TextColor3 = Color3.fromRGB(239, 68, 68)
    clrBtn.Font = Enum.Font.GothamBold
    clrBtn.TextSize = 10
    clrBtn.AutoButtonColor = false
    clrBtn.Parent = row
    Instance.new("UICorner", clrBtn).CornerRadius = UDim.new(0, 5)

    keyBtn.MouseButton1Click:Connect(function()
        if onCapture then onCapture(keyBtn) end
    end)
    clrBtn.MouseButton1Click:Connect(function()
        keyBtn.Text = "None"
        if onClear then onClear() end
    end)

    return {row = row, keyBtn = keyBtn}
end

-- VD Toggle button (full-width with checkmark)
function mkVdToggleBtn(parent, labelTxt, key, onToggle)
    local accent = getAccent()
    local isOn = VD[key]

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = isOn and Color3.fromRGB(0, 100, 60) or BG_CARD
    btn.BorderSizePixel = 0
    btn.Text = (isOn and "✓  " or "      ") .. labelTxt
    btn.TextColor3 = isOn and Color3.fromRGB(100, 255, 180) or TEXT_PRI
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = isOn and Color3.fromRGB(0, 150, 90) or BORDER
    stroke.Thickness = 1
    local pad = Instance.new("UIPadding", btn)
    pad.PaddingLeft = UDim.new(0, 10)

    vdToggleBtnRefs[key] = btn

    btn.MouseButton1Click:Connect(function()
        VD[key] = not VD[key]
        local on = VD[key]
        btn.Text = (on and "✓  " or "      ") .. labelTxt
        btn.BackgroundColor3 = on and Color3.fromRGB(0, 100, 60) or BG_CARD
        btn.TextColor3 = on and Color3.fromRGB(100, 255, 180) or TEXT_PRI
        stroke.Color = on and Color3.fromRGB(0, 150, 90) or BORDER
        if onToggle then onToggle(on) end
    end)

    btn.MouseEnter:Connect(function()
        btn.BackgroundTransparency = 0.2
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundTransparency = 0
    end)

    return btn
end

-- Inline value input (for VD sliders)
function mkInlineInput(parent, labelTxt, currentVal, placeholder, onChange)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 28)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.5, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt
    lbl.TextColor3 = TEXT_MUT
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local sbox = Instance.new("TextBox")
    sbox.Size = UDim2.new(0.48, 0, 0.85, 0)
    sbox.Position = UDim2.new(0.51, 0, 0.075, 0)
    sbox.Text = tostring(currentVal)
    sbox.PlaceholderText = placeholder or ""
    sbox.BackgroundColor3 = BG_CARD
    sbox.TextColor3 = Color3.fromRGB(255, 255, 255)
    sbox.Font = Enum.Font.GothamBold
    sbox.TextSize = 11
    sbox.Parent = row
    Instance.new("UICorner", sbox).CornerRadius = UDim.new(0, 5)
    local ss = Instance.new("UIStroke", sbox)
    ss.Color = BORDER
    ss.Thickness = 1

    sbox:GetPropertyChangedSignal("Text"):Connect(function()
        local val = tonumber(sbox.Text)
        if val and onChange then onChange(val) end
    end)

    return sbox
end

-- makeNote helper (legacy compat)
function makeNote(parent, txt)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 14)
    lbl.BackgroundTransparency = 1
    lbl.Text = txt
    lbl.TextColor3 = TEXT_DIM
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 9
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent
    return lbl
end
