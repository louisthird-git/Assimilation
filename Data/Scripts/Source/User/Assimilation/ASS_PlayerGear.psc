Scriptname Assimilation:ASS_PlayerGear extends ReferenceAlias
	{Reference Alias script to track when the player gear is unlocked}

Group ModScripts
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
		{Theft script}
EndGroup

Group ModAssets
	Int Property LockedStage Auto Const Mandatory
		{the stage where the player gear is locked}
	Int Property UnlockedStage Auto Const Mandatory
		{the stage after the player gear is unlocked}
EndGroup

; ======================================== EVENTS

Event OnActivate(ObjectReference akActionRef)
	If akActionRef == Game.GetPlayer() && GetOwningQuest().GetStage() == LockedStage && GetReference().IsLocked() && ASS_Theft.IsUnlocked()
		GetReference().Unlock()
		GetOwningQuest().SetStage(UnlockedStage)
	EndIf
EndEvent
