local function vdApplyFastVault()
    if vdVaultConn then vdVaultConn:Disconnect() vdVaultConn = nil end
    if not VD.FastVault then return end
    
    local function hookAnimations(char)
        local hum = char:WaitForChild("Humanoid", 5)
        local animator = hum and hum:WaitForChild("Animator", 5)
        if animator then
            vdVaultConn = animator.AnimationPlayed:Connect(function(track)
                local id = track.Animation and string.lower(track.Animation.AnimationId) or ""
                local name = string.lower(track.Name or "")
                if name:find("vault") or name:find("climb") or name:find("jump") or 
                   id:find("vault") or id:find("climb") or id:find("jump") then
                    task.wait(0.05)
                    track:AdjustSpeed(VD.FastVaultSpeed)
                end
            end)
        end
    end
    
    if lp.Character then hookAnimations(lp.Character) end
    lp.CharacterAdded:Connect(hookAnimations)
end
