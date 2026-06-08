local player=game.Players.LocalPlayer
local mouse=player:GetMouse()
local remote=game.ReplicatedStorage.Remotes.Party
local party = nil

mouse.Button1Down:connect(function()
	local target = nil
	local process = false
	if mouse.Target~=nil and mouse.Target.Parent~=nil and mouse.Target.Parent.Parent~=nil then
		if (mouse.Target.Position-player.Character.HumanoidRootPart.Position).magnitude <= 100 then
			if mouse.Target.Parent:FindFirstChild("Player") then
				target = mouse.Target.Parent
			elseif mouse.Target.Parent.Parent:FindFirstChild("Player") then
				target = mouse.Target.Parent.Parent
			end
			if target ~= nil and target ~= player.Character then
				if script.Parent.Adventure.Party:FindFirstChild("PartyInvite") then
					script.Parent.Adventure.Party.PartyInvite:Destroy()
				end
				local frame = script.PartyInvite:Clone()
				frame.Owner.Value = target
				frame.PlayerName.Text = ""..target.Name..""
				frame.Visible = true
				frame.Parent = script.Parent.Adventure.Party
			end
		end
	end
end)

remote.OnClientEvent:Connect(function(option,char)
	if option == "Invite" and player.Character:FindFirstChild("PartyInviteTicket") then
		if player.Character.PartyInviteTicket.Value == char then
			if script.Parent.Adventure.Party:FindFirstChild("PartyInvitation") then return end
			local frame = script.PartyInvitation:Clone()
			frame.Owner.Value = char
			frame.PlayerName.Text = ""..char.Name..""
			frame.Visible = true
			frame.Parent = script.Parent.Adventure.Party
		end
	elseif option == "InviteFailed" then
		local frame = script.FailedToInvite:Clone()
		frame.Visible = true
		frame.Parent = script.Parent.Adventure.Party
		game.Debris:AddItem(frame,2)
	end
end)

function checkingparty()
	wait(0.5)
	party = nil
	for index, child in pairs(script.Parent.Adventure.Party:GetChildren()) do
		if child.Name == "Member" then
			child:Destroy()
		end
	end
	script.Parent.Adventure.Party.LeaveButton.Visible = false
	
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
				frame.Parent = script.Parent.Adventure.Party
				count = count + 1
			end
		end
		script.Parent.Adventure.Party.LeaveButton.Visible = true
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

script.Parent.Adventure.Party.LeaveButton.MouseButton1Click:Connect(function()
	remote:FireServer("Leave")
end)

checkingparty()