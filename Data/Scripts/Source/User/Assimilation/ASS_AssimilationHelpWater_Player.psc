Scriptname Assimilation:ASS_AssimilationHelpWater_Player extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_HelpWater Property ASS_HelpWater Auto Const Mandatory
		{Water script}
EndGroup

Group ModAssets
	Keyword Property ObjectTypeWater Auto Const Mandatory
		{water object type}
EndGroup

; ======================================== EVENTS

Event OnPlayerLoadGame()
	AddInventoryEventFilter(ObjectTypeWater)
	ASS_HelpWater.CheckCount()
EndEvent

Event OnAliasInit()
	AddInventoryEventFilter(ObjectTypeWater)
	ASS_HelpWater.CheckCount()
EndEvent

Event OnAliasReset()
	AddInventoryEventFilter(ObjectTypeWater)
	ASS_HelpWater.CheckCount()
EndEvent

Event OnAliasShutdown()
	RemoveInventoryEventFilter(ObjectTypeWater)
EndEvent

Event OnItemAdded(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
	ASS_HelpWater.CheckCount()
EndEvent

Event OnItemRemoved(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akDestContainer)
	ASS_HelpWater.CheckCount()		
EndEvent