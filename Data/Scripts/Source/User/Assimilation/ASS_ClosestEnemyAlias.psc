Scriptname Assimilation:ASS_ClosestEnemyAlias extends RefCollectionAlias

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_ClosestBoss Property ASS_ClosestBoss Auto Const Mandatory
		{Closest boss script}
EndGroup

Group ModAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the Player}
EndGroup

Event OnDeath(ObjectReference akSender, Actor akKiller)
	If akKiller != PlayerRef
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Player did not kill Dead Actor")
		Return
	EndIf

	Actor akVictim = akSender as Actor
	If akVictim == None
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Dead Actor is not set")
		Return
	EndIf

	If !ASS_Util.BoolSetting("bRetributionEnemies:Retribution")
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Retribution for Enemies is disabled")
		Return
	EndIf

	ASS_ClosestBoss.RegisterKill(akVictim)
EndEvent