local char = script.Parent
local player = game.Players:GetPlayerFromCharacter(char)
local folder = char:WaitForChild("Combat")
game.Debris:AddItem(char.Spawned,5)

if game.Workspace.PlayerSpawns:FindFirstChild(char.Name) then
	wait()
	char.HumanoidRootPart.CFrame = game.Workspace.PlayerSpawns[char.Name].Value.Base.CFrame*CFrame.Angles(0,math.random(-180,180)*math.pi/180,0)*CFrame.new(0,0,9)
end
if game.Workspace.PlayerSpawns:FindFirstChild(char.Name) == nil then
	local spawnset = game.ReplicatedStorage.SpawnLocation:Clone()
	spawnset.Name = char.Name
	spawnset.Parent = game.Workspace.PlayerSpawns
end

folder.Targeting.Changed:Connect(function()
	if folder.Targeting.Value ~= nil then
		local incombat = true
		while incombat == true do
			incombat = false
			local target = folder.Targeting.Value
			wait(3)
			if target.Parent ~= nil then
				local rx = math.random(-40,40)
				local ry = math.random(6,7)
				local rz = math.random(-40,40)
				local position=target.Parent.EnemyLocation.Position
				local set=math.random(5,40)
				local ray=Ray.new(position,CFrame.new(position,target.Parent.EnemyLocation.Position+Vector3.new(rx,0,rz)).lookVector.unit*set)
				local ignore={target,target.Parent}
				local hit,pos=workspace:FindPartOnRayWithIgnoreList(ray,ignore)
				local orb
				if player:WaitForChild("leaderstats").CombatStyle.Value == 0 then
					orb = game.ReplicatedStorage.PlayerAttacks.SwordOrb:Clone()
				elseif player:WaitForChild("leaderstats").CombatStyle.Value == 1 then
					orb = game.ReplicatedStorage.PlayerAttacks.ShieldOrb:Clone()
				elseif player:WaitForChild("leaderstats").CombatStyle.Value == 2 then
					orb = game.ReplicatedStorage.PlayerAttacks.BowOrb:Clone()
				elseif player:WaitForChild("leaderstats").CombatStyle.Value == 3 then
					orb = game.ReplicatedStorage.PlayerAttacks.StaffOrb:Clone()
				end
				orb.Owner.Value = char
				orb.Targeting.Value = target
				orb:SetPrimaryPartCFrame(CFrame.new(pos,pos+target.Parent.EnemyLocation.CFrame.lookVector)*CFrame.new(0,ry,0)*CFrame.new(0,0,2))
				local postag = Instance.new("Vector3Value")
				postag.Name = "TruePosition"
				postag.Value = orb.Base.Position
				postag.Parent = orb
				orb.Parent = target.Holder.Value:FindFirstChild(char.Name)
				game.Debris:AddItem(orb,15)
				incombat = true
			end
		end
	end
end)