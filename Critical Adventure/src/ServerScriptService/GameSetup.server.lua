for index, child in pairs(game.Workspace.Enemies:GetDescendants()) do
	if child.Name == "Enemy" then
		local newsetup = game.ServerStorage.Setup:Clone()
		newsetup.Parent = child
	end
end
for index, folder in pairs(game.Workspace.MaterialGivers:GetChildren()) do
	if folder.Name == "Healthy Apple" then
		for index, child in pairs(folder:GetChildren()) do
			local newsetup = game.ServerStorage.MaterialGivers[folder.Name]:Clone()
			newsetup.Parent = child.Giver
		end
	end
end

function newchar(player) 
	if player.Character == nil then return end 
	if player.Character:findFirstChild("Humanoid") == nil then return end 
end 

function newplayer(nplayer) 
	local stats = script.leaderstats:Clone()
	stats.Parent = nplayer 
	for index, child in pairs(script:GetChildren()) do
		if child.Name ~= "leaderstats" then
			local stat = child:Clone()
			stat.Parent = stats
		end
	end
	nplayer.Changed:connect(function(property) 
		if property == "Character" then 
			newchar(nplayer) 
		end 
	end) 
end 

game.Players.PlayerAdded:connect(newplayer) 

pls = game.Players:GetPlayers() 
for i = 1, #pls do 
	newplayer(pls[i]) 
	newchar(pls[i]) 
end 