local player = game.Players.LocalPlayer
repeat wait() until player.Character ~= nil
local char = player.Character
repeat wait() until char:FindFirstChild("Humanoid") --char.Humanoid ~= nil
repeat wait() until player:FindFirstChild("PlayerData")  --player.PlayerData ~= nil
local playerdata = player.PlayerData

local range = 120

for index, child in pairs(game.ReplicatedStorage.ClientModels:GetChildren()) do
	local folder = char:WaitForChild("ClientModels")
	child:Clone().Parent = folder
end

char.ChestUnlocked.OnClientEvent:Connect(function(chest)
	if chest:FindFirstChild("Open") == nil then
		local tag = Instance.new("IntValue")
		tag.Name = "Open"
		tag.Parent = chest
		for i = 1,5 do
			wait(0.01)
			chest.Top:SetPrimaryPartCFrame(chest.Top.Base.CFrame*CFrame.Angles(10*math.pi/180,0,0))
		end
	end
end)
local inventorycheck = playerdata:WaitForChild("Inventory")
for index, child in pairs(game.Workspace.Chests:GetDescendants()) do
	if child.ClassName == "Model" and child:FindFirstChild("Giver") then
		if playerdata.Inventory:FindFirstChild(child.Giver.ItemName.Value) then
			if child:FindFirstChild("Open") == nil then
				local tag = Instance.new("IntValue")
				tag.Name = "Open"
				tag.Parent = child
				child.Top:SetPrimaryPartCFrame(child.Top.Base.CFrame*CFrame.Angles(50*math.pi/180,0,0))
			end
		end
	end
end

game.Workspace.ChildAdded:Connect(function(added)
	if added.ClassName == "Folder" and added.Name == "CombatFolder" then
		local check = added:WaitForChild("Owner")
		repeat wait() until check.Value ~= nil
		local list = check.Value:WaitForChild("TargetingList")
		local found = false
		for index, child in pairs(added:GetChildren()) do
			if child.ClassName == "Folder" and child.Name == player.Name then
				found = true
			elseif child.ClassName == "Folder" and child.Name ~= player.Name then
				child:Destroy()
			end
		end
		if found == false then
			added:Destroy()
		end
	end
end)
for index, child in pairs(game.Workspace:GetChildren()) do
	if child.ClassName == "Folder" and child.Name == "CombatFolder" then
		child:Destroy()
	end
end

local function weldPart(part,welded)
	local C = welded:GetChildren()
	for i=1, #C do
		if C[i].className == "Part" or C[i].className == "UnionOperation" or C[i].className == "CornerWedgePart" or C[i].className == "WedgePart" then
			local W = Instance.new("Weld")
			W.Part0 = welded.Middle
			W.Part1 = C[i]
			local CJ = CFrame.new(welded.Middle.Position)
			local C0 = welded.Middle.CFrame:inverse()*CJ
			local C1 = C[i].CFrame:inverse()*CJ
			W.C0 = C0
			W.C1 = C1
			W.Parent = welded.Middle
		end
			local Y = Instance.new("Weld")
			Y.Part0 = part
			Y.Part1 = welded.Middle
			Y.C0 = CFrame.new(0, 0, 0)
			Y.Parent = Y.Part0
		end
	local h=welded:GetChildren()
	for _,p in ipairs(h) do
		if p.className == "Part" or p.className == "UnionOperation" or p.className == "CornerWedgePart" or p.className == "WedgePart" then
			p.Anchored=false
		end
	end
end

while wait() do
	for index, child in pairs(game.Workspace.Enemies:GetDescendants()) do
		if child.Name == "EnemyLocation" and char.Humanoid.Health > 0 then
			if (char.Torso.Position-child.Position).magnitude <= range and child.Parent.InCombat.Value == false then
				if not child.Parent:FindFirstChild(child.Parent.Model.Value.Name) then
					coroutine.resume(coroutine.create(function()	
						local model = game.ReplicatedStorage.Enemy.OverworldDisplay:FindFirstChild(child.Parent.Model.Value.Name):Clone()
						model.Head.TierDisplay.Text.Text = "Tier "..child.Parent.Parent.Tier.Value..""
						if model:FindFirstChild("Offset") == nil then
							model:SetPrimaryPartCFrame(child.CFrame*CFrame.Angles(0,math.random(1,360)*math.pi/180,0))
						elseif model:FindFirstChild("Offset") ~= nil then
							model:SetPrimaryPartCFrame(child.CFrame*CFrame.Angles(0,math.random(1,360)*math.pi/180,0)*CFrame.new(0,model.Offset.Value,0))
							local velocity = Instance.new("BodyVelocity")
							velocity.MaxForce = Vector3.new(10*10^10, 10*10^10, 10*10^10)
							velocity.Velocity = Vector3.new(0,0,0)
							velocity.Parent = model.HumanoidRootPart
						end
						model.Parent = child.Parent
						
						for index, attach in pairs(model:GetChildren()) do
							if attach.ClassName == "Part" and model:FindFirstChild(""..attach.Name.."Model") then
								weldPart(attach,model:FindFirstChild(""..attach.Name.."Model"))
							end
						end
					
						local animController = Instance.new("AnimationController")
						animController.Parent = model
						local animTrack = animController:LoadAnimation(model.Animation)
						
						animTrack:Play()
						
						coroutine.resume(coroutine.create(function()
							while model:FindFirstChild("Torso") do
								wait()
								if model ~= nil and model:FindFirstChild("Torso") ~= nil then
									if (char.Torso.Position-child.Position).magnitude > range or child.Parent.InCombat.Value == true or char.Humanoid.Health <= 0 then
										model:Destroy()
									end
								end
							end
						end))
						while wait(2,4) do
							local rotating = math.random(5,20)
							local leftorright = math.random(-2,2)
							for i = 1,rotating do
								if model ~= nil and model:FindFirstChild("HumanoidRootPart") then
									--model:SetPrimaryPartCFrame(model.HumanoidRootPart.CFrame*CFrame.Angles(0,leftorright*5*math.pi/180,0))
									model.HumanoidRootPart.CFrame = model.HumanoidRootPart.CFrame*CFrame.Angles(0,leftorright*5*math.pi/180,0)
								end
								wait(0.01)
							end
						end
					end))
				end
			end
		end
	end
end