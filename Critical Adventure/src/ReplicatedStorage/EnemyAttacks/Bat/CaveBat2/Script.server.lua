local model = script.Parent
local duration = 1.6
local distance = 100
game.Debris:AddItem(model,10)

local TweenService = game:GetService("TweenService") 
local tweenInfo = TweenInfo.new(
    duration, -- Time
    Enum.EasingStyle.Linear, -- EasingStyle
    Enum.EasingDirection.Out, -- EasingDirection
    0, -- RepeatCount (when less than zero the tween will loop indefinitely)
    false, -- Reverses (tween will reverse once reaching it's goal)
    0 -- DelayTime
)

wait(0.5)

for index, child in pairs(model:GetDescendants()) do
	if child.Name == "Position" then
		coroutine.resume(coroutine.create(function()
			local blast = model.Projectile.Value:Clone()
			blast.Owner.Value = model.Owner.Value
			blast:SetPrimaryPartCFrame(child.CFrame)
			blast.Parent = model.Owner.Value.Holder.Value
			game.Debris:AddItem(blast,10)
			child:Destroy()
			
			blast.Base.CFrame = blast.Base.CFrame*CFrame.new(0,0,-distance)
			local tween = TweenService:Create(blast.Part, tweenInfo, {Position = blast.Base.Position})
			tween:Play()
			wait(duration)
			blast:Destroy()
		end))
	end
end

wait(1)
model:Destroy()