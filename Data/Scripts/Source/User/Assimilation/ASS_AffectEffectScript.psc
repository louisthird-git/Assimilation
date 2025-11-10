Scriptname Assimilation:ASS_AffectEffectScript extends activemagiceffect

Group ModScripts
	Assimilation:ASS_Hotkeys Property ASS_Hotkeys Auto Const Mandatory
		{Hotkeys script}
	Potion Property AssimilationAffectPotion Auto Const Mandatory
		{Potion}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	ASS_Hotkeys.AssimilationHotkey()
	Game.GetPlayer().AddItem(AssimilationAffectPotion, 1, true)
EndEvent
