espMenuBtn.MouseButton1Click:Connect(function()
    local mode = toggleESP()
    if mode == 0 then
        espMenuBtn.Text = "ESP Menu"
        espMenuBtn.BackgroundColor3 = btnColor
    elseif mode == 1 then
        espMenuBtn.Text = "ESP Menu ✓"
        espMenuBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 50)
    else
        espMenuBtn.Text = "ESP Menu ✓✓"
        espMenuBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    end
end)
