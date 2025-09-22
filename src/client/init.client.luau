

local Players = game:GetService("Players")

for _, script in script.controllers:GetChildren() do
    if script:IsA("ModuleScript") then
        local controller = require(script)

        if controller.new then
            print("Initializing " .. script.Name)
            controller = controller.new()
        end
    end
end