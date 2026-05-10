-- ================================================
-- DRAG & MINIMIZE (v2 - compatible dengan topBar baru)
-- ================================================

local dragging, dragStart, startPos = false, nil, nil
topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + d.X,
            startPos.Y.Scale, startPos.Y.Offset + d.Y
        )
    end
end)

isMinimized = false
local fullBodySize = mainFrame.Size

minBtn.MouseButton1Click:Connect(function()
    if isMinimized then
        -- Restore
        mainFrame.Size = fullBodySize
        mainFrame.ClipsDescendants = false
        task.wait(0.01)
        mainFrame.ClipsDescendants = true
        minBtn.Text = "—"
        isMinimized = false
    else
        fullBodySize = mainFrame.Size
        mainFrame.Size = UDim2.new(
            fullBodySize.X.Scale, fullBodySize.X.Offset,
            0, 44
        )
        minBtn.Text = "□"
        isMinimized = true
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)
