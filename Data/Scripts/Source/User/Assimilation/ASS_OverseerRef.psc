Scriptname Assimilation:ASS_OverseerRef extends ReferenceAlias
	{the Overseer}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
		{Overseer script}
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
		{Retribution script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the Player}
EndGroup

Bool bAssimilationFriendsRetribution

; ======================================== EVENTS

Event OnAliasInit()
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")
EndEvent

Event OnAliasReset()
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")
EndEvent

Event OnDeath(Actor akKiller)
	Actor kActor = GetActorRef()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OverseerRef Actor:" + kActor + " was killed by Actor:" + akKiller)
	If akKiller == PlayerRef
		ASS_Message.Show(194)
		ASS_Overseer.RewindAssimilation()
		If bAssimilationFriendsRetribution && kActor != None
			ASS_Retribution.StartRetribution(kActor)
		EndIf
	Else
		ASS_Message.Show(193)
	EndIf
	ASS_Overseer.RestartOverseer(300)
EndEvent
