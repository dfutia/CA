local char = script.Parent.Parent
local player = game.Players:GetPlayerFromCharacter(char)
local inventory = player.PlayerData.Inventory
local itemremote = char.ItemActivate
local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.ItemSetup
local amount = 0
local maxitemhold = 5
for index, count in pairs(inventory:GetChildren()) do
	if count.Name == script.Name then
		amount = amount + 1
	end
end
if amount > maxitemhold then
	amount = maxitemhold
end

itemremote.OnServerEvent:Connect(function(player,item)
	if item == script and player.Character == char and inventory:FindFirstChild(item.Name) and amount > 0 then
		inventory[item.Name]:Destroy()
		amount = amount - 1
		remote:FireClient(player,"ItemValueUpdate",script,amount)
		local healpower = char.Humanoid.MaxHealth
		local eff = game.ReplicatedStorage.Effects.Text:Clone()
			local r1 = math.random(-2,2)
			local r2 = math.random(1,3)
			local r3 = math.random(-2,2)
			local velocity = Instance.new("BodyVelocity")
			velocity.MaxForce = Vector3.new(10*10^10, 10*10^10, 10*10^10)
			velocity.Velocity = Vector3.new(r1,r2,r3)
			velocity.Parent = eff
		eff.Display.Text.TextColor3 = Color3.fromRGB(0, 255, 127)
		eff.Display.Text.Text = ("+"..healpower.."")
		eff.CFrame = char.Torso.CFrame
		eff.Parent = game.Workspace
		local healeff = game.ReplicatedStorage.Effects.HealEffect:Clone()
		healeff.Parent = char.Torso
		game.Debris:AddItem(healeff,5)
		char.Humanoid.Health = char.Humanoid.Health + healpower
		game.Debris:AddItem(eff,1)
		print("Heals for "..healpower.." HP")
		local buff = game.ReplicatedStorage.Effects.StatusEffect.AttackBuff:Clone()
		buff.Owner.Value = player.Character
		buff.Amount.Value = 50
		buff.Duration.Value = 10
		buff.Parent = char
	end
	if amount <= 0 then
		script:Destroy()
	end
end)