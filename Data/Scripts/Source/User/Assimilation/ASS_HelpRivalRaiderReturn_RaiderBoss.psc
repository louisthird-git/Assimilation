Scriptname Assimilation:ASS_HelpRivalRaiderReturn_RaiderBoss extends ReferenceAlias

Event OnDying(Actor akActor)
	GetOwningQuest().SetStage(400)
EndEvent