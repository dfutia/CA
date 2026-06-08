local model = script.Parent
game.Debris:AddItem(model,10)
wait(0.5)

for i = 1,15 do
	for index, child in pairs(model:GetDescendants()) do
		if child.Name == "Position"..i.."" then
			coroutine.resume(coroutine.create(function()
				local blast = model.Projectile.Value:Clone()
				blast.Owner.Value = model.Owner.Value
				blast:SetPrimaryPartCFrame(child.CFrame)
				blast.Parent = model.Owner.Value.Holder.Value
				game.Debris:AddItem(blast,10)
				
				child:Destroy()
				
				for i = 1,5 do
					wait(0.01)
					local cfram = blast.Part.CFrame
					blast.Part.Size = blast.Part.Size - Vector3.new(2,2,2)
					blast.Part.CFrame = cfram
					blast.Part.Transparency = blast.Part.Transparency + 0.2
				end
				
				blast:Destroy()
			end))
		end
	end
	wait(0.01)
end

wait(1)
model:Destroy()