Scriptname Assimilation:ASS_NonFactionMembers extends RefCollectionAlias
	{Actors that are not part of your faction}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
		{Retribution script}
EndGroup

Group ModAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	RefCollectionAlias Property NonFactionMembersRef Auto
		{This reference collection}
EndGroup

Bool bAssimilationEnemiesRetribution

; ======================================== EVENTS

Event OnAliasInit()
	bAssimilationEnemiesRetribution = ASS_Util.BoolSetting("bAssimilationEnemies:Retribution")
	If GetOwningQuest().IsRunning()
		RegisterForDeath()
	EndIf
EndEvent

Event OnAliasReset()
	bAssimilationEnemiesRetribution = ASS_Util.BoolSetting("bAssimilationEnemies:Retribution")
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
		If akKiller == PlayerRef && bAssimilationEnemiesRetribution
			ASS_Retribution.StartRetribution(kVictim)
		EndIf			
		ASS_Faction.Killed(kVictim, akKiller, false, true)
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
