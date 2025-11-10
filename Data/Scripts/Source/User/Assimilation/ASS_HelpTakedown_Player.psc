Scriptname Assimilation:ASS_HelpTakedown_Player extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_HelpTakedown Property ASS_HelpTakedown Auto Const Mandatory
		{Help Takedown script}
EndGroup

; ======================================== EVENTS

Event OnCombatStateChanged(Actor akTarget, int aeCombatState)
	If aeCombatState == 0
		ASS_HelpTakedown.StopRefreshTimer()
		ASS_HelpTakedown.ClearCombatTargets()
	ElseIf aeCombatState == 1 || aeCombatState == 2
		ASS_HelpTakedown.FillCombatTargets()
		ASS_HelpTakedown.StartRefreshTimer()	
	EndIf
EndEvent
