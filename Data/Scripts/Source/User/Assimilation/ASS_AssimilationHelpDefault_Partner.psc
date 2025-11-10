Scriptname Assimilation:ASS_AssimilationHelpDefault_Partner extends ReferenceAlias
	{Reference Alias script}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const
		{the player}
EndGroup

Group ModAssets
	Int Property RefStartDistance Auto Const Mandatory
		{the reference starting distance to player}
	Int Property OnDeathStage Auto Const Mandatory
		{the stage switched to on reference death}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	ASS_Util.MoveActorToActor(GetActorRef(), PlayerRef, RefStartDistance)
EndEvent

Event OnDeath(Actor akKiller)
	GetOwningQuest().SetStage(OnDeathStage)
EndEvent