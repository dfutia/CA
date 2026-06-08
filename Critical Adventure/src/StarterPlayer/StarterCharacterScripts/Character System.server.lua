local char = script.Parent
local player = game.Players:GetPlayerFromCharacter(char)
local stats = player:WaitForChild("leaderstats")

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

for index, attach in pairs(char:GetChildren()) do
	if attach.ClassName == "Part" and char:FindFirstChild(""..attach.Name.."Model") then
		
	end
end

local folder = game.ReplicatedStorage.StyleWeapons
function weaponappearance()
	if char:FindFirstChild("WeaponEquipped") then
		char.WeaponEquipped:Destroy()
	elseif char:FindFirstChild("WeaponUnequip") then
		char.WeaponUnequip:Destroy()
	end
	if char.InCombat.Value == true then
		if stats.CombatStyle.Value == 0 then
			local model = folder.Combo.WeaponEquipped:Clone()
			model.Parent = char
			weldPart(char["Right Arm"],model)
		elseif stats.CombatStyle.Value == 1 then
			local model = folder.Guard.WeaponEquipped:Clone()
			model.Parent = char
			weldPart(char["Right Arm"],model)
		elseif stats.CombatStyle.Value == 2 then
			local model = folder.Stack.WeaponEquipped:Clone()
			model.Parent = char
			weldPart(char["Left Arm"],model)
		elseif stats.CombatStyle.Value == 3 then
			local model = folder.Focus.WeaponEquipped:Clone()
			model.Parent = char
			weldPart(char["Right Arm"],model)
		end
	elseif char.InCombat.Value == false then
		if stats.CombatStyle.Value == 0 then
			local model = folder.Combo.WeaponUnequip:Clone()
			model.Parent = char
			weldPart(char.Torso,model)
		elseif stats.CombatStyle.Value == 1 then
			local model = folder.Guard.WeaponUnequip:Clone()
			model.Parent = char
			weldPart(char.Torso,model)
		elseif stats.CombatStyle.Value == 2 then
			local model = folder.Stack.WeaponUnequip:Clone()
			model.Parent = char
			weldPart(char.Torso,model)
		elseif stats.CombatStyle.Value == 3 then
			local model = folder.Focus.WeaponUnequip:Clone()
			model.Parent = char
			weldPart(char.Torso,model)
		end
	end
end

char.InCombat.Changed:Connect(weaponappearance)
stats.CombatStyle.Changed:Connect(weaponappearance)
weaponappearance()

function movementupdate()
	char.Humanoid.WalkSpeed = char.Stats.Speed.Value
	char.Humanoid.JumpPower = char.Stats.Jump.Value
end
char.Stats.Speed.Changed:Connect(movementupdate)
char.Stats.Jump.Changed:Connect(movementupdate)

while wait(10) do
	movementupdate()
end