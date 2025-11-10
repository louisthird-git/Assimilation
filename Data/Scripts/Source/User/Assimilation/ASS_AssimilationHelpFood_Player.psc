Scriptname Assimilation:ASS_AssimilationHelpFood_Player extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_HelpFood Property ASS_HelpFood Auto Const Mandatory
		{Food script}
EndGroup

Group ModAssets
	Keyword Property ObjectTypeFood Auto Const Mandatory
		{food object type}
EndGroup

; ======================================== EVENTS

Event OnPlayerLoadGame()
	AddInventoryEventFilter(ObjectTypeFood)
	ASS_HelpFood.CheckCount()
EndEvent

Event OnAliasInit()
	AddInventoryEventFilter(ObjectTypeFood)
	ASS_HelpFood.CheckCount()
EndEvent

Event OnAliasReset()
	AddInventoryEventFilter(ObjectTypeFood)
	ASS_HelpFood.CheckCount()
EndEvent

Event OnAliasShutdown()
	RemoveInventoryEventFilter(ObjectTypeFood)
EndEvent

Event OnItemAdded(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
	ASS_HelpFood.CheckCount()
EndEvent

Event OnItemRemoved(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akDestContainer)
	ASS_HelpFood.CheckCount()		
EndEvent