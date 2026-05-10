local function updatePlayerList(filterText)
    for _, child in pairs(scrolling:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, plr in pairs(Players:GetPlayers()) do
        if plr == lp then continue end -- Jangan tampilkan diri sendiri
        -- Tampilkan semua survivor
        local showPlayer = true
        if showPlayer then
            local displayName = useDisplayName and plr.DisplayName or plr.Name
            if not filterText
                or displayName:lower():find(filterText:lower(), 1, true)
                or plr.Name:lower():find(filterText:lower(), 1, true) then
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1, -10, 0, 34)
                btn.BackgroundColor3 = Color3.fromRGB(90, 0, 140)
                btn.Text = displayName
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                btn.Font = Enum.Font.Gotham
                btn.TextSize = 14
                btn.Parent = scrolling
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
                btn.MouseButton1Click:Connect(function()
                    selectedPlayer = plr
                    selectedLabel.Text = "player yang di pilih: " .. (useDisplayName and plr.DisplayName or plr.Name)
                end)
            end
        end
    end
    scrolling.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)
end
