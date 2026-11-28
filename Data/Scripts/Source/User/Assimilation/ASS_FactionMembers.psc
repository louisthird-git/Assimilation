Scriptname Assimilation:ASS_FactionMembers extends RefCollectionAlias
	{Actors that are part of your faction}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
		{Retribution script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Group ModAssets
	RefCollectionAlias Property FactionMembersRef Auto
		{This reference collection}
EndGroup

Bool bAssimilationFriendsRetribution

; ======================================== EVENTS

Event OnAliasInit()
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")
	If GetOwningQuest().IsRunning()
		RegisterForDeath()
	EndIf
EndEvent

Event OnAliasReset()
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")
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
		If akKiller == PlayerRef && bAssimilationFriendsRetribution
			ASS_Retribution.StartRetribution(kVictim)
		EndIf
		ASS_Faction.Killed(kVictim, akKiller, true, true)
		RemoveRef(akSenderRef)
	EndIf
EndEvent

; ======================================== UTILITY

Function RegisterForDeath()
	RegisterForRemoteEvent(FactionMembersRef, "OnDeath")
EndFunction

Function UnregisterForDeath()
	UnregisterForRemoteEvent(FactionMembersRef, "OnDeath")
EndFunction
