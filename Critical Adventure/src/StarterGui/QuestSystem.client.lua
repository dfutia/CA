local player=game.Players.LocalPlayer
local mouse=player:GetMouse()

mouse.Button1Down:connect(function()
	local process = false
	if mouse.Target~=nil and mouse.Target.Parent~=nil then
		if (mouse.Target.Position-player.Character.HumanoidRootPart.Position).magnitude <= 20 then
			if mouse.Target.Parent.Name == "MainQuest" then
				if game.ReplicatedStorage.Quests.MainQuests:FindFirstChild(mouse.Target.Name) then
					local quest = game.ReplicatedStorage.Quests.MainQuests[mouse.Target.Name]
					if script.Parent.Adventure.Quest:FindFirstChild("QuestFrame") then
						script.Parent.Adventure.Quest.QuestFrame:Destroy()
					end
					local frame = script.QuestFrame:Clone()
					frame.Title.Text = quest.Title.Value
					frame.Objective.Text = "Objective: "..quest.Objective.Value..""
					frame.Reason.Text = "Reason: "..quest.Reason.Value..""
					frame.Information.Text = "Information: "..quest.Information.Value..""
					frame.Rewards.Text = "Rewards: "..quest.Rewards.Value..""
					frame.Visible = true
					frame.Parent = script.Parent.Adventure.Quest
				end
			end
		end
	end
end)