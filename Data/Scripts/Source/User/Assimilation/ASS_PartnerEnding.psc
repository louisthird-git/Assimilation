Scriptname Assimilation:ASS_PartnerEnding extends ReferenceAlias
	{Endings Partner script}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Ending Property ASS_Ending Auto Const Mandatory
		{Ending script}
EndGroup

Group ModAssets
	Int Property RefStartDistance Auto Const Mandatory
		{the reference starting distance to player}
	Int Property EndingStage Auto Const Mandatory
		{the ending stage}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	Actor kActor = GetActorRef()
	If kActor != None
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasInit: Partner:" + kActor + " DisplayName:" + kActor.GetDisplayName() + " Race:" + kActor.GetRace())
		ASS_Ending.SetSavedPartner(kActor)
		ASS_Ending.PartnerCount += 1
		If RefStartDistance > 0
			ASS_Util.MoveActorToActor(kActor, Game.GetPlayer(), RefStartDistance)
		EndIf
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasInit: Partner:" + kActor)
	EndIf
EndEvent

Event OnDeath(Actor akKiller)
	If EndingStage > 0
		GetOwningQuest().SetStage(EndingStage)
	EndIf
EndEvent