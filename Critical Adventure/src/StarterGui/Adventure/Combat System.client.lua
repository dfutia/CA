local player = game.Players.LocalPlayer
repeat wait() until player.Character ~= nil
local char = player.Character
repeat wait() until char:FindFirstChild("Humanoid") --char.Humanoid ~= nil
local gui = script.Parent.MainGUI
local castmagic1=char.Humanoid:LoadAnimation(script.CastMagic1)
local castmagic2=char.Humanoid:LoadAnimation(script.CastMagic2)
local comboanim1=char.Humanoid:LoadAnimation(script.Combo1)
local comboanim2=char.Humanoid:LoadAnimation(script.Combo2)
local guardanim1=char.Humanoid:LoadAnimation(script.Guard1)
local guardanim2=char.Humanoid:LoadAnimation(script.Guard2)
local stackanim1=char.Humanoid:LoadAnimation(script.Stack1)
local stackanim2=char.Humanoid:LoadAnimation(script.Stack2)
local focusanim1=char.Humanoid:LoadAnimation(script.Focus1)
local focusanim2=char.Humanoid:LoadAnimation(script.Focus2)
local step = 1

local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.Damage

local dying = false
local fleeing = false
local debounce = false
local attackingdelay = false
local incombat = false
local encountereddelay = false

local music = game.Workspace:WaitForChild("Sounds")
game.Workspace.Sounds.OverworldMusic:Play()
game.Workspace.Sounds.BattleMusic:Stop()

local enemy = "none"
local enemyholder = "none"

char.Humanoid.Died:connect(function()
	local defeatedeffect = game.ReplicatedStorage.Effects.DefeatedEffect:Clone()
	if char:FindFirstChild("Torso") then
		defeatedeffect.CFrame = char.Torso.CFrame
		defeatedeffect.Parent = char
		game.Debris:AddItem(defeatedeffect,10)
	end
	if incombat == true then
		dying = true
		if char:FindFirstChild("Combat Border") then
			char["Combat Border"]:Destroy()
		end
		enemy.Parent.PlayerDefeated:FireServer()
	end
end)

game.ReplicatedStorage.Remotes.EnemyDefeated.OnClientEvent:Connect(function()
	game.Workspace.Sounds.EnemyDefeated:Play()
	game.Workspace.Sounds.OverworldMusic:Play()
	game.Workspace.Sounds.BattleMusic:Stop()
	if char:FindFirstChild("Combat Border") then
		char["Combat Border"]:Destroy()
	end
	--enemy.Parent.Respawn:FireServer()
	enemy = "none"
	incombat = false
	gui.Parent.Inventory["Inventory Setup"].Disabled = false
	encountereddelay = false
	encountering()
end)
--[==[game.Workspace.DescendantRemoving:Connect(function(removed)
	if incombat == true and removed == enemy and fleeing == false and dying == false then
		if removed:FindFirstChild("Health") then
			game.Workspace.Sounds.EnemyDefeated:Play()
			game.Workspace.Sounds.OverworldMusic:Play()
			game.Workspace.Sounds.BattleMusic:Stop()
			if char:FindFirstChild("Combat Border") then
				char["Combat Border"]:Destroy()
			end
			enemy.Parent.Respawn:FireServer()
			enemy = "none"
			incombat = false
			gui.Parent.Inventory["Inventory Setup"].Disabled = false
			encountereddelay = false
			encountering()
		end
	end
	if removed == enemyholder then
		if enemy ~= "none" and incombat == true then
			enemy.Parent.PlayerDefeated:FireServer()
		end
	end
end)]==]

function hiteffect(victim,style)
	coroutine.resume(coroutine.create(function()
		local hiteff = game.ReplicatedStorage.Effects.HitEffect:Clone()
		hiteff.CFrame = victim.Torso.CFrame
		hiteff.Parent = game.Workspace
		game.Debris:AddItem(hiteff,10)
		local imagerandom = math.random(1,2)
		if imagerandom == 1 then
			hiteff.Effect.Image.Image = hiteff.Image2.Value
		end
		if style == "Combo" then
			hiteff.Effect.Image.ImageColor3 = Color3.fromRGB(255, 50, 50)
		elseif style == "Guard" then
			hiteff.Effect.Image.ImageColor3 = Color3.fromRGB(255, 255, 50)
		elseif style == "Stack" then
			hiteff.Effect.Image.ImageColor3 = Color3.fromRGB(50, 255, 50)
		elseif style == "Focus" then
			hiteff.Effect.Image.ImageColor3 = Color3.fromRGB(50, 50, 255)
		end
		hiteff.Particle.Color = ColorSequence.new(hiteff.Effect.Image.ImageColor3,hiteff.Effect.Image.ImageColor3)
		coroutine.resume(coroutine.create(function()
			wait(0.2)
			hiteff.Particle.Enabled = false
			wait(1)
			hiteff.Particle:Destroy()
		end))
		hiteff.Effect.Image.Rotation = math.random(0,360)
		for i = 1,5 do
			wait(0.01)
			hiteff.Effect.Size = hiteff.Effect.Size + UDim2.new(2,0,2,0)
			hiteff.Effect.Image.ImageTransparency = hiteff.Effect.Image.ImageTransparency + 0.2
		end
		hiteff.Effect.Image.ImageTransparency = 1
		wait(5)
		hiteff:Destroy()
	end))
end

char:WaitForChild("CastMagic").OnClientEvent:Connect(function()
	if enemy ~= "none" then
		if player.leaderstats.CombatStyle.Value == 2 then
			castmagic2:Play()
		else
			castmagic1:Play()
		end
		char.Humanoid.AutoRotate = false
		char.HumanoidRootPart.CFrame = CFrame.new(char.HumanoidRootPart.Position,enemy.Torso.Position)
		wait(0.2)
		char.Humanoid.AutoRotate = true
	end
end)

char.Humanoid.Touched:connect(function(hit)
	if hit ~= nil and hit.Parent ~= nil and hit.Parent:FindFirstChild("PlayerAttack") and hit.Parent:FindFirstChild("Owner") then
		if hit.Parent.Owner.Value == char and enemy ~= "none" and attackingdelay == false then
			attackingdelay = true
			remote:FireServer(enemy,hit.Parent)
			if hit.Parent.Name == "ArrowOrb" then
				game.Workspace.Sounds.PickUp:Play()
			else
				game.Workspace.Sounds.AttackHit:Play()
			end
			if hit.Parent.Name ~= "ArrowOrb" then
				char.Humanoid.Jump = true
				if char.Torso:FindFirstChild("BodyVelocity") then
					char.Torso.BodyVelocity:Destroy()
					char.Torso.Velocity = Vector3.new(0, 0, 0)
				end
				local bv=Instance.new("BodyVelocity")
				bv.MaxForce=Vector3.new(99999999, 99999999, 99999999)
				if hit.Parent ~= nil and hit.Parent.Name == "SwordOrb" then
					bv.Velocity=char.HumanoidRootPart.CFrame.lookVector+Vector3.new(0,1,0)*60
				else
					bv.Velocity=char.HumanoidRootPart.CFrame.lookVector+Vector3.new(0,1,0)*30
				end
				bv.Parent=char.Torso
				game.Debris:AddItem(bv ,0.05)
			end
			--Hit Effect
			if hit.Parent.Name == "SwordOrb" then
				if step == 1 then
					comboanim1:Play()
					step = 2
				elseif step == 2 then
					comboanim2:Play()
					step = 1
				end
				hiteffect(enemy,"Combo")
			elseif hit.Parent.Name == "ShieldOrb" then
				if step == 1 then
					guardanim1:Play()
					step = 2
				elseif step == 2 then
					guardanim2:Play()
					step = 1
				end
				hiteffect(enemy,"Guard")
			elseif hit.Parent.Name == "BowOrb" then
				if step == 1 then
					stackanim1:Play()
					step = 2
				elseif step == 2 then
					stackanim2:Play()
					step = 1
				end
				hiteffect(enemy,"Stack")
			elseif hit.Parent.Name == "StaffOrb" then
				if step == 1 then
					focusanim1:Play()
					step = 2
				elseif step == 2 then
					focusanim2:Play()
					step = 1
				end
				hiteffect(enemy,"Focus")
			end
			if hit.Parent.Name ~= "ArrowOrb" then
				char.Humanoid.AutoRotate = false
				char.HumanoidRootPart.CFrame = CFrame.new(char.HumanoidRootPart.Position,enemy.Torso.Position)
			end
			hit.Parent:Destroy()
			wait(0.1)
			attackingdelay = false
			wait(0.1)
			char.Humanoid.AutoRotate = true
		end
	end
end)

game.ReplicatedStorage.Remotes.CombatTrigger.OnClientEvent:Connect(function(target)
	print("Entering combat!")
	incombat = true
	gui.Parent.Inventory["Inventory Setup"].Disabled = true
	game.Workspace.Sounds.EnemyEncounter:Play()
	game.Workspace.Sounds.OverworldMusic:Stop()
	game.Workspace.Sounds.BattleMusic:Play()
	enemy = target
	enemyholder = target.Holder.Value
	if (player.Character.HumanoidRootPart.Position-target.Parent.EnemyLocation.Position).magnitude >= 32 then
		char.HumanoidRootPart.CFrame = enemy.Parent.EnemyLocation.CFrame*CFrame.new(math.random(-8,8),0,math.random(-8,8))
	end
	gui.PassiveItems.ClearButton.Visible = false
	gui.ActiveItems.ClearButton.Visible = false
	gui.Parent.Inventory.Visible = false
	local border = game.ReplicatedStorage["Combat Border"]:Clone()
	border:SetPrimaryPartCFrame(enemy.Parent.EnemyLocation.CFrame)
	border.Parent = char
end)

function encountering()
	while incombat == false and encountereddelay == false do
		wait()
		for index, child in pairs(game.Workspace.Enemies:GetDescendants()) do
			if child ~= nil and child.Parent ~= nil and child.Parent.Parent ~= nil and child.Parent.Parent.Name == "Enemy" and child.Parent.Parent:FindFirstChild("EnemyLocation") then
				if child.Name == "Torso" and child.Parent:FindFirstChild("Range") then
					if child.Parent.Parent:FindFirstChild("InCombat") and child.Parent.Parent.InCombat.Value == false then
						if (char.Torso.Position-child.Position).magnitude <= child.Parent.Range.Value/2 and incombat == false then
							child.Parent.Parent.CombatTrigger:FireServer(script.Parent.Parent.EncounterMode.Mode.Value)
							encountereddelay = true
							wait(2)
							encountereddelay = false
						end
					end
				end
			end
		end
	end
end

encountering()