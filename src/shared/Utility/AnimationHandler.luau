local AnimationHandler = {}

export type AnimationSettings = {
	Priority: Enum.AnimationPriority?,
	Looped: boolean?,
	Speed: number?,
	Weight: number?,
}

local playingAnimations = {}
local loadedAnimations = {}

function AnimationHandler.Load(char, pathToAnimation, settings: AnimationSettings?)
	local AnimationInstance = pathToAnimation or error("No animation instance provided")

	local AnimationName = AnimationInstance.Name

	if loadedAnimations[char] == nil then
		loadedAnimations[char] = {}
	end

	if loadedAnimations[char][AnimationName] then
		return loadedAnimations[char][AnimationName]
	end

	local Animator = char:FindFirstChildOfClass("Humanoid"):FindFirstChildOfClass("Animator")

	local animTrack = Animator:LoadAnimation(AnimationInstance)

	loadedAnimations[char][AnimationName] = animTrack
	return animTrack
end

function AnimationHandler.Play(char, pathToAnimation, settings: AnimationSettings?)
	local AnimationInstance = pathToAnimation or error("No animation instance provided")

	local AnimationName = AnimationInstance.Name

	if playingAnimations[char] == nil then
		playingAnimations[char] = {}
	end

	if playingAnimations[char][AnimationName] then
		print("Animation already playing: " .. AnimationName)
		return playingAnimations[char][AnimationName]
	end

	local animTrack = AnimationHandler.Load(char, AnimationInstance, settings)

	if settings then
		if settings.Priority then
			animTrack.Priority = settings.Priority
		end
		if settings.Looped ~= nil then
			animTrack.Looped = settings.Looped
		end
		if settings.Speed then
			animTrack:AdjustSpeed(settings.Speed)
		end
		if settings.Weight then
			animTrack:AdjustWeight(settings.Weight)
		end
	end

	print("Playing animation: " .. AnimationName)

	animTrack:Play()
	playingAnimations[char][AnimationName] = animTrack
	print(animTrack.IsPlaying)
	animTrack.Stopped:Connect(function()
		playingAnimations[char][AnimationName] = nil
	end)

	return animTrack
end

function AnimationHandler.Stop(char, pathToAnimation)
	local AnimationInstance = pathToAnimation or error("No animation instance provided")

	local AnimationName = AnimationInstance.Name

	if playingAnimations[char] == nil then
		playingAnimations[char] = {}
		return
	end

	if not playingAnimations[char][AnimationName] then
		return
	end

	local animTrack = playingAnimations[char][AnimationName]
	animTrack:Stop()
	playingAnimations[char][AnimationName] = nil
end

function AnimationHandler.UnloadAll(char)
	for AnimationName, animTrack in pairs(loadedAnimations[char] or {}) do
		if animTrack.IsPlaying then
			animTrack:Stop()
		end
		animTrack:Destroy()
		loadedAnimations[char][AnimationName] = nil
	end
end

return AnimationHandler
