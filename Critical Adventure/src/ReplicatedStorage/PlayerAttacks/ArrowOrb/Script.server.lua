local model = script.Parent
local folder = model.Parent

game.Workspace.DescendantRemoving:Connect(function(removed)
	if removed == model.Targeting.Value then
		model:Destroy()
	end
end)

function weldPart(part,welded)
	local C = welded:GetChildren()
	for i=1, #C do
		if C[i].className == "Part" or C[i].className == "UnionOperation" or C[i].className == "CornerWedgePart" or C[i].className == "WedgePart" then
			local W = Instance.new("Weld")
			W.Part0 = welded.Base
			W.Part1 = C[i]
			local CJ = CFrame.new(welded.Base.Position)
			local C0 = welded.Base.CFrame:inverse()*CJ
			local C1 = C[i].CFrame:inverse()*CJ
			W.C0 = C0
			W.C1 = C1
			W.Parent = welded.Base
		end
			local Y = Instance.new("Weld")
			Y.Part0 = part
			Y.Part1 = welded.Base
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

weldPart(model.Base,model)

for i = 1,10 do
	model.Base.Beam1.Transparency = NumberSequence.new((1-(0.2*i)), 1)
	model.Base.Beam2.Transparency = NumberSequence.new((1-(0.2*i)), 1)
	for index, child in pairs(model:GetChildren()) do
		if child.Name == "Part" then
			child.Transparency = child.Transparency - 0.1
		end
	end
	wait(0.02)
end