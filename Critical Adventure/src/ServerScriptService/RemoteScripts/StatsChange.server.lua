local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.StatsChange

remote.OnServerEvent:Connect(function(player,stat,style)
	if stat == "CombatStyle" then
		if (style.Base.Position-player.Character.HumanoidRootPart.Position).magnitude <= 20 then
			player:WaitForChild("leaderstats").CombatStyle.Value = style.CombatStyle.Value
		end
	elseif stat == "Level" then
		if player:WaitForChild("leaderstats").Level.Value < game.ServerScriptService.LevelCap.Value then
			if player:WaitForChild("leaderstats").EXP.Value >= (20+20*player:WaitForChild("leaderstats").Level.Value) then
				local eff = game.ReplicatedStorage.Effects.LevelUpEffect:Clone()
				eff.Parent = player.Character.Torso
				game.Debris:AddItem(eff,5)
				local level = player:WaitForChild("leaderstats").Level.Value
				player:WaitForChild("leaderstats").Level.Value = player:WaitForChild("leaderstats").Level.Value + 1
				player:WaitForChild("leaderstats").LevelUpPoints.Value = player:WaitForChild("leaderstats").LevelUpPoints.Value + 2
				--print("Result: "..player:WaitForChild("leaderstats").EXP.Value.." - "..(20+20*level).." = "..player:WaitForChild("leaderstats").EXP.Value - (20+20*level).."")
				player:WaitForChild("leaderstats").EXP.Value = player:WaitForChild("leaderstats").EXP.Value - (30+30*level)
			end
		elseif player:WaitForChild("leaderstats").Level.Value >= game.ServerScriptService.LevelCap.Value then
			player:WaitForChild("leaderstats").Level.Value = game.ServerScriptService.LevelCap.Value
			player:WaitForChild("leaderstats").EXP.Value = 0
		end
	elseif stat == "Reset" then
		if player:WaitForChild("leaderstats").RP.Value >= (player:WaitForChild("leaderstats").Level.Value*10) then
			player:WaitForChild("leaderstats").RP.Value = player:WaitForChild("leaderstats").RP.Value - (player:WaitForChild("leaderstats").Level.Value*10)
			player:WaitForChild("leaderstats").Damage.Value = 0
			player:WaitForChild("leaderstats").Shield.Value = 0
			player:WaitForChild("leaderstats").Health.Value = 0
			player:WaitForChild("leaderstats").Mana.Value = 0
			player:WaitForChild("leaderstats").Magic.Value = 0
		end
	end
	if stat ~= "Level" and stat ~= "CombatStyle" and stat ~= "Reset" and player:WaitForChild("leaderstats").LevelUpPoints.Value > 0 then
        player:WaitForChild("leaderstats").LevelUpPoints.Value = player:WaitForChild("leaderstats").LevelUpPoints.Value - 1
        player.leaderstats:FindFirstChild(stat).Value = player.leaderstats:FindFirstChild(stat).Value + 1
	end
end)