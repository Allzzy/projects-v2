fpsCount = 0
lastFpsTime = tick()
RunService.Heartbeat:Connect(function()
    fpsCount = fpsCount + 1
    local now = tick()
    if now - lastFpsTime >= 1 then
        fpsLabel.Text = "FPS: " .. fpsCount
        fpsCount = 0
        lastFpsTime = now
    end
end)
