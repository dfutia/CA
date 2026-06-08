local char = script.Parent
local animController = Instance.new("AnimationController")
animController.Parent = char
local animTrack = animController:LoadAnimation(char.Animation)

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
		weldPart(attach,char:FindFirstChild(""..attach.Name.."Model"))
	end
end

animTrack:Play()

char.Head.Display.Number.Text = char.Health.Value
char.Head.Display.Enabled = true

char.Health.Changed:Connect(function()
	if char.Health.Value <= 0 then
		if char.Holder.Value ~= nil then
			char.Holder.Value:Destroy()
		end
		char.Head.Display.Enabled = false
		char["Attack Function"].Disabled = true
		local list = char.TargetingList:Clone()
		list.Name = "EnemyDefeat"
		list.Parent = char.Parent
		local defeatedenemy = game.ReplicatedStorage.Enemy.OverworldDisplay:FindFirstChild(char.Name):Clone()
		for index, attach in pairs(char:GetChildren()) do
			if attach.ClassName == "defeatedenemy" and char:FindFirstChild(""..attach.Name.."Model") then
				weldPart(attach,char:FindFirstChild(""..attach.Name.."Model"))
			end
		end
		defeatedenemy:SetPrimaryPartCFrame(char.HumanoidRootPart.CFrame)
		defeatedenemy.Parent = game.Workspace
		script.Parent = defeatedenemy
		char:Destroy()
		wait(1.5)
		local defeatedeffect = game.ReplicatedStorage.Effects.DefeatedEffect:Clone()
		defeatedeffect.CFrame = defeatedenemy.HumanoidRootPart.CFrame
		defeatedeffect.Parent = game.Workspace
		game.Debris:AddItem(defeatedeffect,10)
		defeatedenemy:Destroy()
	return end
	char.Health.Value = math.floor((char.Health.Value*10)+0.5)/10
	char.Head.Display.Number.Text = char.Health.Value
end)