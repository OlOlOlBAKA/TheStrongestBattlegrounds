-- Niga

local plr = game.Players.LocalPlayer

local function OnCharacterAdded(char)
print("Script Is Running.")
print("Niga")
local humanoid = char:WaitForChild("Humanoid")
if humanoid then
humanoid.AnimationPlayed:Connect(function(animationTrack)
if animationTrack.Animation.AnimationId == "rbxassetid://12983333733" then
for _, animTrack in pairs(humanoid:GetPlayingAnimationTracks()) do
    animTrack:Stop()
end
local AnimAnim = Instance.new("Animation")

AnimAnim.AnimationId = "rbxassetid://77727115892579"

local Anim = humanoid:LoadAnimation(AnimAnim)

local startTime = 1.5
Anim:Play()
Anim.TimePosition = startTime
wait(1)
Anim:AdjustSpeed(3)
wait(0.5)
Anim:AdjustSpeed(1)
wait(1.5)
Anim:AdjustSpeed(4)
wait(0.5)
Anim:AdjustSpeed(1)
wait(0.5)
Anim:AdjustSpeed(5)
wait(0.3)
Anim:AdjustSpeed(1)
wait(3.5)
Anim:Stop()
end
end)
end
end

if plr.Character then
OnCharacterAdded(plr.Character)
end

plr.CharacterAdded:Connect(OnCharacterAdded)
