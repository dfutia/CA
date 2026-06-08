local char = script.Parent.Parent
local stats = script.Stats.Value

char.Stats.MinDamage.Value = char.Stats.MinDamage.Value + stats.Damage.Value
char.Stats.MaxDamage.Value = char.Stats.MaxDamage.Value + stats.Damage.Value

char.Stats.MinDamage.Value = char.Stats.MinDamage.Value + stats.MinDamage.Value

char.Stats.MaxDamage.Value = char.Stats.MaxDamage.Value + stats.MaxDamage.Value

char.Stats.Defense.Value = char.Stats.Defense.Value + stats.Defense.Value

char.Stats.Health.Value = char.Stats.Health.Value + stats.Health.Value

char.Stats.Shield.Value = char.Stats.Shield.Value + stats.Shield.Value

char.Stats.Speed.Value = char.Stats.Speed.Value + stats.Speed.Value

char.Stats.Jump.Value = char.Stats.Jump.Value + stats.Jump.Value

char.Stats.Critical.Value = char.Stats.Critical.Value + stats.CriticalBonus.Value

char.Stats.CriticalChance.Value = char.Stats.CriticalChance.Value + stats.CriticalChance.Value