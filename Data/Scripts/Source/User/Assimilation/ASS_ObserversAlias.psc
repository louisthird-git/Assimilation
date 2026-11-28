Scriptname Assimilation:ASS_ObserversAlias extends RefCollectionAlias

Event OnDeath(ObjectReference akSenderRef, Actor akKiller)
	If akSenderRef == None
		Return
	EndIf

	RemoveRef(akSenderRef)

	If GetCount() == 0
		GetOwningQuest().SetStage(100)
	EndIf
EndEvent