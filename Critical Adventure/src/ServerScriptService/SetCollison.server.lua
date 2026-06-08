local physics=game:GetService("PhysicsService")

local default="Default"

local player="Player"
physics:CreateCollisionGroup(player) -- create a new collision group (1)

local ai="AI"
physics:CreateCollisionGroup(ai) -- create a new collision group (2)

local barrier="Barrier"
physics:CreateCollisionGroup(barrier) -- create a new collision group (3)

physics:CollisionGroupSetCollidable(player, default, true) -- collides with terrain
physics:CollisionGroupSetCollidable(player, player, false) -- ignore other players
physics:CollisionGroupSetCollidable(player, ai, false) -- ignore other ais

physics:CollisionGroupSetCollidable(ai, default, true) -- collides with terrain
physics:CollisionGroupSetCollidable(ai, ai, false) -- ignore other ais
physics:CollisionGroupSetCollidable(ai, player, false) -- ignore other players

physics:CollisionGroupSetCollidable(barrier, default, false) -- no collide with terrain
physics:CollisionGroupSetCollidable(barrier, player, true) -- collide with other players
physics:CollisionGroupSetCollidable(barrier, ai, false) -- ignore other ais

-- set collision function
local function setCollisionGroupRecursive(object, groupName)
	if object:IsA("BasePart") then
		physics:SetPartCollisionGroup(object, groupName)
	end
	for _, child in ipairs(object:GetChildren()) do
		setCollisionGroupRecursive(child, groupName)
	end
end

-- players
local function onCharacterAdded(character)
	setCollisionGroupRecursive(character, player)
end
local function onPlayerAdded(player)
	player.CharacterAdded:Connect(function(character)
		onCharacterAdded(character)
	end)
end
game.Players.PlayerAdded:Connect(onPlayerAdded)

-- ai
local enemy = game.ReplicatedStorage.Enemy
setCollisionGroupRecursive(enemy, ai)

-- border
local border = game.ReplicatedStorage["Combat Border"]
setCollisionGroupRecursive(border, barrier)