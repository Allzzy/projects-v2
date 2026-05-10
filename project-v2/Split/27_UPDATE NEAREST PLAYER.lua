local function updateNearestPlayer()
    local myChar = lp.Character
    if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then
        nearestLabel.Text = "JARAK PLAYER TERDEKAT: --"
        return
    end
    local myPos = myChar.HumanoidRootPart.Position
    local nearestDist = math.huge
    local nearestName = ""
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= lp and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (myPos - plr.Character.HumanoidRootPart.Position).Magnitude
            if dist < nearestDist then
                nearestDist = dist
                nearestName = plr.Name
            end
        end
    end
    nearestLabel.Text = nearestName ~= ""
        and string.format("NEAREST: %s (%.1f stud)", nearestName, nearestDist)
        or "JARAK PLAYER TERDEKAT: --"
end
