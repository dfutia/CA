local model = script.Parent
local tier = model.Parent.Tier.Value-1
local enemy = "none"
local exp = 10*2^(tier)
local gold = 5*2^(tier)
local rp = 1*2^(tier)
local commondrop = model.Model.Value.Rewards.CommonDrop.Value
local raredrop = model.Model.Value.Rewards.RareDrop.Value
local debounce = false
local range = 16

local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.EnemyDefeated

model.EnemyLocation.Transparency = 1

function awarded(player,stat)
	local char = player.Character
	local statsvalue = player.leaderstats:findFirstChild(stat)
	local eff = game.ReplicatedStorage.Effects.Text:Clone()
	local velocity = Instance.new("BodyVelocity")
	velocity.MaxForce = Vector3.new(10*10^10, 10*10^10, 10*10^10)
	velocity.Velocity = Vector3.new(0,3,0)
	velocity.Parent = eff
	if stat == "EXP" then
		if player.leaderstats.Level.Value < game.ServerScriptService.LevelCap.Value then
			statsvalue.Value = statsvalue.Value + math.floor(exp)
			eff.Display.Text.TextColor3 = Color3.fromRGB(85, 170, 255)
			eff.Display.Text.Text = ("+"..exp.." EXP")
			eff.CFrame = char.Head.CFrame*CFrame.new(0,4,0)
			eff.Parent = game.Workspace
		end
	end
	if stat == "Gold" then
		statsvalue.Value = statsvalue.Value + math.floor(gold)
		eff.Display.Text.TextColor3 = Color3.fromRGB(245, 205, 48)
		eff.Display.Text.Text = ("+"..gold.." Gold")
		eff.CFrame = char.Head.CFrame*CFrame.new(0,2,0)
		eff.Parent = game.Workspace
	end
	if stat == "RP" then
		statsvalue.Value = statsvalue.Value + math.floor(rp)
		eff.Display.Text.TextColor3 = Color3.fromRGB(0, 245, 120)
		eff.Display.Text.Text = ("+"..rp.." Reputation")
		eff.CFrame = char.Head.CFrame
		eff.Parent = game.Workspace
	end
	game.Debris:AddItem(eff,2)
end

function punishment(player,stat)
	local char = player.Character
	local statsvalue = player.leaderstats:findFirstChild(stat)
	local eff = game.ReplicatedStorage.Effects.Text:Clone()
	local velocity = Instance.new("BodyVelocity")
	velocity.MaxForce = Vector3.new(10*10^10, 10*10^10, 10*10^10)
	velocity.Velocity = Vector3.new(0,3,0)
	velocity.Parent = eff
	if stat == "Gold" then
		statsvalue.Value = statsvalue.Value - gold
		eff.Display.Text.TextColor3 = Color3.fromRGB(255, 0, 0)
		eff.Display.Text.Text = ("-"..gold.." Gold")
		eff.CFrame = char.Head.CFrame*CFrame.new(0,2,0)
		eff.Parent = game.Workspace
	end
	if stat == "RP" then
		statsvalue.Value = statsvalue.Value - rp
		eff.Display.Text.TextColor3 = Color3.fromRGB(255, 0, 0)
		eff.Display.Text.Text = ("-"..(rp*2).." Reputation")
		eff.CFrame = char.Head.CFrame
		eff.Parent = game.Workspace
	end
	game.Debris:AddItem(eff,2)
end

model.CombatTrigger.OnServerEvent:Connect(function(player,mode)
	if (model.EnemyLocation.Position-player.Character.HumanoidRootPart.Position).magnitude <= 32 then
		if model.InCombat.Value == false and debounce == false then
			model.InCombat.Value = true
			debounce = true
			if mode == "Solo" then
				local char = player.Character
				
				enemy = model.Model.Value:Clone()
				enemy.MaxHealth.Value = 100*2^(tier)
				enemy.Health.Value = enemy.MaxHealth.Value
				enemy.Stats.Damage.Value = 10*2^(tier)
				local enemysetup = game.ReplicatedStorage.Enemy.Setup:Clone()
				enemysetup.Parent = enemy
				local folder = enemysetup.CombatFolder
				folder.Owner.Value = enemy
				enemy.Holder.Value = folder
				
				
				local tag = Instance.new("ObjectValue")
				tag.Name = char.Name
				tag.Value = char
				tag.Parent = enemy.TargetingList
				local holder = Instance.new("Folder")
				holder.Name = char.Name
				holder.Parent = folder
				
				enemy:SetPrimaryPartCFrame(model.EnemyLocation.CFrame*CFrame.Angles(0,math.random(1,360)*math.pi/180,0)*CFrame.new(0,-2,0)*CFrame.new(0,enemy.HumanoidRootPart.Size.Y/2,0))
				local symbol1 = game.ReplicatedStorage.Effects.Encountered:Clone()
				symbol1.Parent = enemy.Head
				game.Debris:AddItem(symbol1,1)
				enemy.Parent = script.Parent
				folder.Parent = game.Workspace

				local symbol2 = game.ReplicatedStorage.Effects.Encountered:Clone()
				symbol2.Parent = char.Head
				game.Debris:AddItem(symbol2,1)
				char.Combat.Targeting.Value = enemy
				char.InCombat.Value = true
				char.Targeting.Value = enemy
				game.ReplicatedStorage.Remotes.CombatTrigger:FireClient(player,enemy)
			elseif mode == "Public" then
				local char = player.Character
				char.HumanoidRootPart.CFrame = model.EnemyLocation.CFrame*CFrame.new(0,1,0)
				char.HumanoidRootPart.Anchored = true
				local border = game.ReplicatedStorage["Public Border"]:Clone()
				border:SetPrimaryPartCFrame(model.EnemyLocation.CFrame)
				border.Parent = model
				wait(5)
				if char.Humanoid.Health <= 0 then 
					border:Destroy()
					model.InCombat.Value = false
					debounce = false
				return end
				char.HumanoidRootPart.Anchored = false
				border:Destroy()
				enemy = model.Model.Value:Clone()
				enemy.MaxHealth.Value = 100*2^(tier)
				enemy.Health.Value = enemy.MaxHealth.Value
				enemy.Stats.Damage.Value = 10*2^(tier)
				local enemysetup = game.ReplicatedStorage.Enemy.Setup:Clone()
				enemysetup.Parent = enemy
				local folder = enemysetup.CombatFolder
				folder.Owner.Value = enemy
				enemy.Holder.Value = folder
				
				
				local tag = Instance.new("ObjectValue")
				tag.Name = char.Name
				tag.Value = char
				tag.Parent = enemy.TargetingList
				local holder = Instance.new("Folder")
				holder.Name = char.Name
				holder.Parent = folder
				local count = 1
				for index, child in pairs(game.Players:GetChildren()) do
					if (child.Character.HumanoidRootPart.Position-model.EnemyLocation.Position).magnitude <= range then
						if count < 4 and child.Character ~= char then
							count = count + 1
							enemy.MaxHealth.Value = enemy.MaxHealth.Value + enemy.MaxHealth.Value
							enemy.Health.Value = enemy.MaxHealth.Value
							local tag = Instance.new("ObjectValue")
							tag.Name = child.Name
							tag.Value = child.Character
							tag.Parent = enemy.TargetingList
							local holder = Instance.new("Folder")
							holder.Name = child.Name
							holder.Parent = folder
						end
					end
				end
				
				enemy:SetPrimaryPartCFrame(model.EnemyLocation.CFrame*CFrame.Angles(0,math.random(1,360)*math.pi/180,0)*CFrame.new(0,-2,0)*CFrame.new(0,enemy.HumanoidRootPart.Size.Y/2,0))
				local symbol1 = game.ReplicatedStorage.Effects.Encountered:Clone()
				symbol1.Parent = enemy.Head
				game.Debris:AddItem(symbol1,1)
				enemy.Parent = script.Parent
				folder.Parent = game.Workspace

				local symbol2 = game.ReplicatedStorage.Effects.Encountered:Clone()
				symbol2.Parent = char.Head
				game.Debris:AddItem(symbol2,1)
				char.Combat.Targeting.Value = enemy
				char.InCombat.Value = true
				char.Targeting.Value = enemy
				game.ReplicatedStorage.Remotes.CombatTrigger:FireClient(player,enemy)
				local count = 1
				for index, child in pairs(game.Players:GetChildren()) do
					if (child.Character.HumanoidRootPart.Position-model.EnemyLocation.Position).magnitude <= range then
						if count < 4 and child.Character ~= char then
							count = count + 1
							local symbol = game.ReplicatedStorage.Effects.Encountered:Clone()
							symbol.Parent = child.Character.Head
							game.Debris:AddItem(symbol,1)
							child.Character.Combat.Targeting.Value = enemy
							child.Character.InCombat.Value = true
							child.Character.Targeting.Value = enemy
							game.ReplicatedStorage.Remotes.CombatTrigger:FireClient(child,enemy)
						end
					end
				end
			elseif mode == "Party" then
				local char = player.Character
				char.HumanoidRootPart.CFrame = model.EnemyLocation.CFrame*CFrame.new(0,1,0)
				char.HumanoidRootPart.Anchored = true
				local border = game.ReplicatedStorage["Public Border"]:Clone()
				border:SetPrimaryPartCFrame(model.EnemyLocation.CFrame)
				border.Parent = model
				wait(5)
				if char.Humanoid.Health <= 0 then 
					border:Destroy()
					model.InCombat.Value = false
					debounce = false
				return end
				char.HumanoidRootPart.Anchored = false
				border:Destroy()
				enemy = model.Model.Value:Clone()
				enemy.MaxHealth.Value = 100*2^(tier)
				enemy.Health.Value = enemy.MaxHealth.Value
				enemy.Stats.Damage.Value = 10*2^(tier)
				local enemysetup = game.ReplicatedStorage.Enemy.Setup:Clone()
				enemysetup.Parent = enemy
				local folder = enemysetup.CombatFolder
				folder.Owner.Value = enemy
				enemy.Holder.Value = folder
				
				
				local tag = Instance.new("ObjectValue")
				tag.Name = char.Name
				tag.Value = char
				tag.Parent = enemy.TargetingList
				local holder = Instance.new("Folder")
				holder.Name = char.Name
				holder.Parent = folder
				local count = 1
				local party = nil
				for index, child in pairs(game.Workspace.Party:GetDescendants()) do
					if child.Name == char.Name and child.ClassName == "ObjectValue" then
						party = child.Parent
					end
				end
				if party ~= nil then
					for index, child in pairs(game.Players:GetChildren()) do
						if (child.Character.HumanoidRootPart.Position-model.EnemyLocation.Position).magnitude <= range then
							if count < 4 and child.Character ~= char and party:FindFirstChild(child.Name) then
								count = count + 1
								enemy.MaxHealth.Value = enemy.MaxHealth.Value + enemy.MaxHealth.Value
								enemy.Health.Value = enemy.MaxHealth.Value
								local tag = Instance.new("ObjectValue")
								tag.Name = child.Name
								tag.Value = child.Character
								tag.Parent = enemy.TargetingList
								local holder = Instance.new("Folder")
								holder.Name = child.Name
								holder.Parent = folder
							end
						end
					end
				end
				
				enemy:SetPrimaryPartCFrame(model.EnemyLocation.CFrame*CFrame.Angles(0,math.random(1,360)*math.pi/180,0)*CFrame.new(0,-2,0)*CFrame.new(0,enemy.HumanoidRootPart.Size.Y/2,0))
				local symbol1 = game.ReplicatedStorage.Effects.Encountered:Clone()
				symbol1.Parent = enemy.Head
				game.Debris:AddItem(symbol1,1)
				enemy.Parent = script.Parent
				folder.Parent = game.Workspace

				local symbol2 = game.ReplicatedStorage.Effects.Encountered:Clone()
				symbol2.Parent = char.Head
				game.Debris:AddItem(symbol2,1)
				char.Combat.Targeting.Value = enemy
				char.InCombat.Value = true
				char.Targeting.Value = enemy
				game.ReplicatedStorage.Remotes.CombatTrigger:FireClient(player,enemy)
				local count = 1
				local party = nil
				for index, child in pairs(game.Workspace.Party:GetDescendants()) do
					if child.Name == char.Name and child.ClassName == "ObjectValue" then
						party = child.Parent
					end
				end
				if party ~= nil then
					for index, child in pairs(game.Players:GetChildren()) do
						if (child.Character.HumanoidRootPart.Position-model.EnemyLocation.Position).magnitude <= range then
							if count < 4 and child.Character ~= char and party:FindFirstChild(child.Name) then
								count = count + 1
								local symbol = game.ReplicatedStorage.Effects.Encountered:Clone()
								symbol.Parent = child.Character.Head
								game.Debris:AddItem(symbol,1)
								child.Character.Combat.Targeting.Value = enemy
								child.Character.InCombat.Value = true
								child.Character.Targeting.Value = enemy
								game.ReplicatedStorage.Remotes.CombatTrigger:FireClient(child,enemy)
							end
						end
					end
				end
			end
		end
	end
end)

function enemydrop(player,drop)
	local value = Instance.new("BoolValue")
	value.Name = drop
	value.Parent = player.PlayerData.Inventory
end
function reward(player)
	awarded(player,"EXP")
	awarded(player,"Gold")
	awarded(player,"RP")
	local chance = math.random(1,5)
	if chance == 1 or chance == 2 then
		enemydrop(player,commondrop)
	elseif chance == 3 then
		enemydrop(player,raredrop)
	elseif chance == 4 then
		enemydrop(player,"Health Potion")
	end
	player.Character.InCombat.Value = false
end
model.ChildAdded:Connect(function(added)
	if added.Name == "EnemyDefeat" then
		print("An enemy has been slain, respawning")
		if added:FindFirstChildOfClass("ObjectValue") then
			for index, child in pairs(added:GetChildren()) do
				if child.Value ~= nil then
					local getplayer = game.Players:GetPlayerFromCharacter(child.Value)
					reward(getplayer)
					remote:FireClient(getplayer)
				end
			end
		end
		enemy = "none"
		--added:Destroy()
		wait(10)
		model.InCombat.Value = false
		debounce = false
	end
end)

function reset()
	if enemy.Holder.Value ~= nil then
		enemy.Holder.Value:Destroy()
	end
	if enemy ~= nil then
		enemy:Destroy()
	end
	enemy = "none"
	model.InCombat.Value = false
	debounce = false
end

model.PlayerDefeated.OnServerEvent:Connect(function(player)
	local char = player.Character
	if enemy ~= "none" and enemy:FindFirstChild("TargetingList") ~= nil then
		for index, child in pairs(enemy.TargetingList:GetDescendants()) do
			if child.Name == char.Name then
				print(""..child.Name.." has been defeated")
				punishment(player,"Gold")
				punishment(player,"RP")
				child:Destroy()
			end
		end
		if not enemy.TargetingList:FindFirstChildOfClass("ObjectValue") then
			reset()
		end
	end
end)
game.Players.PlayerRemoving:Connect(function(player)
	local nametag = player.Name
	if enemy ~= "none" and enemy:FindFirstChild("TargetingList") ~= nil then
		for index, child in pairs(enemy.TargetingList:GetDescendants()) do
			if child.Name == nametag then
				print(""..child.Name.." has been defeated")
				child:Destroy()
			end
		end
		if not enemy.TargetingList:FindFirstChildOfClass("ObjectValue") then
			reset()
		end
	end
end)