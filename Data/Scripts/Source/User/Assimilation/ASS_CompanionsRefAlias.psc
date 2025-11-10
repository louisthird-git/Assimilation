Scriptname Assimilation:ASS_CompanionsRefAlias extends ReferenceAlias
	{Reference Alias script}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
EndGroup

Group ModAssets
	Int Property OnDeathStage Auto Const Mandatory
		{the stage set when the reference dies}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Companion:" + GetActorRef() + " init")
EndEvent

Event OnAliasShutdown()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Companion:" + GetActorRef() + " shutdown")
EndEvent

Event OnDeath(Actor akKiller)
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Companion:" + GetActorRef() + " was killed by Actor:" + akKiller)
	GetOwningQuest().SetStage(OnDeathStage)
EndEvent

Event OnReset()
	GetOwningQuest().SetStage(OnDeathStage)
EndEvent