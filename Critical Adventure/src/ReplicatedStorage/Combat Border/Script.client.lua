local model = script.Parent
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Color = ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(0,0,0))
	end
end
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Transparency = NumberSequence.new(1, 1)
	end
end
wait(0.01)
for i,m in ipairs(model:GetChildren()) do
	if m.ClassName == "Part" and m:FindFirstChild("Beam") then
		m.Beam.Transparency = NumberSequence.new(0.9, 1)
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
		m.Beam.Transparency = NumberSequence.new(0.7, 1)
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
		m.Beam.Transparency = NumberSequence.new(0.5, 1)
	end
end