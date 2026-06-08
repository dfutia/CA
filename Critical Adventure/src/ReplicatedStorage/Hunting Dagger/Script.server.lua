local model = script.Parent
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Transparency = NumberSequence.new(1, 1)
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Transparency = NumberSequence.new(0.8, 1)
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Transparency = NumberSequence.new(0.6, 1)
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Transparency = NumberSequence.new(0.4, 1)
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Transparency = NumberSequence.new(0.2, 1)
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Transparency = NumberSequence.new(0, 1)
	end
end
wait(10)
model.Fleeing.Value = true
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Color = ColorSequence.new(Color3.fromRGB(255,131,131), Color3.fromRGB(255,131,131))
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Color = ColorSequence.new(Color3.fromRGB(255,162,162), Color3.fromRGB(255,162,162))
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Color = ColorSequence.new(Color3.fromRGB(255,193,193), Color3.fromRGB(255,193,193))
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Color = ColorSequence.new(Color3.fromRGB(255,224,224), Color3.fromRGB(255,224,224))
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Color = ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(255,255,255))
	end
end
wait(0.01)