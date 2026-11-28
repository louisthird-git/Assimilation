Scriptname Assimilation:ASS_AssimilatorRefAlias extends ReferenceAlias
	{Actor that assimilates}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
		{Retribution script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const
		{the player}
EndGroup

Group ModAssets
	Int Property RefStartDistance Auto Const Mandatory
		{the reference starting distance to player}
EndGroup

Bool bAssimilationFriendsRetribution

; ======================================== EVENTS

Event OnAliasInit()
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")

	Actor kActor = GetActorRef()
	If kActor == None
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasInit: Assimilator Actor is not set")
		ASS_Assimilation.CleanupDialog()
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasInit: Assimilator:" + kActor + " DisplayName:" + kActor.GetDisplayName())
		ASS_Assimilation.SetSavedAssimilator(kActor)
		ASS_Util.MoveActorToActor(kActor, PlayerRef, RefStartDistance)

		Int iFaction = ASS_Util.DetermineFaction(kActor)
		ASS_Assimilation.TheftPasses = ASS_Util.BoolSetting("bTheftEnable:Theft") && ASS_Util.TheftFactionChancePasses(iFaction, true)
		ASS_Assimilation.OverseerPasses = ASS_Util.BoolSetting("bEnable:Overseer") && ASS_Util.OverseerFactionChancePasses(iFaction) && ASS_Assimilation.TheftPasses
	EndIf
EndEvent

Event OnAliasReset()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasReset: Assimilator:" + GetActorRef())
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")
EndEvent

Event OnAliasShutdown()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasShutdown: Assimilator:" + GetActorRef())
EndEvent

Event OnDeath(Actor akKiller)
	Actor kActor = GetActorRef()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AssimilatorRef Actor:" + kActor + " was killed by Actor:" + akKiller)
	If akKiller == PlayerRef && bAssimilationFriendsRetribution && kActor != None
		ASS_Retribution.StartRetribution(kActor)
	EndIf
	ASS_Assimilation.CleanupDialog()
EndEvent
