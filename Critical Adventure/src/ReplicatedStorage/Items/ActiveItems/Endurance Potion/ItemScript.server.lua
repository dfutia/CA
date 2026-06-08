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
		local buff = game.ReplicatedStorage.Effects.StatusEffect.DefenseBuff:Clone()
		buff.Owner.Value = player.Character
		buff.Amount.Value = 50
		buff.Duration.Value = 10
		buff.Parent = char
	end
	if amount <= 0 then
		script:Destroy()
	end
end)