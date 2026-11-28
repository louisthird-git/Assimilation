Scriptname Assimilation:ASS_OverseerLate_Leader extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
		{Overseer script}
	Assimilation:ASS_LateOverseer Property ASS_LateOverseer Auto Const Mandatory
		{Late Overseer script}
EndGroup

Group ModAssets
	Int Property FailedQuestStage Auto Const Mandatory
		{the stage where the quest is failed but not done}
	Int Property ActorDeathMessageNumber Auto Const Mandatory
		{the message number when player kills actor}
EndGroup

Actor SavedActor = None

Actor Function GetSavedActor()
	If SavedActor == None
		Return GetActorRef()
	EndIf
	Return SavedActor
EndFunction

Function SetSavedActor(Actor a)
	SavedActor = a
EndFunction

Event OnAliasInit()
	SetSavedActor(GetActorRef())
EndEvent

Event OnDeath(Actor akKiller)
	Actor p = Game.GetPlayer()
	If akKiller == p
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Overseer Leader killed by Player")
		ASS_Message.Show(ActorDeathMessageNumber)
		ASS_Overseer.RewindAssimilation()
		ASS_LateOverseer.StartCombat(p)
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Overseer Leader died")
	EndIf
	If GetOwningQuest().GetStage() < FailedQuestStage
		GetOwningQuest().SetStage(FailedQuestStage)
	EndIf
EndEvent

Event OnAliasShutdown()
	Actor kActor = GetSavedActor()
	If kActor != None
		kActor.DeleteWhenAble()
	EndIf
	Clear()
EndEvent

Event OnCombatStateChanged(Actor akTarget, int aeCombatState)
	If aeCombatState == 0
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Overseer Leader Combat State Changed to NOT_IN_COMBAT")
	ElseIf aeCombatState == 1
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Overseer Leader Combat State Changed to IN_COMBAT")
	ElseIf aeCombatState == 2
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Overseer Leader Combat State Changed to SEARCHING")
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Overseer Leader Combat State Changed to UNKNOWN(" + aeCombatState + ")")
	EndIf
EndEvent
