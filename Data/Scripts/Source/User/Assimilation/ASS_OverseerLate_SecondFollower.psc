Scriptname Assimilation:ASS_OverseerLate_SecondFollower extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
		{Overseer script}
	Assimilation:ASS_LateOverseer Property ASS_LateOverseer Auto Const Mandatory
		{Late Overseer script}
EndGroup

Group ModAssets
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
		ASS_Message.Show(ActorDeathMessageNumber)
		ASS_Overseer.RewindAssimilation()
		ASS_LateOverseer.StartCombat(p)
	EndIf
EndEvent

Event OnAliasShutdown()
	Actor kActor = GetSavedActor()
	If kActor != None
		kActor.DeleteWhenAble()
	EndIf
	Clear()
EndEvent