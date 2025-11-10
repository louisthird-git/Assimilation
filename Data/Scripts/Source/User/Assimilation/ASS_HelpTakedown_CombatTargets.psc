Scriptname Assimilation:ASS_HelpTakedown_CombatTargets extends RefCollectionAlias
	{the combat targets player could kill}

Group ModScripts
	Assimilation:ASS_HelpTakedown Property ASS_HelpTakedown Auto Const Mandatory
		{Help Takedown script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const
		{the player}
EndGroup

Group ModAssets
	RefCollectionAlias Property CombatTargets Auto
		{This reference collection}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	RegisterForDeath()
EndEvent

Event OnAliasReset()
	RegisterForDeath()
EndEvent

Event OnAliasShutdown()
	UnregisterForDeath()
	RemoveAll()
EndEvent

Event OnDeath(ObjectReference akSenderRef, Actor akKiller)
	If !GetOwningQuest().IsRunning()
		UnregisterForDeath()
		RemoveAll()
	Else
		If akKiller == PlayerRef
			Actor kVictim = akSenderRef as Actor
			ASS_HelpTakedown.CheckCount(kVictim)
		EndIf
		RemoveRef(akSenderRef)
	EndIf
EndEvent

; ======================================== UTILITY

Function RegisterForDeath()
	RegisterForRemoteEvent(CombatTargets, "OnDeath")
EndFunction

Function UnregisterForDeath()
	UnregisterForRemoteEvent(CombatTargets, "OnDeath")
EndFunction