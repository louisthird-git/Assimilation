Scriptname Assimilation:ASS_ToggleBadWeatherGearScript extends activemagiceffect

Group ModScripts
	Assimilation:ASS_Hotkeys Property ASS_Hotkeys Auto Const Mandatory
		{Hotkeys script}
EndGroup

Group ModAssets
	Potion Property AssimilationToggleGasMaskPotion Auto Const Mandatory
		{Potion}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	If ASS_Hotkeys.GiveConsumableOnUse()
		Game.GetPlayer().AddItem(AssimilationToggleGasMaskPotion, 1, true)
	EndIf
	ASS_Hotkeys.GasMaskToggle()
EndEvent