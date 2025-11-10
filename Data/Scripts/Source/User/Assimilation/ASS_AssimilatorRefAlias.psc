Scriptname Assimilation:ASS_AssimilatorRefAlias extends ReferenceAlias
	{Actor that assimilates}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utilities script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{assimilation script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const
		{the player}
EndGroup

Group ModAssets
	Int Property RefStartDistance Auto Const Mandatory
		{the reference starting distance to player}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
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
EndEvent

Event OnAliasShutdown()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasShutdown: Assimilator:" + GetActorRef())
EndEvent

Event OnDying(Actor akKiller)
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Assimilator:" + GetActorRef() + " was killed by Actor:" + akKiller)
	ASS_Assimilation.CleanupDialog()
EndEvent