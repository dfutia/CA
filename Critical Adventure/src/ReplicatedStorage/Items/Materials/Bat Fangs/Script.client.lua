local item = script.Parent
local inventory = item.Parent.Parent.Parent

item.Button.MouseEnter:Connect(function()
	inventory.Description.ItemStats.Text.Text = item.Desc1.Value
	inventory.Description.ItemDesc.Text.Text = item.Desc2.Value
end)
item.Button.MouseLeave:Connect(function()
	inventory.Description.ItemStats.Text.Text = ""
	inventory.Description.ItemDesc.Text.Text = ""
end)