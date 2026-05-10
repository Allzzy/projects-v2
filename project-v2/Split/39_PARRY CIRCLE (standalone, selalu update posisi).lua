local parryCirclePart = nil

local function vdApplyParryCircle()
    if vdParryConn then vdParryConn:Disconnect() vdParryConn = nil end
    if parryCirclePart then parryCirclePart:Destroy() parryCirclePart = nil end

    if not VD.ParryCircle then return end

    parryCirclePart = Instance.new("Part")
    parryCirclePart.Shape = Enum.PartType.Cylinder
    parryCirclePart.Size = Vector3.new(0.2, VD.ParryRange * 2, VD.ParryRange * 2)
    parryCirclePart.Transparency = 0.6
    parryCirclePart.Color = Color3.fromRGB(255, 50, 50)
    parryCirclePart.Material = Enum.Material.Neon
    parryCirclePart.CanCollide = false
    parryCirclePart.Anchored = true
    parryCirclePart.CastShadow = false
    parryCirclePart.Parent = workspace

    vdParryConn = RunService.Heartbeat:Connect(function()
        local char = lp.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp and parryCirclePart then
            parryCirclePart.CFrame = CFrame.new(hrp.Position - Vector3.new(0, 2.5, 0)) * CFrame.Angles(0, 0, math.rad(90))
            parryCirclePart.Size = Vector3.new(0.2, VD.ParryRange * 2, VD.ParryRange * 2)
        end
    end)
end

-- dummy agar tidak error saat dipanggil di loadConfig
local function vdApplyAutoParry() end
local function vdApplyAutoSkillCheck() end
