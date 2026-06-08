script.Parent.Touched:connect(function(hit)
	if hit.Parent:FindFirstChild("Humanoid") and hit.Parent:FindFirstChild("Player") then
		local player = game.Players:GetPlayerFromCharacter(hit.Parent)
		if player.PlayerData.Inventory:FindFirstChild(script.Parent.ItemName.Value) == nil then
			local value = Instance.new("BoolValue")
			value.Name = script.Parent.ItemName.Value
			value.Parent = player.PlayerData.Inventory
			player.Character.ChestUnlocked:FireClient(player,script.Parent.Parent)
		end
	end
end)