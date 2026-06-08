local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.Shop

remote.OnServerEvent:Connect(function(player,option,item)
	local stats = player.leaderstats
	local cost = item.Cost.Value
	if option == "Buy1" then
		if stats.Gold.Value >= cost then
			stats.Gold.Value = stats.Gold.Value - cost
			for i = 1,1 do
				local value = Instance.new("BoolValue")
				value.Name = item.Name
				value.Parent = player.PlayerData.Inventory
			end
		end
	end
	if option == "Buy5" then
		if stats.Gold.Value >= cost*5 then
			stats.Gold.Value = stats.Gold.Value - cost*5
			for i = 1,5 do
				local value = Instance.new("BoolValue")
				value.Name = item.Name
				value.Parent = player.PlayerData.Inventory
			end
		end
	end
end)