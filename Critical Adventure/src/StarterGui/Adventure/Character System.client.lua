local player = game.Players.LocalPlayer
repeat wait() until player.Character ~= nil
local char = player.Character
repeat wait() until char:FindFirstChild("Humanoid") --char.Humanoid ~= nil
repeat wait() until player:FindFirstChild("leaderstats") --player.leaderstats ~= nil
local playerstats = player.leaderstats
repeat wait() until player:FindFirstChild("PlayerData")  --player.PlayerData ~= nil
local playerdata = player.PlayerData
local gui = script.Parent.MainGUI
local light = game.ReplicatedStorage.Effects.Light:Clone()
light.Parent = char.Torso

script.Parent["Overworld Setup"].Disabled = false
script.Parent["Combat System"].Disabled = false
script.Parent.Statistics["Statistics Setup"].Disabled = false

if game.Workspace:FindFirstChild("Sounds") == nil then
	local sound = game.ReplicatedStorage.Sounds:Clone()
	sound.Parent = game.Workspace
end

game.Lighting.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
game.Lighting.ColorShift_Top = Color3.fromRGB(0, 0, 0)

playerdata.Inventory.ChildAdded:Connect(function(added) -- Item Acquired
	if added.ClassName == "BoolValue" and playerdata.Inventory:FindFirstChild("Loaded") then
		if char.Head:FindFirstChild("ItemAcquired") then
			char.Head.ItemAcquired:Destroy()
		end
		if char.Torso:FindFirstChild("ItemAcquiredEffect") then
			char.Torso.ItemAcquiredEffect:Destroy()
		end
		local text = game.ReplicatedStorage.Effects.ItemAcquired:Clone()
		text.Text.Text = "Acquired: "..added.Name..""
		text.Parent = char.Head
		game.Debris:AddItem(text,10)
		local eff = game.ReplicatedStorage.Effects.ItemAcquiredEffect:Clone()
		eff.Parent = char.Torso
		game.Debris:AddItem(eff,10)
	end
end)

function changestyle()
	if player:WaitForChild("leaderstats").CombatStyle.Value == 0 then
		gui.ActiveItems.CombatStyle.Icon.Image = gui.ActiveItems.CombatStyle.Combo.Value
	elseif player:WaitForChild("leaderstats").CombatStyle.Value == 1 then
		gui.ActiveItems.CombatStyle.Icon.Image = gui.ActiveItems.CombatStyle.Guard.Value
	elseif player:WaitForChild("leaderstats").CombatStyle.Value == 2 then
		gui.ActiveItems.CombatStyle.Icon.Image = gui.ActiveItems.CombatStyle.Stack.Value
	elseif player:WaitForChild("leaderstats").CombatStyle.Value == 3 then
		gui.ActiveItems.CombatStyle.Icon.Image = gui.ActiveItems.CombatStyle.Focus.Value
	end
	--gui.Parent.Inventory.CombatStyle.Icon.Image = gui.ActiveItems.CombatStyle.Icon.Image
	--gui.Parent.Inventory.CombatStyle.Icon.ImageColor3 = gui.ActiveItems.CombatStyle.Icon.ImageColor3
end
playerstats.CombatStyle.Changed:Connect(changestyle)
changestyle()

local dying = false
char.Humanoid.Died:connect(function()
	game.Workspace.Sounds.Defeated:Play()
	game.Workspace.Sounds.OverworldMusic:Stop()
	game.Workspace.Sounds.BattleMusic:Stop()
	game.Lighting.ColorShift_Bottom = Color3.fromRGB(255, 0, 0)
	game.Lighting.ColorShift_Top = Color3.fromRGB(255, 0, 0)
	dying = true
end)

local leaderstatsremote = game.ReplicatedStorage.Remotes.StatsChange

playerstats.EXP.Changed:Connect(function()
	if playerstats.EXP.Value >= 30+(30*playerstats.Level.Value) then
		game.Workspace.Sounds.LevelingUp:Play()
		leaderstatsremote:FireServer("Level")
	end
end)

local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.Damage
local heal=game.ReplicatedStorage.Remotes.Heal

local invincibleframe = false

-- Set new spawn / Resting heal
char.Humanoid.Changed:Connect(function()
	if char.Humanoid.Sit == true and char.Humanoid.Jump == false then
		-- Healing
		while char.Humanoid.Sit == true do
			if char.Humanoid.Sit == true then
				heal:FireServer(char,"Campfire")
				--game.Workspace.Sounds.HealingSound:Play()
			end
			wait()
		end
	end
end)

function hiteffect()
	invincibleframe = true
	coroutine.resume(coroutine.create(function()
		local hiteff = game.ReplicatedStorage.Effects.HitEffect:Clone()
		hiteff.CFrame = char.Torso.CFrame
		coroutine.resume(coroutine.create(function()
			wait(0.2)
			hiteff.Particle.Enabled = false
			wait(1)
			hiteff.Particle:Destroy()
		end))
		hiteff.Parent = game.Workspace
		game.Debris:AddItem(hiteff,10)
		local imagerandom = math.random(1,2)
		if imagerandom == 1 then
			hiteff.Effect.Image.Image = hiteff.Image2.Value
		end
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
	for i = 1,5 do
		for i,m in ipairs(char:GetChildren()) do
			if m.ClassName == "Part" and m:FindFirstChild("Nonblink") == nil and m.Name ~= "HumanoidRootPart" then
				m.Transparency = 0.5
			end
			if m.ClassName == "Model" then
				for i,n in ipairs(m:GetChildren()) do
					if n.Name == "Part" and n:FindFirstChild("Nonblink") == nil then
						n.Transparency = 0.5
					end
				end
			end
			if m.ClassName == "Accessory" then
				m.Handle.Transparency = 0.5
			end
		end
		wait(0.05)
		for i,m in ipairs(char:GetChildren()) do
			if m.ClassName == "Part" and m:FindFirstChild("Nonblink") == nil and m.Name ~= "HumanoidRootPart" then
				m.Transparency = 0
			end
			if m.ClassName == "Model" then
				for i,n in ipairs(m:GetChildren()) do
					if n.Name == "Part" and n:FindFirstChild("Nonblink") == nil then
						n.Transparency = 0
					end
				end
			end
			if m.ClassName == "Accessory" then
				m.Handle.Transparency = 0
			end
		end
		wait(0.05)
	end
	invincibleframe = false
end

local indungeon = false
game.Lighting.Changed:Connect(function()
	if char.PassiveItems:FindFirstChild("Burning Torch") and indungeon == false then
		if game.Lighting.ClockTime < 9 or game.Lighting.ClockTime > 16 then
			light.Enabled = true
		else
			light.Enabled = false
		end
	end
end)
function ontouch(hit)
	if char.PassiveItems:FindFirstChild("Burning Torch") then
		if hit.Name == "CaveEnter" then
			light.Enabled = true
			indungeon = true
		elseif hit.Name == "CaveExist" then
			indungeon = false
		end
	end
	if hit.Parent ~= nil and hit.Parent:FindFirstChild("CombatStyle") then
		leaderstatsremote:FireServer("CombatStyle",hit.Parent)
	end
	if invincibleframe == false and char.Humanoid.Health > 0 then
		if hit.Parent ~= nil and hit.Parent:FindFirstChild("Damage") then
			if hit.Parent:FindFirstChild("Owner") or hit.Parent.Parent:FindFirstChild("Owner") then
				local model
				if hit.Parent:FindFirstChild("Owner") then
					model = hit.Parent
				elseif hit.Parent.Parent:FindFirstChild("Owner") then
					model = hit.Parent.Parent
				end
				if hit.Parent:FindFirstChild("Active") then
					if hit.Parent.Active.Value == false then return end
				end
				if hit.Parent.Damage.Value ~= "Void" then
					if hit.Parent:FindFirstChild("Piercing") then
						remote:FireServer(char,model,"Enemy","Piercing")
					else
						remote:FireServer(char,model,"Enemy","Normal")
					end
				else
					remote:FireServer(char,"Void")
				end
				if game.Workspace:FindFirstChild("NoDamage") then
					game.Workspace.NoDamage:Destroy()
				end
				hiteffect()
			else
				local model = hit.Parent
				remote:FireServer(char,model,"Obby")
				hiteffect()
			end
		end
	end
end

char.Humanoid.Touched:connect(function(hit)
	ontouch(hit)
end)