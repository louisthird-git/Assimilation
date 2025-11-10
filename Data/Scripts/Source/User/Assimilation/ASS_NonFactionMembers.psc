Scriptname Assimilation:ASS_NonFactionMembers extends RefCollectionAlias
	{Actors that are not part of your faction}

Group ModScripts
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
EndGroup

Group ModAssets
	RefCollectionAlias Property NonFactionMembersRef Auto
		{This reference collection}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	If GetOwningQuest().IsRunning()
		RegisterForDeath()
	EndIf
EndEvent

Event OnAliasReset()
	If GetOwningQuest().IsRunning()
		RegisterForDeath()
	EndIf
EndEvent

Event OnAliasShutdown()
	UnregisterForDeath()
	RemoveAll()
EndEvent

Event OnDeath(ObjectReference akSenderRef, Actor akKiller)
	If !GetOwningQuest().IsRunning()
		UnregisterForDeath()
		RemoveAll()
	Else
		Actor kVictim = akSenderRef as Actor
		ASS_Faction.Killed(kVictim, akKiller, false)
		RemoveRef(akSenderRef)
	EndIf
EndEvent

; ======================================== UTILITY

Function RegisterForDeath()
	RegisterForRemoteEvent(NonFactionMembersRef, "OnDeath")
EndFunction

Function UnregisterForDeath()
	UnregisterForRemoteEvent(NonFactionMembersRef, "OnDeath")
EndFunction
