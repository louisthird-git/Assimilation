Scriptname Assimilation:ASS_PartnerMoreEnding extends ReferenceAlias
	{additional partners}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Ending Property ASS_Ending Auto Const Mandatory
		{Ending script}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	Actor kActor = GetActorRef()
	If kActor != None
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Adding More Partner Actor:" + kActor)
		ASS_Ending.PartnerCount += 1
	EndIf
EndEvent