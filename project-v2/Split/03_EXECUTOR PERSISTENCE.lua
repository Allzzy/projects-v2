function saveExecutorScripts()
    pcall(function()
        writefile("teleport_executor_scripts.json", HttpService:JSONEncode(executorSavedScripts))
    end)
end

function loadExecutorScripts()
    pcall(function()
        if isfile("teleport_executor_scripts.json") then
            local data = HttpService:JSONDecode(readfile("teleport_executor_scripts.json"))
            if typeof(data) == "table" then executorSavedScripts = data end
        end
    end)
end
loadExecutorScripts()

-- Freecam
freecamEnabled = false
freecamGui = nil
freecamHotkey = nil
freecamConn = nil

-- TP Player Hotkey
tpPlayerHotkey = nil
isCapturingTpPlayerHotkey = false
capturingTpPlayerBtn = nil
