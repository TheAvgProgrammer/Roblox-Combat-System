local RS = game:GetService("ReplicatedStorage")

local Config = require(RS.Shared.config.MovementConfig)
local AnimationHandler = require(RS.Shared.Utility.AnimationHandler)

local Player = game:GetService("Players").LocalPlayer
local Character = Player.Character

local RunController = {}
RunController.__index = RunController

function RunController.Init()
	local Anim = RS.Animations.Movement.Run -- Could later index this based on character

	local self = setmetatable({}, RunController)
	self.RunSpeed = Config.RunSpeed
	self.JumpPower = Config.JumpPower
	self.MoveDirection = Vector3.new()
	self.AnimationSettings = {
		Priority = Enum.AnimationPriority.Action,
		Looped = true,
	}
	self.Animation = Anim
	self.Track = AnimationHandler.Load(Character, Anim, self.AnimationSettings)
	return self
end

function RunController:Update()
	local Humanoid = Character:FindFirstChildOfClass("Humanoid")
	if not Humanoid then
		return
	end

	local MoveVector = Humanoid.MoveDirection
	if MoveVector.Magnitude > 0 then
		if not self.Track.IsPlaying then
			print("Playing run animation")
			AnimationHandler.Play(Character, self.Animation, self.AnimationSettings)
		end
	else
		if self.Track.IsPlaying then
			AnimationHandler.Stop(Character, self.Animation)
		end
	end
end

return RunController
