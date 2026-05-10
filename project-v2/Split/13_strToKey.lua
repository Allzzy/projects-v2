local function strToKey(str)
    if not str or str == "nil" or str == "" then return nil end
    str = tostring(str):gsub("Enum%.KeyCode%.", "")
    for _, v in pairs(Enum.KeyCode:GetEnumItems()) do
        if v.Name == str then return v end
    end
    return nil
end

local function keyStr(k)
    if k == nil then return "nil" end
    return tostring(k):gsub("Enum%.KeyCode%.", "")
end
