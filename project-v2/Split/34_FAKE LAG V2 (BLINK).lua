local function vdApplyFakeLagV2(state)
    local cam = workspace.CurrentCamera
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    
    if state then
        if not hrp then return end
        fakeLagV2FrozenCFrame = hrp.CFrame
        
        -- Setup Freecam
        fakeLagV2OriginalCamType = cam.CameraType
        fakeLagV2OriginalCamSubject = cam.CameraSubject
        
        fakeLagV2Part = Instance.new("Part")
        fakeLagV2Part.Anchored = true
        fakeLagV2Part.CanCollide = false
        fakeLagV2Part.Transparency = 1
        fakeLagV2Part.Size = Vector3.new(1,1,1)
        fakeLagV2Part.CFrame = cam.CFrame
        fakeLagV2Part.Parent = workspace
        
        cam.CameraType = Enum.CameraType.Scriptable
        
        local cCFrame = cam.CFrame
        local xAngle, yAngle, zAngle = cCFrame:ToEulerAnglesYXZ()
        local vel = Vector3.new(0,0,0)
        
        -- Loop Freecam
        fakeLagV2RenderConn = RunService.RenderStepped:Connect(function(dt)
            if not VD.FakeLagV2 then return end
            if GuiService.MenuIsOpen then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            else
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                local delta = UserInputService:GetMouseDelta()
                yAngle = yAngle - delta.X * 0.005
                xAngle = math.clamp(xAngle - delta.Y * 0.005, -math.pi/2 + 0.01, math.pi/2 - 0.01)
            end
            
            local rotation = CFrame.Angles(0, yAngle, 0) * CFrame.Angles(xAngle, 0, 0)
            local dir = Vector3.new(0,0,0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + rotation.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - rotation.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - rotation.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + rotation.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
            
            local target = dir.Magnitude > 0 and dir.Unit * VD.FakeLagV2Speed or Vector3.new(0,0,0)
            vel = vel:Lerp(target, math.min(1, dt * 8))
            
            local moveVector = vel * dt
            
            -- RAYCAST COLLISION (ANTI TEMBUS TEMBOK)
            local rayParams = RaycastParams.new()
            rayParams.FilterDescendantsInstances = {fakeLagV2Part, lp.Character}
            rayParams.FilterType = Enum.RaycastFilterType.Exclude
            -- Lakukan raycast dari posisi saat ini sejauh moveVector
            local hit = workspace:Raycast(cCFrame.Position, moveVector, rayParams)
            
            if hit then
                -- Jika menabrak, pindah hanya sampai titik tabrakan (dengan sedikit offset agar tidak nyangkut)
                local safeDistance = math.max(0, (hit.Position - cCFrame.Position).Magnitude - 0.5)
                cCFrame = cCFrame + (moveVector.Unit * safeDistance)
                vel = Vector3.new(0,0,0) -- Stop velocity saat nabrak
            else
                cCFrame = cCFrame + moveVector
            end

            if fakeLagV2Part then
                fakeLagV2Part.CFrame = CFrame.new(cCFrame.Position) * rotation
                cam.CFrame = fakeLagV2Part.CFrame
            end
        end)
        
        -- Loop Freeze Player Position (Like Fake Lag V1)
        fakeLagV2Conn = RunService.Heartbeat:Connect(function()
            if not VD.FakeLagV2 then return end
            local c = lp.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if r and fakeLagV2FrozenCFrame then
                r.CFrame = fakeLagV2FrozenCFrame
            end
        end)
        
        if playerInfoLabel then
            playerInfoLabel.Text = "⚡ Fake Lag V2 (Blink): ON"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    else
        -- Clean up loops
        if fakeLagV2Conn then fakeLagV2Conn:Disconnect() fakeLagV2Conn = nil end
        if fakeLagV2RenderConn then fakeLagV2RenderConn:Disconnect() fakeLagV2RenderConn = nil end
        
        -- Teleport character to ground properly (Tidak spawn di atas)
        if hrp and fakeLagV2Part then
            local rx, ry, rz = fakeLagV2Part.CFrame:ToEulerAnglesYXZ()
            local startPos = fakeLagV2Part.CFrame.Position
            
            -- Downward Raycast untuk mencari lantai
            local downRayParams = RaycastParams.new()
            downRayParams.FilterDescendantsInstances = {lp.Character, fakeLagV2Part}
            downRayParams.FilterType = Enum.RaycastFilterType.Exclude
            local groundHit = workspace:Raycast(startPos, Vector3.new(0, -500, 0), downRayParams)
            
            local finalPos = startPos
            if groundHit then
                local hipHeight = 2
                if char and char:FindFirstChild("Humanoid") then
                    hipHeight = char.Humanoid.HipHeight > 0 and char.Humanoid.HipHeight or 2
                end
                -- Set posisi di atas lantai yang di-hit
                finalPos = groundHit.Position + Vector3.new(0, hipHeight + (hrp.Size.Y/2), 0)
            end
            
            hrp.CFrame = CFrame.new(finalPos) * CFrame.Angles(0, ry, 0)
        end
        
        -- Clean up Freecam
        if fakeLagV2Part then fakeLagV2Part:Destroy() fakeLagV2Part = nil end
        
        cam.CameraType = fakeLagV2OriginalCamType or Enum.CameraType.Custom
        if fakeLagV2OriginalCamSubject then
            cam.CameraSubject = fakeLagV2OriginalCamSubject
        elseif char and char:FindFirstChild("Humanoid") then
            cam.CameraSubject = char.Humanoid
        end
        
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        fakeLagV2FrozenCFrame = nil
        
        if playerInfoLabel then
            playerInfoLabel.Text = "⚡ Fake Lag V2: OFF (Teleported!)"
            task.delay(2, function() if playerInfoLabel then playerInfoLabel.Text = "Player Info: -" end end)
        end
    end
end

