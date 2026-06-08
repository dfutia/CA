local debounce = true
for index, child in pairs(script.Parent.Parent.Apples:GetChildren()) do
	child.Transparency = 1
end
wait(math.random(5,10))
debounce = false
for index, child in pairs(script.Parent.Parent.Apples:GetChildren()) do
	child.Transparency = 0
end
script.Parent.Touched:connect(function(hit)
	if hit.Parent:FindFirstChild("Humanoid") and hit.Parent:FindFirstChild("Player") and debounce == false then
		--[=[if hit.Parent:FindFirstChild("GiverDelay") then
			if hit.Parent.GiverDelay.Value == script.Parent then return end
		end
		local tag = Instance.new("ObjectValue")
		tag.Name = "GiverDelay"
		tag.Value = script.Parent
		tag.Parent = hit.Parent
		game.Debris:AddItem(tag,1)]=]
		debounce = true
		for index, child in pairs(script.Parent.Parent.Apples:GetChildren()) do
			child.Transparency = 1
		end
		local player = game.Players:GetPlayerFromCharacter(hit.Parent)
		local luck = math.random(1,10)
		if luck == 1 then
			for i = 1,math.random(4,6) do
				local value = Instance.new("BoolValue")
				value.Name = "Golden Apple"
				value.Parent = player.PlayerData.Inventory
			end
		else
			for i = 1,math.random(4,6) do
				local value = Instance.new("BoolValue")
				value.Name = "Healthy Apple"
				value.Parent = player.PlayerData.Inventory
			end
		end
		wait(math.random(60,120))
		debounce = false
		for index, child in pairs(script.Parent.Parent.Apples:GetChildren()) do
			child.Transparency = 0
		end
	end
end)