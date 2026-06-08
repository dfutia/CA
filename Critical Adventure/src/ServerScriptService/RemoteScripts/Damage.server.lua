local remotes=game.ReplicatedStorage.Remotes
local remote=game.ReplicatedStorage.Remotes.Damage

function shownumber(character,target,number,style)
	local eff = game.ReplicatedStorage.Effects.Number:Clone()
	local r1 = math.random(-2,2)
	local r2 = math.random(1,2)
	local r3 = math.random(-2,2)
	eff.Display.Text.TextColor3 = Color3.fromRGB(255, 100, 100)
	eff.Display.Text.Text = ("-"..number.."")
	if number == "MISS" then
		eff.Display.Text.TextColor3 = Color3.fromRGB(170, 170, 170)
		eff.Display.Text.Text = ("MISS")
	end
	if style == "Critical" then
		eff.Display.Text.TextSize = 35
		local particleeff = game.ReplicatedStorage.Effects.CriticalHitEffect:Clone()
		particleeff.Parent = target.Torso
		game.Debris:AddItem(particleeff,5)
	elseif style == "Combo" or style == "Stack" or style == "Focus" then
		r1 = math.random(-4,4)
		r2 = math.random(2,4)
		r3 = math.random(-4,4)
		if style == "Combo" then
			eff.Display.Text.TextSize = 35
		elseif style == "Stack" then
			eff.Display.Text.TextSize = 20
		elseif style == "Focus" then
			eff.Display.Text.TextSize = 40
		end
	elseif style == "ReducedDamage" then
		eff.Display.Text.TextColor3 = Color3.fromRGB(200, 50, 50)
		eff.Display.Text.Text = ("<-"..number..">")
	elseif style == "EnemyBlocked" then
		target.Torso.Blocked:Play()
		eff.Display.Text.TextColor3 = Color3.fromRGB(200, 200, 200)
		eff.Display.Text.Text = ("(-"..number..")")
	elseif style == "Enemy" then
		eff.Display.Text.TextColor3 = Color3.fromRGB(200, 0, 0)
	end
	local velocity = Instance.new("BodyVelocity")
	velocity.MaxForce = Vector3.new(10*10^10, 10*10^10, 10*10^10)
	velocity.Velocity = Vector3.new(r1,r2,r3)
	velocity.Parent = eff
	eff.CFrame = target.Torso.CFrame*CFrame.new(r1,r2,r3)
	eff.Parent = game.Workspace
	game.Debris:AddItem(eff,1)
end

function inflictburn(player,victim)
	local burn = game.ReplicatedStorage.Effects.StatusEffect.Burn:Clone()
	burn.Owner.Value = player.Character
	burn.Parent = victim
end

function dealsdamage(player,victim,amount)
	if victim.Health.Value > 0 then
		local damagevaluename = player.Name
		if victim.Parent.PlayerDamage:FindFirstChild(damagevaluename) == nil then
			local damagevalue = Instance.new("NumberValue")
			damagevalue.Name = player.Name
			damagevalue.Value = math.floor(((amount)*10)+0.5)/10
			damagevalue.Parent = victim.Parent.PlayerDamage
		else
			victim.Parent.PlayerDamage:WaitForChild(damagevaluename).Value = victim.Parent.PlayerDamage:WaitForChild(damagevaluename).Value + amount
			if victim.Parent.PlayerDamage:WaitForChild(damagevaluename).Value > victim.MaxHealth.Value then
				victim.Parent.PlayerDamage:WaitForChild(damagevaluename).Value = victim.MaxHealth.Value 
			end
		end
		victim.Health.Value = victim.Health.Value - amount
		local tag = Instance.new("ObjectValue")
		tag.Name = "SuccessfulHit"
		tag.Value = victim
		tag.Parent = player.Character.PassiveItems
		game.Debris:AddItem(tag,5)
	end
end

remote.OnServerEvent:Connect(function(player, target, model, attacker, damagetype)
	if target == player.Character and target:FindFirstChild("Humanoid") then -- Is a player
		if model == "Void" then
			target.Humanoid.Health = 0
			print("Big oof")
		return end
		if attacker ~= "Obby" then
			local attackerdamage = model.Owner.Value.Stats.Damage.Value
			local attackerdamagebonus = 100+model.Owner.Value.Stats.AttackBuff.Value
			local attackeddefensebonus = 100+player.Character.Stats.DefenseBuff.Value
			if attackeddefensebonus <= 0 then
				attackeddefensebonus = 1
			end
			local damage = math.floor((((attackerdamage*attackerdamagebonus)/attackeddefensebonus)*10)+0.5)/10
			if damagetype == "Normal" then
				damage = damage-player.Character.Stats.Defense.Value
			end
			if damage <= 0 then
				damage = 1
			end
			if target.Head:FindFirstChild("GuardStyle") then
				local guardeddamage = math.floor(((damage-((damage*target.Head.GuardStyle.Guard.Value)/100))*10)+0.5)/10
				if target.Stats.CurrentShield.Value > 0 and damagetype ~= "Piercing" then
					shownumber(player.Character,target,guardeddamage,"EnemyBlocked")
					if guardeddamage > target.Stats.CurrentShield.Value then
						local shieldbreakdamage = math.floor(((guardeddamage-target.Stats.CurrentShield.Value)*10)+0.5)/10
						shownumber(player.Character,target,shieldbreakdamage,"Enemy")
						target.Humanoid.Health = target.Humanoid.Health - shieldbreakdamage
						target.Head.GuardStyle:Destroy()
						print("Taken "..shieldbreakdamage.." damage!")
					end
					target.Stats.CurrentShield.Value = target.Stats.CurrentShield.Value - guardeddamage
					if target.Head:FindFirstChild("GuardStyle") then
						target.Head.GuardStyle:Destroy()
					end
					print("Blocked "..guardeddamage.." damage!!")
				else
					shownumber(player.Character,target,guardeddamage,"ReducedDamage")
					target.Humanoid.Health = target.Humanoid.Health - guardeddamage
					if target.Head:FindFirstChild("GuardStyle") then
						target.Head.GuardStyle:Destroy()
					end
					print("Taken "..guardeddamage.." reduced damage!")
				end
			else
				if target.Stats.CurrentShield.Value > 0 and damagetype ~= "Piercing" then
					shownumber(player.Character,target,damage,"EnemyBlocked")
					if damage > target.Stats.CurrentShield.Value then
						local shieldbreakdamage = math.floor(((damage-target.Stats.CurrentShield.Value)*10)+0.5)/10
						shownumber(player.Character,target,shieldbreakdamage,"Enemy")
						target.Humanoid.Health = target.Humanoid.Health - shieldbreakdamage
						print("Taken "..shieldbreakdamage.." damage!")
					end
					target.Stats.CurrentShield.Value = target.Stats.CurrentShield.Value - damage
					print("Blocked "..damage.." damage!!")
				else
					shownumber(player.Character,target,damage,"Enemy")
					target.Humanoid.Health = target.Humanoid.Health - damage
					print("Taken "..damage.." damage!")
				end
			end
		elseif attacker == "Obby" then
			local attackerdamage = model.Damage.Value
			local attackeddefensebonus = 100+player.Character.Stats.DefenseBuff.Value
			if attackeddefensebonus <= 0 then
				attackeddefensebonus = 1
			end
			local damage = math.floor((((attackerdamage*100)/attackeddefensebonus)*10)+0.5)/10
			damage = damage-player.Character.Stats.Defense.Value
			shownumber(player.Character,target,damage,"Enemy")
			target.Humanoid.Health = target.Humanoid.Health - damage
			print("Taken "..damage.." damage!")
		end
	end
	if target:FindFirstChild("Enemy") and target:FindFirstChild("Health") then -- Is an AI
		if model ~= nil and model.Owner.Value == player.Character then -- Real Orb
			local distance = 15
			if (model.TruePosition.Value-player.Character.HumanoidRootPart.Position).magnitude <= distance or (model.TruePosition.Value+Vector3.new(0,distance,0)-player.Character.HumanoidRootPart.Position).magnitude <= distance or (model.TruePosition.Value+Vector3.new(0,-distance,0)-player.Character.HumanoidRootPart.Position).magnitude <= distance then
				if target:FindFirstChild("Immune") then
					shownumber(player.Character,target,"MISS")
					print("Target immuned!")
					model:Destroy()
				else
					if model.Name ~= "ArrowOrb" then
						local attackerdamage = math.random(player.Character.Stats.MinDamage.Value,player.Character.Stats.MaxDamage.Value)
						local attackerdamagebonus = 100+player.Character.Stats.AttackBuff.Value
						local attackeddefensebonus = 100+target.Stats.DefenseBuff.Value
						if attackeddefensebonus <= 0 then
							attackeddefensebonus = 1
						end
						local r = ((attackerdamage*attackerdamagebonus)/attackeddefensebonus)-target.Stats.Defense.Value
						if r <= 0 then
							r = 1
						end
						local critical = math.random(player.Character.Stats.CriticalChance.Value/player.Character.Stats.CriticalChance.Value,100/player.Character.Stats.CriticalChance.Value)
						if critical == 1 then
							shownumber(player.Character,target,player.Character.Stats.MaxDamage.Value*2,"Critical")
							dealsdamage(player,target,player.Character.Stats.MaxDamage.Value*2)
							print("Critical hit with "..(player.Character.Stats.MaxDamage.Value*2).." damage!!")
						else
							shownumber(player.Character,target,r)
							dealsdamage(player,target,r)
							print("Deals "..r.." damage!")
						end
						--
						if player.Character.Stats.CurrentMana.Value < player.Character.Stats.Mana.Value then
							local restorepower = (player.Character.Stats.Mana.Value*20)/100
							local eff = game.ReplicatedStorage.Effects.Text:Clone()
								local r1 = math.random(-2,2)
								local r2 = math.random(1,3)
								local r3 = math.random(-2,2)
								local velocity = Instance.new("BodyVelocity")
								velocity.MaxForce = Vector3.new(10*10^10, 10*10^10, 10*10^10)
								velocity.Velocity = Vector3.new(r1,r2,r3)
								velocity.Parent = eff
							eff.Display.Text.TextColor3 = Color3.fromRGB(0, 170, 255)
							eff.Display.Text.Text = ("+"..restorepower.."")
							eff.CFrame = player.Character.Torso.CFrame
							eff.Parent = game.Workspace
							local healeff = game.ReplicatedStorage.Effects.RestoreEffect:Clone()
							healeff.Parent = player.Character.Torso
							game.Debris:AddItem(healeff,5)
							player.Character.Stats.CurrentMana.Value = player.Character.Stats.CurrentMana.Value + restorepower
							game.Debris:AddItem(eff,1)
							print("Restored "..restorepower.." Mana")
						end
						--
						local burnchance = math.random(player.Character.Stats.EffectChances.Burn.Value/player.Character.Stats.EffectChances.Burn.Value,100/player.Character.Stats.EffectChances.Burn.Value)
						if burnchance == 1 then
							inflictburn(player,target)
						end
					end
					if target:FindFirstChild("Torso") ~= nil and target:FindFirstChild("HumanoidRootPart") ~= nil then
						if model.Name == "SwordOrb" then -- Combo function
							local combotag
							if player.Character.Head:FindFirstChild("ComboStyle") == nil then
								combotag = game.ReplicatedStorage.PlayerAttacks.ComboStyle:Clone()
								combotag.Combo.Value = 0
								combotag.Text.Text = "COMBO x1"
								combotag.Parent = player.Character.Head
							elseif player.Character.Head:FindFirstChild("ComboStyle") then
								local oldcombo = player.Character.Head.ComboStyle.Combo.Value
								player.Character.Head.ComboStyle:Destroy()
								combotag = game.ReplicatedStorage.PlayerAttacks.ComboStyle:Clone()
								combotag.Combo.Value = oldcombo + 1
								combotag.Text.Text = "COMBO x"..(combotag.Combo.Value+1)..""
								combotag.Parent = player.Character.Head
							end
							if combotag.Combo.Value > 0 then
								local attackerdamage = (player.Character.Stats.MaxDamage.Value*(combotag.Combo.Value*50))/100
								local attackerdamagebonus = 100+player.Character.Stats.AttackBuff.Value
								local attackeddefensebonus = 100+target.Stats.DefenseBuff.Value
								if attackeddefensebonus <= 0 then
									attackeddefensebonus = 1
								end
								local combobonusdamage = ((attackerdamage*attackerdamagebonus)/attackeddefensebonus)-target.Stats.Defense.Value
								if combobonusdamage <= 0 then
									combobonusdamage = 1
								end
								local particleeff = game.ReplicatedStorage.Effects.ComboEffect:Clone()
								particleeff.Parent = target.Torso
								game.Debris:AddItem(particleeff,5)
								shownumber(player.Character,target,combobonusdamage,"Combo")
								dealsdamage(player,target,combobonusdamage)
								print("Deals "..combobonusdamage.." bonus damage!")
							end
						end
						if model.Name == "ShieldOrb" then
							if player.Character.Head:FindFirstChild("GuardStyle") == nil then
								local guardtag = game.ReplicatedStorage.PlayerAttacks.GuardStyle:Clone()
								guardtag.Guard.Value = 10
								guardtag.Text.Text = "GUARD 10%"
								guardtag.Parent = player.Character.Head
							elseif player.Character.Head:FindFirstChild("GuardStyle") then
								if player.Character.Head.GuardStyle.Guard.Value < 100 then
									player.Character.Head.GuardStyle.Guard.Value = player.Character.Head.GuardStyle.Guard.Value + 15
									if player.Character.Head.GuardStyle.Guard.Value > 100 then
										player.Character.Head.GuardStyle.Guard.Value = 100
									end
									player.Character.Head.GuardStyle.Text.Text = "GUARD "..player.Character.Head.GuardStyle.Guard.Value.."%"
								end
							end
						end
						if model.Name == "BowOrb" then -- Stack function
							local rx = math.random(-40,40)
							local ry = math.random(6,7)
							local rz = math.random(-40,40)
							local position=target.Parent.EnemyLocation.Position
							local set=math.random(5,40)
							local ray=Ray.new(position,CFrame.new(position,target.Parent.EnemyLocation.Position+Vector3.new(rx,0,rz)).lookVector.unit*set)
							local ignore={target,target.Parent}
							local hit,pos=workspace:FindPartOnRayWithIgnoreList(ray,ignore)
							local orb = game.ReplicatedStorage.PlayerAttacks.ArrowOrb:Clone()
							orb.Owner.Value = player.Character
							orb.Targeting.Value = target
							orb:SetPrimaryPartCFrame(CFrame.new(pos,pos+target.Parent.EnemyLocation.CFrame.lookVector)*CFrame.new(0,ry,0)*CFrame.new(0,0,2))
							local postag = Instance.new("Vector3Value")
							postag.Name = "TruePosition"
							postag.Value = orb.Base.Position
							postag.Parent = orb
							orb.Parent = target.Holder.Value:FindFirstChild(player.Name)
							game.Debris:AddItem(orb,30)
							if player.Character.Head:FindFirstChild("StackStyle") then
								if player.Character.Head.StackStyle.Stack.Value > 0 then
									for i = 1,player.Character.Head.StackStyle.Stack.Value do
										if target:FindFirstChild("Torso") ~= nil and target:FindFirstChild("HumanoidRootPart") ~= nil then
											player.Character.Head.StackStyle.Stack.Value = player.Character.Head.StackStyle.Stack.Value - 1
											player.Character.Head.StackStyle.Text.Text = ""..player.Character.Head.StackStyle.Stack.Value.." ARROWS"
											if player.Character.Head.StackStyle.Stack.Value <= 0 then
												player.Character.Head.StackStyle.Text.Text = ""
											end
											local attackerdamage = math.random(player.Character.Stats.MinDamage.Value,player.Character.Stats.MaxDamage.Value)
											local attackerdamagebonus = 100+player.Character.Stats.AttackBuff.Value
											local attackeddefensebonus = 100+target.Stats.DefenseBuff.Value
											if attackeddefensebonus <= 0 then
												attackeddefensebonus = 1
											end
											local r = ((attackerdamage*attackerdamagebonus)/attackeddefensebonus)-target.Stats.Defense.Value
											if r <= 0 then
												r = 1
											end
											shownumber(player.Character,target,r,"Stack")
											dealsdamage(player,target,r)
											print("Rapidly deals "..r.." damage!")
										end
									end
								end
							end
						end
						if model.Name == "ArrowOrb" then
							if player.Character.Head:FindFirstChild("StackStyle") == nil then
								local stacktag = game.ReplicatedStorage.PlayerAttacks.StackStyle:Clone()
								stacktag.Stack.Value = 1
								stacktag.Text.Text = "1 ARROWS"
								stacktag.Parent = player.Character.Head
							elseif player.Character.Head:FindFirstChild("StackStyle") then
								player.Character.Head.StackStyle.Stack.Value = player.Character.Head.StackStyle.Stack.Value + 1
								player.Character.Head.StackStyle.Text.Text = ""..player.Character.Head.StackStyle.Stack.Value.." ARROWS"
							end
						end
						if model.Name == "StaffOrb" then
							if target.Head:FindFirstChild("FocusStyle") == nil then
								local focustag = game.ReplicatedStorage.PlayerAttacks.FocusStyle:Clone()
								focustag.Hits.Value = 1
								focustag.Parent = target.Head
								game.Debris:AddItem(focustag,4)
							elseif target.Head:FindFirstChild("FocusStyle") then
								if target.Head.FocusStyle.Hits.Value < 3 then
									local previous = target.Head.FocusStyle.Hits.Value
									target.Head.FocusStyle:Destroy()
									local focustag = game.ReplicatedStorage.PlayerAttacks.FocusStyle:Clone()
									focustag.Hits.Value = previous + 1
									if focustag.Hits.Value == 2 then
										focustag.Image.ImageColor3 = Color3.fromRGB(100,100,255)
									elseif focustag.Hits.Value == 3 then
										focustag.Image.ImageColor3 = Color3.fromRGB(50,50,255)
									end
									focustag.Parent = target.Head
									game.Debris:AddItem(focustag,5)
								elseif target.Head.FocusStyle.Hits.Value >= 3 then
									local focusdamage = player.Character.Stats.MaxDamage.Value*3
									target.Head.FocusStyle:Destroy()
									shownumber(player.Character,target,focusdamage)
									dealsdamage(player,target,focusdamage)
									print("Focusing and deals "..focusdamage.." damage!!")
								end
							end
						end
					end
					model:Destroy()
				end
			end
		end
	end
end)