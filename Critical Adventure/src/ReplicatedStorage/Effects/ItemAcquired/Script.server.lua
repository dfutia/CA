for i = 1,5 do
	wait(0.01)
	script.Parent.Size = script.Parent.Size - UDim2.new(1,0,0.4,0)
	script.Parent.Text.TextStrokeTransparency = script.Parent.Text.TextStrokeTransparency - 0.2
	script.Parent.Text.TextTransparency = script.Parent.Text.TextTransparency - 0.2
end
wait(2)
for i = 1,5 do
	wait(0.01)
	script.Parent.Size = script.Parent.Size + UDim2.new(1,0,0.4,0)
	script.Parent.Text.TextStrokeTransparency = script.Parent.Text.TextStrokeTransparency + 0.2
	script.Parent.Text.TextTransparency = script.Parent.Text.TextTransparency + 0.2
end
script.Parent:Destroy()