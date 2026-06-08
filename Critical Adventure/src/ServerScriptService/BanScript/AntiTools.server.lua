game.Players.PlayerAdded:connect(function(player)
	player.CharacterAdded:connect(function()
		player.Backpack.ChildAdded:connect(function(object)
			if (object.Name=="Delete" or object.Name=="Drag" or object.Name=="Clone" or object.Name=="Move") and findInTable(admins, player.Name)==false then
				player:Kick("You had something you weren't supposed to")
			end			
			local totalobj=0
			for _, objects in pairs(player.Backpack:GetChildren()) do
				totalobj=totalobj+1
			end
			if totalobj>6 then
				player.Character.Humanoid.Health=0
				sendmessage(player, "You were killed due to having too many items")
			end
			sendmessage(player, "Changed")
		end)
	end)
	player:WaitForChild("leaderstats")
	local oldvalue=0
	player.leaderstats.Points.Changed:connect(function(new)
		if new-oldvalue>60 then
			player.leaderstats.Points.Value=oldvalue
			sendmessage(player, "Dont be changing your points boi")
		end
		oldvalue=player.leaderstats.Points.Value
	end)
	local oldvaluew=0
	player.leaderstats.Wipeouts.Changed:connect(function(new)
		if new-oldvaluew>1 then
			player.leaderstats.Wipeouts.Value=oldvaluew
			sendmessage(player, "Dont be changing your wipeouts boi")
		end
		oldvaluew=player.leaderstats.Wipeouts.Value
	end)
end)