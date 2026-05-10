local function applyHeadless(char)
    if not char then return end
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 1
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 1 end
    end
end

local function removeHeadless(char)
    if not char then return end
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 0
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 0 end
    end
end

local function toggleHeadless()
    headlessEnabled = not headlessEnabled
    local char = lp.Character
    if headlessEnabled then if char then applyHeadless(char) end
    else if char then removeHeadless(char) end end
    return headlessEnabled
end

lp.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if headlessEnabled then applyHeadless(char) end
end)
