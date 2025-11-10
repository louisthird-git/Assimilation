Scriptname Assimilation:ASS_HelpDefault extends Quest
	{This Quest starts when no Help Quest is matched}

Group ModScripts
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group ModAssets
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{the Partner}
EndGroup

; ======================================== UTILITY

Function FinishHelpQuest()
	ASS_API.FinishHelpQuest(Self, Alias_Partner.GetActorRef())
EndFunction

Function EvaluatePartnerPackage()
	Actor a = Alias_Partner.GetActorRef()
	If a
		a.EvaluatePackage(true)
	EndIf
EndFunction