local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.Heal

remote.OnServerEvent:Connect(function(player,target,heal)
	if heal == "Campfire" then
		if target:FindFirstChild("Humanoid") and target == player.Character then -- Is a player
			wait(3)
			local healingapprove = false
			local campfiretype
			for index, child in pairs(game.Workspace.Campfires:GetChildren()) do
				if child.Name == "Campfire" and (target.Torso.Position-child.Base.Position).magnitude <= 20 then
					healingapprove = true
					campfiretype = "Normal"
				end
				if child.Name == "Large Campfire" and (target.Torso.Position-child.Base.Position).magnitude <= 20 then
					healingapprove = true
					campfiretype = "Large"
					if game.Workspace.PlayerSpawns[target.Name].Value ~= child then
						game.Workspace.PlayerSpawns[target.Name].Value = child
					end
				end
			end
			if healingapprove == true and target.Humanoid.Health < target.Humanoid.MaxHealth then
				local healamount
				if campfiretype == "Normal" then
					healamount = (10*target.Humanoid.MaxHealth)/100
					if target.PassiveItems:FindFirstChild("Campfire Wood") then
						healamount = (20*target.Humanoid.MaxHealth)/100
					end
				elseif campfiretype == "Large" then
					healamount = (40*target.Humanoid.MaxHealth)/100
					if target.PassiveItems:FindFirstChild("Campfire Wood") then
						healamount = (60*target.Humanoid.MaxHealth)/100
					end
				end
				if target:FindFirstChild("HealingDelay") == nil then
					local tag = Instance.new("IntValue")
					tag.Name = "HealingDelay"
					tag.Parent = target
					game.Debris:AddItem(tag,3)
					local eff = game.ReplicatedStorage.Effects.Text:Clone()
						local r1 = math.random(-2,2)
						local r2 = math.random(1,3)
						local r3 = math.random(-2,2)
						local velocity = Instance.new("BodyVelocity")
						velocity.MaxForce = Vector3.new(10*10^10, 10*10^10, 10*10^10)
						velocity.Velocity = Vector3.new(r1,r2,r3)
						velocity.Parent = eff
					eff.Display.Text.TextColor3 = Color3.fromRGB(0, 255, 127)
					eff.Display.Text.Text = ("+"..healamount.."")
					eff.CFrame = target.Torso.CFrame
					eff.Parent = game.Workspace
					local healeff = game.ReplicatedStorage.Effects.HealEffect:Clone()
					healeff.Parent = target.Torso
					game.Debris:AddItem(healeff,5)
					target.Humanoid.Health = target.Humanoid.Health + healamount
					game.Debris:AddItem(eff,1)
					print("Heals for "..healamount.." HP")
				end
			end
		end
	end
end)