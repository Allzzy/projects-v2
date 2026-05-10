-- Jangan matikan ScreenGui saat menu terbuka (itu bikin UI "hilang").
-- DisplayOrder hanya mengatur urutan antar ScreenGui di PlayerGui; menu pause Roblox (CoreGui)
-- dirender di layer terpisah dan di klien resmi biasanya tetap di atas—bukan bug script ini.
TOP_DISPLAY_ORDER = 2147483647
local function refreshScriptGuiDisplayOrder()
    pcall(function()
        if screenGui and screenGui.Parent then screenGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if tpMenuGui and tpMenuGui.Parent then tpMenuGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if vdMenuGui and vdMenuGui.Parent then vdMenuGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if executorMenuGui and executorMenuGui.Parent then executorMenuGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if savedScriptsGui and savedScriptsGui.Parent then savedScriptsGui.DisplayOrder = TOP_DISPLAY_ORDER end
        if freecamGui and freecamGui.Parent then freecamGui.DisplayOrder = TOP_DISPLAY_ORDER end
    end)
end
GuiService.MenuOpened:Connect(refreshScriptGuiDisplayOrder)
GuiService.MenuClosed:Connect(refreshScriptGuiDisplayOrder)

print("✅ Script loaded v5 FIXED FULL | Anti-Fling AUTO aktif | Jerk Tool included | PlayerGui DisplayOrder refresh on menu")