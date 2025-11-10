Scriptname Assimilation:ASS_OverseerRef extends ReferenceAlias
	{the Overseer}

Group ModScripts
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
		{Overseer script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the Player}
EndGroup

Event OnDeath(Actor akKiller)
	If akKiller == PlayerRef
		ASS_Message.Show(194)
		ASS_Overseer.RewindAssimilation()
	Else
		ASS_Message.Show(193)
	EndIf
	ASS_Overseer.RestartOverseer(300)
EndEvent
