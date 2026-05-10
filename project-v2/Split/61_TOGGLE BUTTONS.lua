-- TOGGLE BUTTONS v2 (grid 3 kolom, dipanggil dari tab builder)

local function createToggleButtons()
    local accent = themes[themeNames[themeIndex]].accent
    local BG_CARD = Color3.fromRGB(26, 26, 40)
    local BORDER  = Color3.fromRGB(35, 35, 53)
    local TEXT_PRI= Color3.fromRGB(226, 226, 240)

    local toggles = {
        {name="Keystrokes",  callback=toggleKeystrokes},
        {name="Fly",         callback=toggleFly},
        {name="Fly Tool",    callback=toggleFlyTool},
        {name="TP Tool",     callback=toggleTPTool},
        {name="Inf Jump",    callback=toggleInfiniteJump},
        {name="Goodmode",    callback=toggleGoodmode},
        {name="Spectate",    callback=toggleSpectate},
        {name="Freecam",     callback=toggleFreecam},
        {name="Jerk",        callback=toggleJerk},
        {name="Theme",       callback=toggleTheme},
        {name="Auto Rejoin", callback=autoRejoin},
        {name="Save Config", callback=saveConfig},
        {name="Load Config", callback=loadConfig},
        {name="Noclip",      callback=toggleNoclip},
        {name="Noclip Tool", callback=toggleNoclipTool},
        {name="Spin",        callback=toggleSpin},
        {name="Headless",    callback=toggleHeadless},
        {name="VD Fitur",    callback=openVdMenu},
        {name="Executor",    callback=openExecutorMenu},
    }

    local rows = {{1,2,3},{4,5,6},{7,8,9},{10,11,12},{13,14,15},{16,17,18},{19}}
    local parent = extraScrolling

    for _, indices in ipairs(rows) do
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 34)
        row.BackgroundTransparency = 1
        row.Parent = parent

        local layout = Instance.new("UIListLayout")
        layout.FillDirection = Enum.FillDirection.Horizontal
        layout.Padding = UDim.new(0, 6)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
        layout.VerticalAlignment = Enum.VerticalAlignment.Center
        layout.Parent = row

        for _, idx in ipairs(indices) do
            if toggles[idx] then
                local btn = Instance.new("TextButton")
                btn.Text = toggles[idx].name
                btn.BackgroundColor3 = BG_CARD
                btn.TextColor3 = TEXT_PRI
                btn.Font = Enum.Font.GothamBold
                btn.TextSize = 10
                btn.Size = UDim2.new(0, 108, 1, 0)
                btn.AutoButtonColor = false
                btn.Parent = row
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
                local stroke = Instance.new("UIStroke", btn)
                stroke.Color = BORDER
                stroke.Thickness = 1

                toggleBtnRefs[toggles[idx].name] = btn
                local tName = toggles[idx].name
                local tCb   = toggles[idx].callback

                btn.MouseEnter:Connect(function() btn.BackgroundTransparency = 0.3 end)
                btn.MouseLeave:Connect(function() btn.BackgroundTransparency = 0 end)

                btn.MouseButton1Click:Connect(function()
                    if tName == "Theme" or tName == "Auto Rejoin"
                        or tName == "Save Config" or tName == "Load Config"
                        or tName == "VD Fitur" or tName == "Executor" then
                        tCb()
                        return
                    end
                    local state = tCb()
                    if state == true then
                        btn.Text = "✓ " .. tName
                        btn.BackgroundColor3 = Color3.fromRGB(0, 120, 60)
                        stroke.Color = Color3.fromRGB(0, 180, 90)
                        btn.TextColor3 = Color3.fromRGB(100, 255, 180)
                    elseif state == false then
                        btn.Text = tName
                        btn.BackgroundColor3 = BG_CARD
                        stroke.Color = BORDER
                        btn.TextColor3 = TEXT_PRI
                    else
                        local on = state
                        btn.Text = (on and "✓ " or "") .. tName
                        btn.BackgroundColor3 = on and Color3.fromRGB(0, 120, 60) or BG_CARD
                        stroke.Color = on and Color3.fromRGB(0, 180, 90) or BORDER
                        btn.TextColor3 = on and Color3.fromRGB(100, 255, 180) or TEXT_PRI
                    end
                end)
            end
        end
    end
end
