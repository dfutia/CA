wait(.1)
game.StarterGui:SetCore('ChatMakeSystemMessage', {
	Text="[Security]: "..script.Text.Value,
	Color=script.Color.Value
})
wait()
script:Destroy()