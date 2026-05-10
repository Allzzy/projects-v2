savedScriptsGui = nil
local function openSavedScriptsUI(mainInput, statusFn)
    if savedScriptsGui and savedScriptsGui.Parent then
        savedScriptsGui:Destroy()
        savedScriptsGui = nil
    end
    
    local sg = Instance.new("ScreenGui")
    sg.Name = "SavedScriptsPopup"
    sg.ResetOnSpawn = false
    sg.DisplayOrder = 1000001
    sg.Parent = guiParent
    savedScriptsGui = sg

    local pop = Instance.new("Frame")
    pop.Size = UDim2.new(0, 320, 0, 420)
    pop.Position = UDim2.new(0.5, 300, 0.5, -210)
    pop.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    pop.BorderSizePixel = 0
    pop.Parent = sg
    Instance.new("UICorner", pop).CornerRadius = UDim.new(0, 12)

    local top = Instance.new("Frame")
    top.Size = UDim2.new(1, 0, 0, 40)
    top.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    top.Parent = pop
    Instance.new("UICorner", top).CornerRadius = UDim.new(0, 12)
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -40, 1, 0)
    title.Position = UDim2.new(0, 12, 0, 0)
    title.Text = "📁 My Saved Scripts"
    title.TextColor3 = Color3.fromRGB(255, 20, 147)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.BackgroundTransparency = 1
    title.Parent = top

    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 26, 0, 26)
    close.Position = UDim2.new(1, -33, 0.5, -13)
    close.Text = "X"
    close.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    close.TextColor3 = Color3.fromRGB(255, 255, 255)
    close.Font = Enum.Font.GothamBold
    close.Parent = top
    Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)
    close.MouseButton1Click:Connect(function() sg:Destroy() end)

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -10, 1, -50)
    scroll.Position = UDim2.new(0, 5, 0, 45)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 4
    scroll.Parent = pop
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.Parent = scroll

    local function refresh()
        for _, c in pairs(scroll:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
        for i, data in ipairs(executorSavedScripts) do
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, -8, 0, 36)
            row.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            row.Parent = scroll
            Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

            local nLabel = Instance.new("TextLabel")
            nLabel.Size = UDim2.new(0.5, 0, 1, 0)
            nLabel.Position = UDim2.new(0, 8, 0, 0)
            nLabel.Text = data.name
            nLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            nLabel.Font = Enum.Font.Gotham
            nLabel.TextSize = 11
            nLabel.TextXAlignment = Enum.TextXAlignment.Left
            nLabel.BackgroundTransparency = 1
            nLabel.Parent = row

            local function mkBtn(t, x, col, cb)
                local b = Instance.new("TextButton")
                b.Size = UDim2.new(0.14, 0, 0.7, 0)
                b.Position = UDim2.new(x, 0, 0.15, 0)
                b.Text = t
                b.BackgroundColor3 = col
                b.TextColor3 = Color3.fromRGB(255, 255, 255)
                b.Font = Enum.Font.GothamBold
                b.TextSize = 8
                b.Parent = row
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
                b.MouseButton1Click:Connect(cb)
            end

            mkBtn("LOAD", 0.52, Color3.fromRGB(0, 100, 200), function()
                mainInput.Text = data.script
                statusFn("Loaded: " .. data.name, Color3.fromRGB(50, 255, 50))
            end)
            mkBtn("RUN", 0.68, Color3.fromRGB(0, 150, 50), function()
                local f, e = loadstring(data.script)
                if f then 
                    task.spawn(function() pcall(f) end)
                    statusFn("Running: " .. data.name, Color3.fromRGB(50, 255, 50)) 
                else 
                    statusFn("Sintaks Error!", Color3.fromRGB(255, 50, 50)) 
                end
            end)
            mkBtn("X", 0.84, Color3.fromRGB(150, 0, 0), function()
                table.remove(executorSavedScripts, i)
                saveExecutorScripts()
                refresh()
            end)
        end
        scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 10)
    end
    refresh()

    -- Dragging Logic
    local drag, dStart, dPos = false, nil, nil
    top.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = true dStart = inp.Position dPos = pop.Position
            inp.Changed:Connect(function() if inp.UserInputState == Enum.UserInputState.End then drag = false end end)
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if drag and inp.UserInputType == Enum.UserInputType.MouseMovement then
            local d = inp.Position - dStart
            pop.Position = UDim2.new(dPos.X.Scale, dPos.X.Offset + d.X, dPos.Y.Scale, dPos.Y.Offset + d.Y)
        end
    end)
end
