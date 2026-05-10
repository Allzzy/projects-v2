local VirtualUser = game:GetService('VirtualUser')
lp.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local playerGui = lp:WaitForChild("PlayerGui")

-- FIX: Gunakan gethui() (fitur executor Xeno) agar UI kebal dan muncul di atas ESC menu
local guiParent
if type(gethui) == "function" then
    guiParent = gethui()
else
    guiParent = playerGui
end
