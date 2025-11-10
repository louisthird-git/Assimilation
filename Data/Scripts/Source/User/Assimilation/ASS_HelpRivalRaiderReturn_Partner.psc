Scriptname Assimilation:ASS_HelpRivalRaiderReturn_Partner extends ReferenceAlias

Event OnDying(Actor akActor)
	GetOwningQuest().SetStage(400)
EndEvent