followBtn.MouseButton1Click:Connect(function()
    if not selectedPlayer then
        if playerInfoLabel then
            playerInfoLabel.Text = "Pilih player dulu!"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
        return
    end
    if followConnection then followConnection:Disconnect() end
    if not isFollowing then
        isFollowing = true
        followConnection = RunService.Heartbeat:Connect(function()
            if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local myChar = lp.Character
                if myChar and myChar:FindFirstChild("HumanoidRootPart") then
                    myChar.HumanoidRootPart.CFrame = selectedPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0,3,0)
                end
            end
        end)
        followBtn.BackgroundColor3 = Color3.fromRGB(0,180,0)
        followBtn.Text = "follow player ✓"
    else
        isFollowing = false
        if followConnection then followConnection:Disconnect() end
        followBtn.BackgroundColor3 = btnColor
        followBtn.Text = "follow player"
    end
end)
