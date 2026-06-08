local DataStoreService=game:GetService("DataStoreService")
local playerData=DataStoreService:GetDataStore("CriticalAdventure")
local classesList={}

local defaultData={
	Stats={TimePlayed = 0, Level=0, EXP = 0, Gold=0, RP = 0, LevelUpPoints = 0, Damage = 0, Health = 0, Shield = 0, Mana = 0, Magic = 0, CombatStyle = 0}, 
	Inventory={}}
local sessionData={}

local updateData=game.ReplicatedStorage.Remotes.UpdateData
updateData.OnServerEvent:connect(function(player)
	Save(player)
end)

function dataStoreRetry(dataStoreFunction)
	local tries = 0	
	local success = true
	local data = nil
	repeat
		tries = tries + 1
		success = pcall(function() data = dataStoreFunction() end)
		if not success then wait(1) end
	until tries == 3 or success
	if not success then
		error('Could not access DataStore! Warn players that their data might not get saved!')
	end
	return success, data
end

function Load(player)
	return dataStoreRetry(function()
		return playerData:GetAsync(player.UserId)
	end)
end

function Save(player)
	local pst=player:WaitForChild("PlayerData")
	local clsist={}
	local inventorylist={}
	for _,p in ipairs(pst.Inventory:GetChildren()) do
		if p.ClassName == "BoolValue" then
			table.insert(inventorylist,p.Name)
		end
	end
	local sds={
		Stats={TimePlayed = pst.Stats.TimePlayed.Value, 
				Level = pst.Stats.Level.Value, 
				EXP = pst.Stats.EXP.Value, 
				Gold = pst.Stats.Gold.Value, 
				RP = pst.Stats.RP.Value,
				Damage = pst.Stats.Damage.Value,
				Health = pst.Stats.Health.Value,
				Shield = pst.Stats.Shield.Value,
				Mana = pst.Stats.Mana.Value,
				Magic = pst.Stats.Magic.Value,
				CombatStyle = pst.Stats.CombatStyle.Value,},
				LevelUpPoints = pst.Stats.LevelUpPoints.Value, 
				Inventory=inventorylist}
	sessionData[player]=sds
	if pst.Stats.TimePlayed.Value==0 then return end
	print(player.Name.."'s data saved!")
	if sessionData[player]~=nil then
		return dataStoreRetry(function()
			return playerData:SetAsync(player.UserId,sessionData[player])
		end)
	end
end

function setupPlayerData(player)
	local success, data = Load(player)	
	if not success then
		sessionData[player] = false
	else
		--print'success'
		if not data then
			sessionData[player] = defaultData
			Save(player)
			data=sessionData[player]
		else
			sessionData[player] = data
		end
	end	
	return data
end

function autosave()	
	while wait(60) do		
		for player, data in pairs(sessionData) do			
			Save(player)
		end	
	end
end

function findInTable(tabl,obj)
	for _,p in ipairs(tabl) do
		if p==obj then
			return p
		end
	end
	return nil
end

--[[local getData=game.ReplicatedStorage.Remotes.GetData
local function setupPD(player)
	local dddata=setupPlayerData(player)
	if dddata==nil then
		repeat wait()
			dddata=setupPlayerData(player)
		until dddata~=nil
	end
	return dddata
end
getData.OnServerInvoke = setupPD]]

function updatestats(player)
	local char = player.Character
	if char ~= nil then
		if char:FindFirstChild("Health") then
			char.Health:Destroy()
		end
		local sparepoints = 0
		local usedpoints = player.leaderstats.Damage.Value+player.leaderstats.Health.Value+player.leaderstats.Shield.Value+player.leaderstats.Mana.Value+player.leaderstats.Magic.Value
		if player:WaitForChild("leaderstats").Level.Value*2 > usedpoints then
			sparepoints = player:WaitForChild("leaderstats").Level.Value*2 - usedpoints
			print("spare = "..sparepoints.."")
		end
		player.leaderstats.LevelUpPoints.Value=sparepoints
		char.Stats.MinDamage.Value = 5+player:WaitForChild("leaderstats").Damage.Value
		char.Stats.MaxDamage.Value = 10+(player:WaitForChild("leaderstats").Damage.Value*2)
		char.Stats.Defense.Value = 0
		char.Stats.Shield.Value = 20*player:WaitForChild("leaderstats").Shield.Value
		char.Stats.CurrentShield.Value = char.Stats.Shield.Value
		char.Stats.Mana.Value = 100+20*player:WaitForChild("leaderstats").Mana.Value
		char.Stats.CurrentMana.Value = char.Stats.Mana.Value
		char.Stats.Magic.Value = 10+2*player:WaitForChild("leaderstats").Magic.Value
		char.Humanoid.MaxHealth = 100+50*player:WaitForChild("leaderstats").Health.Value
		char.Humanoid.Health = char.Humanoid.MaxHealth
		char.Humanoid.WalkSpeed = 30
		char.Stats.Speed.Value = 30
		char.Humanoid.JumpPower = 50
		char.Stats.Jump.Value = 50
		for index, child in pairs(player.Character.PassiveItems:GetChildren()) do
			if child.ClassName == "Script" then
				local char = player.Character
				local stats = child.Stats.Value
				char.Stats.MinDamage.Value = char.Stats.MinDamage.Value + stats.Damage.Value
				char.Stats.MaxDamage.Value = char.Stats.MaxDamage.Value + stats.Damage.Value
				char.Stats.MinDamage.Value = char.Stats.MinDamage.Value + stats.MinDamage.Value
				char.Stats.MaxDamage.Value = char.Stats.MaxDamage.Value + stats.MaxDamage.Value
				char.Stats.Defense.Value = char.Stats.Defense.Value + stats.Defense.Value
				char.Stats.Mana.Value = char.Stats.Mana.Value + stats.Mana.Value
				char.Stats.Magic.Value = char.Stats.Magic.Value + stats.Magic.Value
				char.Humanoid.MaxHealth = char.Humanoid.MaxHealth + stats.Health.Value
				char.Humanoid.Health = char.Humanoid.MaxHealth
				char.Stats.Shield.Value = char.Stats.Shield.Value + stats.Shield.Value
				char.Stats.Speed.Value = char.Stats.Speed.Value + stats.Speed.Value
				char.Humanoid.WalkSpeed =  char.Stats.Speed.Value
				char.Stats.Jump.Value = char.Stats.Jump.Value + stats.Jump.Value
				char.Humanoid.JumpPower =  char.Stats.Jump.Value
			end
		end
	end
end

game.Players.PlayerAdded:connect(function(player)
	local pds=script.PlayerData:Clone()
	pds.Parent=player
	local dddata=setupPlayerData(player)
	if dddata==nil then
		repeat wait()
			dddata=setupPlayerData(player)
		until dddata~=nil
	end
	local pst=pds.Stats
	pst.TimePlayed.Value=dddata.Stats.TimePlayed
	pst.Level.Value=dddata.Stats.Level
	pst.EXP.Value=dddata.Stats.EXP
	pst.Gold.Value=dddata.Stats.Gold
	pst.RP.Value=dddata.Stats.RP
	pst.LevelUpPoints.Value=dddata.Stats.LevelUpPoints
	pst.CombatStyle.Value=dddata.Stats.CombatStyle
	pst.Damage.Value=dddata.Stats.Damage
	pst.Health.Value=dddata.Stats.Health
	pst.Shield.Value=dddata.Stats.Shield
	pst.Mana.Value=dddata.Stats.Mana
	pst.Magic.Value=dddata.Stats.Magic
	for _,p in ipairs(dddata.Inventory) do
		local iobject=Instance.new("BoolValue",pds.Inventory)
		iobject.Name=p
	end
	local tag = Instance.new("IntValue")
	tag.Name = "Loaded"
	tag.Parent = pds.Inventory
	-- ok time to keep em fresh and updated!
	player:WaitForChild("leaderstats").Level.Value=dddata.Stats.Level
	player:WaitForChild("leaderstats").EXP.Value=dddata.Stats.EXP
	player:WaitForChild("leaderstats").Gold.Value=dddata.Stats.Gold
	player:WaitForChild("leaderstats").RP.Value=dddata.Stats.RP
	player:WaitForChild("leaderstats").Damage.Value=dddata.Stats.Damage
	player:WaitForChild("leaderstats").Health.Value=dddata.Stats.Health
	player:WaitForChild("leaderstats").Shield.Value=dddata.Stats.Shield
	player:WaitForChild("leaderstats").Mana.Value=dddata.Stats.Mana
	player:WaitForChild("leaderstats").Magic.Value=dddata.Stats.Magic
	player:WaitForChild("leaderstats").CombatStyle.Value=dddata.Stats.CombatStyle
	local sparepoints = 0
	local usedpoints = player:WaitForChild("leaderstats").Damage.Value+player:WaitForChild("leaderstats").Health.Value+player:WaitForChild("leaderstats").Shield.Value+player:WaitForChild("leaderstats").Mana.Value+player:WaitForChild("leaderstats").Magic.Value
	if player:WaitForChild("leaderstats").Level.Value*2 > usedpoints then
		sparepoints = player:WaitForChild("leaderstats").Level.Value*2 - usedpoints
		print("spare = "..sparepoints.."")
		--char.Stats.LevelUpPoints.Value = sparepoints
	end
	player:WaitForChild("leaderstats").LevelUpPoints.Value=sparepoints
	updatestats(player)
	--[==[badge manager
	pst.Wins.Changed:connect(function()
		if pst.Wins.Value >= 10 then -- Advance
			local badgeservice=game:GetService("BadgeService")
			badgeservice:AwardBadge(player.userId, 456649986)
			print("badge given")
		end
		if pst.Wins.Value >= 50 then -- Elite
			local badgeservice=game:GetService("BadgeService")
			badgeservice:AwardBadge(player.userId, 456650496)
			print("badge given")
		end
		if pst.Wins.Value >= 100 then -- Master
			local badgeservice=game:GetService("BadgeService")
			badgeservice:AwardBadge(player.userId, 474525802)
			print("badge given")
		end
	end)]==]
	-- stay updated!!
	player.leaderstats.Level.Changed:connect(function()
		if player.leaderstats.Level.Value > game.ServerScriptService.LevelCap.Value then
			player.leaderstats.Level.Value = game.ServerScriptService.LevelCap.Value
			player.leaderstats.EXP.Value = 0
			pst.EXP.Value=0
			player:WaitForChild("leaderstats").Damage.Value = 0
			player:WaitForChild("leaderstats").Shield.Value = 0
			player:WaitForChild("leaderstats").Health.Value = 0
			player:WaitForChild("leaderstats").Mana.Value = 0
			player:WaitForChild("leaderstats").Magic.Value = 0
		end
		pst.Level.Value=player.leaderstats.Level.Value
		updatestats(player)
	end)
	player.leaderstats.EXP.Changed:connect(function()
		pst.EXP.Value=player.leaderstats.EXP.Value
	end)
	player.leaderstats.Gold.Changed:connect(function()
		pst.Gold.Value=player.leaderstats.Gold.Value
	end)
	player.leaderstats.RP.Changed:connect(function()
		pst.RP.Value=player.leaderstats.RP.Value
	end)
	player.leaderstats.LevelUpPoints.Changed:connect(function()
		pst.LevelUpPoints.Value=player.leaderstats.LevelUpPoints.Value
	end)
	player.leaderstats.CombatStyle.Changed:connect(function()
		pst.CombatStyle.Value=player.leaderstats.CombatStyle.Value
	end)
	player.leaderstats.Damage.Changed:connect(function()
		pst.Damage.Value=player.leaderstats.Damage.Value
		updatestats(player)
	end)
	player.leaderstats.Health.Changed:connect(function()
		pst.Health.Value=player.leaderstats.Health.Value
		updatestats(player)
	end)
	player.leaderstats.Shield.Changed:connect(function()
		pst.Shield.Value=player.leaderstats.Shield.Value
		updatestats(player)
	end)
	player.leaderstats.Mana.Changed:connect(function()
		pst.Mana.Value=player.leaderstats.Mana.Value
		updatestats(player)
	end)
	player.leaderstats.Magic.Changed:connect(function()
		pst.Magic.Value=player.leaderstats.Magic.Value
		updatestats(player)
	end)
	player.CharacterAdded:Connect(function(char)
		print("Update stats on respawn")
		updatestats(player)
	end)
	while wait(1) do
		pst.TimePlayed.Value=pst.TimePlayed.Value+1
	end
end)

game.Players.PlayerRemoving:connect(function(player)
	Save(player)
	sessionData[player]=nil
end)

spawn(autosave)