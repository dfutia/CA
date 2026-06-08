local player=game.Players.LocalPlayer
local mouse=player:GetMouse()

mouse.Button1Down:connect(function()
	local process = false
	local item = nil
	local itemtype = "unknown"
	if mouse.Target~=nil and mouse.Target.Parent~=nil then
		if (mouse.Target.Position-player.Character.HumanoidRootPart.Position).magnitude <= 25 then
			if mouse.Target.Parent.Name == "Shop" then
				for index, child in pairs(game.ReplicatedStorage.Items.PassiveItems:GetChildren()) do
					if child.Name == mouse.Target.Name then
						process = true
						item = child
						itemtype = "passive"
					end
				end
				for index, child in pairs(game.ReplicatedStorage.Items.ActiveItems:GetChildren()) do
					if child.Name == mouse.Target.Name then
						process = true
						item = child
						itemtype = "active"
					end
				end
				for index, child in pairs(game.ReplicatedStorage.Items.Materials:GetChildren()) do
					if child.Name == mouse.Target.Name then
						process = true
						item = child
						itemtype = "material"
					end
				end
				if process == true then
					if script.Parent.Adventure.Shop:FindFirstChild("ShopFrame") then
						script.Parent.Adventure.Shop.ShopFrame:Destroy()
					end
					local frame = script.ShopFrame:Clone()
					frame.Owner.Value = mouse.Target
					frame.ItemName.Text = ""..item.Name.." - "..mouse.Target.Cost.Value.." Gold"
					frame.Icon.Image = item.Icon.Image
					frame.Desc.Text = item.Desc1.Value
					frame.Visible = true
					frame.Parent = script.Parent.Adventure.Shop
				end
			end
		end
	end
end)