Scriptname Assimilation:ASS_AssimilationHelpMilkRun_Player extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_HelpMilkOfHumanKindness Property ASS_HelpMilkOfHumanKindness Auto Const Mandatory
		{Milk Run script}
EndGroup

Group ModAssets
	FormList Property Assimilation_MilkList Auto Const Mandatory
		{the list of milk types}
EndGroup

; ======================================== EVENTS

Event OnPlayerLoadGame()
	AddInventoryEventFilter(Assimilation_MilkList)
	ASS_HelpMilkOfHumanKindness.CheckCount()
EndEvent

Event OnAliasInit()
	AddInventoryEventFilter(Assimilation_MilkList)
	ASS_HelpMilkOfHumanKindness.CheckCount()
EndEvent

Event OnAliasReset()
	AddInventoryEventFilter(Assimilation_MilkList)
	ASS_HelpMilkOfHumanKindness.CheckCount()
EndEvent

Event OnAliasShutdown()
	RemoveInventoryEventFilter(Assimilation_MilkList)
EndEvent

Event OnItemAdded(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
	ASS_HelpMilkOfHumanKindness.CheckCount()
EndEvent

Event OnItemRemoved(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akDestContainer)
	ASS_HelpMilkOfHumanKindness.CheckCount()		
EndEvent
