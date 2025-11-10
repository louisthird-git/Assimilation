Scriptname Assimilation:ASS_PlayerMenuEffectScript extends activemagiceffect

Group ModScripts
	Assimilation:ASS_Hotkeys Property ASS_Hotkeys Auto Const Mandatory
		{Hotkeys script}
	Potion Property AssimilationPlayerMenuPotion Auto Const Mandatory
		{Potion}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	ASS_Hotkeys.PlayerHotkey()
	Game.GetPlayer().AddItem(AssimilationPlayerMenuPotion, 1, true)
EndEvent
