local RS = game:GetService("ReplicatedStorage")

local Keybinds = {
	Dash = Enum.KeyCode.Q,
	Parry = Enum.KeyCode.F,
	HeavyAttack = Enum.UserInputType.MouseButton2,
	LightAttack = Enum.UserInputType.MouseButton1,
	Block = Enum.UserInputType.MouseButton2,
}

function Keybinds.ChangeKeybind(action, newkey)
	if Keybinds[action] then
		Keybinds[action] = newkey
	end
end

return Keybinds
