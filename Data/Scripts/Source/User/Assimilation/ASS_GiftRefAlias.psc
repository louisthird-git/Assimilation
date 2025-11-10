Scriptname Assimilation:ASS_GiftRefAlias extends ReferenceAlias
	{Reference Alias script}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utilities script}
	Assimilation:ASS_Gift Property ASS_Gift Auto Const Mandatory
		{gift script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Group ModAssets
	Int Property RefStartDistance Auto Const Mandatory
		{the reference starting distance to player}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	Actor kActor = GetActorRef()
	If kActor != None
		ASS_Gift.SetSavedGiftor(kActor)
		ASS_Util.MoveActorToActor(kActor, PlayerRef, RefStartDistance)
	EndIf
EndEvent

Event OnAliasShutdown()
	ASS_Gift.SetSavedGiftor(None)
EndEvent

Event OnDeath(Actor akKiller)
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Giftor:" + GetActorRef() + " was killed by Actor:" + akKiller)
	GetOwningQuest().Stop()
EndEvent
