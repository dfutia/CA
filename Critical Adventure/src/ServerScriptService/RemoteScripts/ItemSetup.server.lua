local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.ItemSetup

remote.OnServerEvent:Connect(function(player,item)
	local process = false
	for index, check in pairs(game.Workspace.Arsenals:GetChildren()) do
		if (player.Character.Torso.Position-check.Base.Position).magnitude <= 30 then
			process = true
		end
	end 
	if player.Character:FindFirstChild("Spawned") then
		process = true
	end
	if process == true then
		if item == "ClearPassiveItems" or item == "ClearActiveItems" then
			if item == "ClearPassiveItems" then
				for index, child in pairs(player.Character.PassiveItems:GetChildren()) do
					if child.ClassName == "Script" then
						local char = player.Character
						local stats = child.Stats.Value
						char.Stats.MinDamage.Value = char.Stats.MinDamage.Value - stats.Damage.Value
						char.Stats.MaxDamage.Value = char.Stats.MaxDamage.Value - stats.Damage.Value
						char.Stats.MinDamage.Value = char.Stats.MinDamage.Value - stats.MinDamage.Value
						char.Stats.MaxDamage.Value = char.Stats.MaxDamage.Value - stats.MaxDamage.Value
						char.Stats.Defense.Value = char.Stats.Defense.Value - stats.Defense.Value
						char.Stats.Health.Value = char.Stats.Health.Value - stats.Health.Value
						char.Humanoid.MaxHealth = char.Humanoid.MaxHealth - stats.Health.Value
						char.Humanoid.Health = char.Humanoid.MaxHealth
						char.Stats.Shield.Value = char.Stats.Shield.Value - stats.Shield.Value
						char.Stats.Speed.Value = char.Stats.Speed.Value - stats.Speed.Value
						char.Humanoid.WalkSpeed =  char.Stats.Speed.Value
						char.Stats.Jump.Value = char.Stats.Jump.Value - stats.Jump.Value
						char.Humanoid.JumpPower =  char.Stats.Jump.Value
						char.Stats.Mana.Value = char.Stats.Mana.Value - stats.Mana.Value
						char.Stats.Magic.Value = char.Stats.Magic.Value - stats.Magic.Value
						char.Stats.CriticalChance.Value = char.Stats.CriticalChance.Value - stats.CriticalChance.Value
						player.Character.Stats.EffectChances.Burn.Value = player.Character.Stats.EffectChances.Burn.Value - stats.EffectChances.Burn.Value
						child:Destroy()
					end
					player.PlayerData.Inventory[child.Name].Value = false
				end
				remote:FireClient(player,"ClearPassiveItems")
				print("Clearing passive items")
			elseif item == "ClearActiveItems" then
				for index, child in pairs(player.Character.ActiveItems:GetChildren()) do
					if child.ClassName == "Script" then
						child:Destroy()
					end
					for index, getitem in pairs(player.PlayerData.Inventory:GetChildren()) do
						if getitem.Name == child.Name then
							getitem.Value = false
						end
					end
				end
				remote:FireClient(player,"ClearActiveItems")
				print("Clearing active items")
			end
		else
			if player.PlayerData.Inventory:FindFirstChild(item) then
				local passivecount = 0
				local activecount = 0
				for index, child in pairs(player.Character.PassiveItems:GetChildren()) do
					if child.ClassName == "Script" then
						passivecount = passivecount + 1
					end
				end
				for index, child in pairs(player.Character.ActiveItems:GetChildren()) do
					if child.ClassName == "Script" then
						activecount = activecount + 1
					end
				end
				if game.ReplicatedStorage.Items.PassiveItems:FindFirstChild(item) and passivecount < 3 then
					if player.Character.PassiveItems:FindFirstChild(item) == nil then
						local getitem = game.ReplicatedStorage.Items.PassiveItems[item].ItemScript:Clone()
						getitem.Name = item
						getitem.Parent = player.Character.PassiveItems
						--
						player.Character.Stats.MinDamage.Value = player.Character.Stats.MinDamage.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.Damage.Value
						player.Character.Stats.MaxDamage.Value = player.Character.Stats.MaxDamage.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.Damage.Value
						player.Character.Stats.MinDamage.Value = player.Character.Stats.MinDamage.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.MinDamage.Value
						player.Character.Stats.MaxDamage.Value = player.Character.Stats.MaxDamage.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.MaxDamage.Value
						player.Character.Stats.Defense.Value = player.Character.Stats.Defense.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.Defense.Value
						player.Character.Humanoid.MaxHealth = player.Character.Humanoid.MaxHealth + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.Health.Value
						player.Character.Humanoid.Health = player.Character.Humanoid.MaxHealth
						player.Character.Stats.Shield.Value = player.Character.Stats.Shield.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.Shield.Value
						player.Character.Stats.Speed.Value = player.Character.Stats.Speed.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.Speed.Value
						player.Character.Humanoid.WalkSpeed =  player.Character.Stats.Speed.Value
						player.Character.Stats.Jump.Value = player.Character.Stats.Jump.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.Jump.Value
						player.Character.Humanoid.JumpPower =  player.Character.Stats.Jump.Value
						player.Character.Stats.Mana.Value = player.Character.Stats.Mana.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.Mana.Value
						player.Character.Stats.Magic.Value = player.Character.Stats.Magic.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.Magic.Value
						player.Character.Stats.CriticalChance.Value = player.Character.Stats.CriticalChance.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.CriticalChance.Value
						player.Character.Stats.EffectChances.Burn.Value = player.Character.Stats.EffectChances.Burn.Value + game.ReplicatedStorage.Items.PassiveItems[item].ItemStats.EffectChances.Burn.Value
						--
						remote:FireClient(player,getitem)
						player.PlayerData.Inventory[item].Value = true
					end
				elseif game.ReplicatedStorage.Items.ActiveItems:FindFirstChild(item) and activecount < 3 then
					if player.Character.ActiveItems:FindFirstChild(item) == nil then
						local getitem = game.ReplicatedStorage.Items.ActiveItems[item].ItemScript:Clone()
						getitem.Name = item
						getitem.Parent = player.Character.ActiveItems
						remote:FireClient(player,getitem)
						for index, child in pairs(player.PlayerData.Inventory:GetChildren()) do
							if child.Name == getitem.Name then
								child.Value = true
							end
						end
					end
				end
			end
		end
	end
end)