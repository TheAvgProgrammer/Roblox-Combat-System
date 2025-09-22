local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Keybinds = require(script.Parent.Keybinds)

local InputController = {}
InputController.__index = InputController

function InputController.new()
    local self = setmetatable({}, InputController)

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
    local keybinds = Keybinds.GetKeybinds()

    for action, key in pairs(keybinds) do
        if input.KeyCode == key or input.UserInputType == key then
            print(action .. " activated")
        end
    end
end

function InputController:HandleInputEnd(input)
    local keybinds = Keybinds.GetKeybinds()
    print(keybinds)
    for action, key in pairs(keybinds) do
        if input.KeyCode == key or input.UserInputType == key then
            print(action .. " deactivated")
        end
    end
end

return InputController