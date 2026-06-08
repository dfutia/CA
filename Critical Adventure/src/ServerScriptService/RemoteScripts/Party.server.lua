local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.Party

remote.OnServerEvent:Connect(function(player,option,char)
	local getplayer = game.Players:GetPlayerFromCharacter(char)
	if option == "Invite" then
		local process = true
		for index, child in pairs(game.Workspace.Party:GetDescendants()) do
			if child.ClassName == "ObjectValue" and child.Name == char.Name then
				process = false
			elseif child.ClassName == "ObjectValue" and child.Name == player.Name then
				if child.Parent.Name ~= player.Name then
					process = false
				end
			end
		end
		if process == true then
			for index, find in pairs(char:GetChildren()) do
				if find.Name == "PartyInviteTicket" and find.Value == player.Character then return end
			end
			local inviteticket = Instance.new("ObjectValue")
			inviteticket.Name = "PartyInviteTicket"
			inviteticket.Value = player.Character
			inviteticket.Parent = char
			remote:FireClient(getplayer,"Invite",player.Character)
		elseif process == false then
			remote:FireClient(player,"InviteFailed")
		end
	elseif option == "Accept" or option == "Decline" then
		local process = true
		for index, child in pairs(game.Workspace.Party:GetDescendants()) do
			if child.ClassName == "ObjectValue" and child.Name == player.Name then
				process = false
			end
		end
		if process == true then
			local ticket = nil
			for index, search in pairs(player.Character:GetChildren()) do
				if search.Name == "PartyInviteTicket" and search.Value == char then
					ticket = search
				end
			end
			if ticket ~= nil then
				if ticket.Value == char then
					if option == "Accept" then
						if not game.Workspace.Party:FindFirstChild(char.Name) then
							local folder = Instance.new("Folder")
							folder.Name = char.Name
							folder.Parent = game.Workspace.Party
							local tag1 = Instance.new("ObjectValue")
							tag1.Name = char.Name
							tag1.Value = char
							tag1.Parent = folder
							local tag2 = Instance.new("ObjectValue")
							tag2.Name = player.Character.Name
							tag2.Value = player.Character
							tag2.Parent = folder
						elseif game.Workspace.Party:FindFirstChild(char.Name) then
							local count = 0
							for index, counting in pairs(game.Workspace.Party[char.Name]:GetChildren()) do
								if counting.ClassName == "ObjectValue" then
									count = count + 1
								end
							end
							if count >= 4 then return end
							local tag = Instance.new("ObjectValue")
							tag.Name = player.Character.Name
							tag.Value = player.Character
							tag.Parent = game.Workspace.Party[char.Name]
						end
						ticket:Destroy()
					elseif option == "Decline" then
						ticket:Destroy()
					end
				end
			end
		end
	elseif option == "Kick" then
		if game.Workspace.Party:FindFirstChild(player.Name) then
			if game.Workspace.Party[player.Name]:FindFirstChild(char.Name) then
				game.Workspace.Party[player.Name][char.Name]:Destroy()
			end
		end
	elseif option == "Leave" then
		local party = nil
		for index, child in pairs(game.Workspace.Party:GetDescendants()) do
			if child.ClassName == "ObjectValue" and child.Name == player.Name then
				if child.Parent.Name ~= child.Name then
					party = child.Parent
					child:Destroy()
				elseif child.Parent.Name == child.Name then
					child.Parent:Destroy()
				end
			end
		end
		if party ~= nil then
			local count = 0
			for index, child in pairs(party:GetChildren()) do
				if child.ClassName == "ObjectValue" then
					count = count + 1
				end
			end	
			if count == 0 then
				party:Destroy()
			end
		end
	end
end)