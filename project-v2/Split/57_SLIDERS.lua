-- SLIDERS v2 (dipanggil dari tab builder, bukan langsung ke extraScrolling)

local function makeSlider(parent, labelTxt, defaultVal, placeholder, onChanged)
    local row = mkSliderRow(parent, labelTxt, 0, 999, defaultVal, function(val)
        onChanged(val)
    end)

    -- Override dengan TextBox langsung (simple input)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, 0, 0, 38)
    wrap.BackgroundTransparency = 1
    wrap.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.5, 0, 0, 22)
    lbl.Position = UDim2.new(0, 0, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt .. defaultVal
    lbl.TextColor3 = Color3.fromRGB(226, 226, 240)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = wrap

    local sbox = Instance.new("TextBox")
    sbox.Size = UDim2.new(0.48, 0, 0, 22)
    sbox.Position = UDim2.new(0.51, 0, 0, 0)
    sbox.Text = tostring(defaultVal)
    sbox.PlaceholderText = placeholder
    sbox.BackgroundColor3 = Color3.fromRGB(26, 26, 40)
    sbox.TextColor3 = Color3.fromRGB(255, 255, 255)
    sbox.Font = Enum.Font.GothamBold
    sbox.TextSize = 11
    sbox.Parent = wrap
    Instance.new("UICorner", sbox).CornerRadius = UDim.new(0, 5)
    local ss = Instance.new("UIStroke", sbox)
    ss.Color = Color3.fromRGB(35, 35, 53)
    ss.Thickness = 1

    makeNote(wrap, "default: " .. defaultVal)

    sbox:GetPropertyChangedSignal("Text"):Connect(function()
        local val = tonumber(sbox.Text)
        if val then
            lbl.Text = labelTxt .. val
            onChanged(val, lbl)
        end
    end)

    -- Remove the mkSliderRow we added (use our own wrap instead)
    row:Destroy()
    return sbox
end

-- Exposed so tab builders can call these
function createSlidersInParent(parent)
    wsSlider = makeSlider(parent, "WalkSpeed: ", 16, "Speed", function(val)
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.WalkSpeed = val
        end
    end)

    jsSlider = makeSlider(parent, "JumpPower: ", 50, "Jump Power", function(val)
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.JumpPower = val
        end
    end)

    makeSlider(parent, "FlySpeed: ", flySpeed, "Fly Speed", function(val) flySpeed = val end)

    local currentMaxZoom = 400
    RunService.Heartbeat:Connect(function()
        local cam = workspace.CurrentCamera
        if cam and cam.MaxZoomDistance ~= currentMaxZoom then cam.MaxZoomDistance = currentMaxZoom end
    end)
    makeSlider(parent, "MaxZoom: ", 400, "Max Zoom", function(val)
        currentMaxZoom = val
        workspace.CurrentCamera.MaxZoomDistance = val
    end)

    local currentFOV = 70
    local fovConn = nil
    makeSlider(parent, "FOV: ", 70, "FOV", function(val)
        currentFOV = val
        if fovConn then fovConn:Disconnect() fovConn = nil end
        if val ~= 70 then
            fovConn = RunService.RenderStepped:Connect(function()
                local cam = workspace.CurrentCamera
                if cam then cam.FieldOfView = currentFOV end
            end)
        else
            workspace.CurrentCamera.FieldOfView = 70
        end
    end)

    makeSlider(parent, "SpinSpeed: ", spinSpeed, "Spin Speed", function(val) spinSpeed = val end)
    makeSlider(parent, "FreecamSpeed: ", freecamSpeed, "Freecam Speed", function(val) freecamSpeed = val end)
end

function createSliders()
    createSlidersInParent(extraScrolling)
end
