local player=game.Players.LocalPlayer
local mouse=player:GetMouse()
local remote=game.ReplicatedStorage.Remotes.Party
local party = nil

mouse.Button1Down:connect(function()
	local target = nil
	local process = false
	-- Shop System
	local item = nil
	local itemtype = "unknown"
	if mouse.Target~=nil and mouse.Target.Parent~=nil then
		if (mouse.Target.Position-player.Character.HumanoidRootPart.Position).magnitude <= 25 then
			if mouse.Target.Parent.Name == "Shop" then
				for index, child in pairs(game.ReplicatedStorage.Items.PassiveItems:GetChildren()) do
					if child.Name == mouse.Target.Name then
						process = true
						item = child
						itemtype = "passive"
					end
				end
				for index, child in pairs(game.ReplicatedStorage.Items.ActiveItems:GetChildren()) do
					if child.Name == mouse.Target.Name then
						process = true
						item = child
						itemtype = "active"
					end
				end
				for index, child in pairs(game.ReplicatedStorage.Items.Materials:GetChildren()) do
					if child.Name == mouse.Target.Name then
						process = true
						item = child
						itemtype = "material"
					end
				end
				if process == true then
					if script.Parent.Adventure.PopUpGUI:FindFirstChild("ShopFrame") then
						script.Parent.Adventure.PopUpGUI.ShopFrame:Destroy()
					end
					local frame = script.ShopFrame:Clone()
					frame.Owner.Value = mouse.Target
					frame.ItemName.Text = ""..item.Name.." - "..mouse.Target.Cost.Value.." Gold"
					frame.Icon.Image = item.Icon.Image
					frame.Desc.Text = item.Desc1.Value
					frame.Visible = true
					frame.Parent = script.Parent.Adventure.PopUpGUI
				end
			end
		end
	end
	-- Quest System
	if mouse.Target~=nil and mouse.Target.Parent~=nil then
		if (mouse.Target.Position-player.Character.HumanoidRootPart.Position).magnitude <= 20 then
			if mouse.Target.Parent.Name == "MainQuest" then
				if game.ReplicatedStorage.Quests.MainQuests:FindFirstChild(mouse.Target.Name) then
					local quest = game.ReplicatedStorage.Quests.MainQuests[mouse.Target.Name]
					if script.Parent.Adventure.PopUpGUI:FindFirstChild("QuestFrame") then
						script.Parent.Adventure.PopUpGUI.QuestFrame:Destroy()
					end
					local frame = script.QuestFrame:Clone()
					frame.Title.Text = quest.Title.Value
					frame.Objective.Text = "Objective: "..quest.Objective.Value..""
					frame.Reason.Text = "Reason: "..quest.Reason.Value..""
					frame.Information.Text = "Information: "..quest.Information.Value..""
					frame.Rewards.Text = "Rewards: "..quest.Rewards.Value..""
					frame.Visible = true
					frame.Parent = script.Parent.Adventure.PopUpGUI
				end
			end
		end
	end
	-- Party System
	if mouse.Target~=nil and mouse.Target.Parent~=nil and mouse.Target.Parent.Parent~=nil then
		if (mouse.Target.Position-player.Character.HumanoidRootPart.Position).magnitude <= 100 then
			if mouse.Target.Parent:FindFirstChild("Player") then
				target = mouse.Target.Parent
			elseif mouse.Target.Parent.Parent:FindFirstChild("Player") then
				target = mouse.Target.Parent.Parent
			end
			if target ~= nil and target ~= player.Character then
				if script.Parent.Adventure.PopUpGUI:FindFirstChild("PartyInvite") then
					script.Parent.Adventure.PopUpGUI.PartyInvite:Destroy()
				end
				local frame = script.PartyInvite:Clone()
				frame.Owner.Value = target
				frame.PlayerName.Text = ""..target.Name..""
				frame.Visible = true
				frame.Parent = script.Parent.Adventure.PopUpGUI
			end
		end
	end
end)

remote.OnClientEvent:Connect(function(option,char)
	if option == "Invite" and player.Character:FindFirstChild("PartyInviteTicket") then
		if player.Character.PartyInviteTicket.Value == char then
			if script.Parent.Adventure.PopUpGUI:FindFirstChild("PartyInvitation") then return end
			local frame = script.PartyInvitation:Clone()
			frame.Owner.Value = char
			frame.PlayerName.Text = ""..char.Name..""
			frame.Visible = true
			frame.Parent = script.Parent.Adventure.PopUpGUI
		end
	elseif option == "InviteFailed" then
		local frame = script.FailedToInvite:Clone()
		frame.Visible = true
		frame.Parent = script.Parent.Adventure.PopUpGUI
		game.Debris:AddItem(frame,2)
	end
end)

function checkingparty()
	wait(0.5)
	party = nil
	for index, child in pairs(script.Parent.Adventure.PopUpGUI:GetChildren()) do
		if child.Name == "Member" then
			child:Destroy()
		end
	end
	script.Parent.Adventure.PopUpGUI.LeaveButton.Visible = false
	
	for index, child in pairs(game.Workspace.Party:GetDescendants()) do
		if child.ClassName == "ObjectValue" and child.Name == player.Name then
			party = child.Parent
		end
	end
	if party ~= nil then
		local count = 0
		for index, child in pairs(party:GetChildren()) do
			if child.ClassName == "ObjectValue" and child.Name ~= player.Name then
				local frame = script.Member:Clone()
				frame.Owner.Value = child.Value
				frame.PlayerName.Text = ""..child.Name..""
				frame.Visible = true
				frame.Position = UDim2.new(-0.48, 0,(0.875-(0.075*count)), 0)
				for index, check in pairs(game.Workspace.Party:GetDescendants()) do
					if check.ClassName == "ObjectValue" and check.Name == child.Name then
						if check.Parent.Name == player.Name then
							frame.Leader.Value = true
						end
					end
				end
				frame.Parent = script.Parent.Adventure.PopUpGUI
				count = count + 1
			end
		end
		script.Parent.Adventure.PopUpGUI.LeaveButton.Visible = true
	end
end

game.Workspace.Party.DescendantRemoving:Connect(function(removed)
	if party ~= nil then
		if removed == party then
			checkingparty()
		elseif removed.Parent == party then
			checkingparty()
		end
	end
	if removed.Name == player.Name then
		checkingparty()
	end
end)
game.Workspace.Party.DescendantAdded:Connect(function(added)
	if party ~= nil then
		if added.Parent == party then
			checkingparty()
		end
	end
	if added.Name == player.Name then
		checkingparty()
	end
end)

script.Parent.Adventure.PopUpGUI.LeaveButton.MouseButton1Click:Connect(function()
	remote:FireServer("Leave")
end)

checkingparty()