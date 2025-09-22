local Keybinds = {
    Dash = Enum.KeyCode.Q,
    Parry = Enum.KeyCode.F,
    HeavyAttack = Enum.UserInputType.MouseButton2,
    LightAttack = Enum.UserInputType.MouseButton1,
    Block = Enum.UserInputType.MouseButton2,
}

function  Keybinds.GetKeybinds()
    return Keybinds
end

return Keybinds