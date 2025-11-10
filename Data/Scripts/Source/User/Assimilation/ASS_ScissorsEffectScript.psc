Scriptname Assimilation:ASS_ScissorsEffectScript extends activemagiceffect

Group ModScripts
	Assimilation:ASS_Hotkeys Property ASS_Hotkeys Auto Const Mandatory
		{Hotkeys script}
	Assimilation:ASS_Player Property ASS_Player Auto Const Mandatory
		{Player script}
EndGroup

Group ModAssets
	Potion Property AssimilationScissorsPotion Auto Const Mandatory
		{Scissors potion}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	If ASS_Hotkeys.GiveConsumableOnUse()
		; triggers AssimilationMainQuest.PlayerRef.ASS_Player.OnScissors from AssimilationMainQuest.PlayerRef.ASS_Player.OnItemAdded
		Game.GetPlayer().AddItem(AssimilationScissorsPotion, 1, true)
	Else
		; triggers AssimilationMainQuest.PlayerRef.ASS_Player.OnScissors directly
		ASS_Player.OnScissors(AssimilationScissorsPotion, None)
	EndIf
EndEvent