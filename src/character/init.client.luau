local RunS = game:GetService("RunService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local character = player.Character

for _, script in pairs(script:GetChildren()) do
	if script:IsA("ModuleScript") then
		local module = require(script).Init()

		RunS.Heartbeat:Connect(function()
			if character and module.Update then
				module:Update(character)
			end
		end)

		RunS.RenderStepped:Connect(function()
			if character and module.RenderUpdate then
				module:RenderUpdate(character)
			end
		end)
	end
end
