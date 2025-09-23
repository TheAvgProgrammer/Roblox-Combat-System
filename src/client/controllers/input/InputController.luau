local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local RS = game:GetService("ReplicatedStorage")

local Keybinds = require(script.Parent.Keybinds)
local Signal = require(RS.Packages.signal)

local InputController = {}
InputController.__index = InputController

function InputController.new()
	local self = setmetatable({}, InputController)

	self._signals = {}

	for action, _ in pairs(Keybinds) do
		self._signals[action .. "Activated"] = Signal.new()
		self._signals[action .. "Deactivated"] = Signal.new()
	end

	self.InputBeganConnection = UIS.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed then
			self:HandleInputBegan(input)
		end
	end)

	self.InputEndedConnection = UIS.InputEnded:Connect(function(input, gameProcessed)
		if not gameProcessed then
			self:HandleInputEnd(input)
		end
	end)

	return self
end

function InputController:HandleInputBegan(input)
	for action, key in pairs(Keybinds) do
		if input.KeyCode == key or input.UserInputType == key then
			self._signals[action .. "Activated"]:Fire()
		end
	end
end

function InputController:HandleInputEnd(input)
	for action, key in pairs(Keybinds) do
		if input.KeyCode == key or input.UserInputType == key then
			self._signals[action .. "Deactivated"]:Fire()
		end
	end
end

return InputController
