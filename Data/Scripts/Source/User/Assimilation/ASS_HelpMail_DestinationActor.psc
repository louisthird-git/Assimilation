Scriptname Assimilation:ASS_HelpMail_DestinationActor extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_HelpMail Property ASS_HelpMail Auto Const Mandatory
		{Mail help quest script}
EndGroup

Event OnDeath(Actor akKiller)
	If ASS_HelpMail.ParcelDestination == 1
		GetOwningQuest().SetStage(300)
	EndIf
EndEvent