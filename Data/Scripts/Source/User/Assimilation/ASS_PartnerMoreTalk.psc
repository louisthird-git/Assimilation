Scriptname Assimilation:ASS_PartnerMoreTalk extends ReferenceAlias
	{additional partners}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Talk Property ASS_Talk Auto Const Mandatory
		{Talk script}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	Actor kActor = GetActorRef()
	If kActor != None
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Adding Partner Actor:" + kActor)
		ASS_Talk.PartnerCount += 1
	EndIf
EndEvent

