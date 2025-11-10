Scriptname Assimilation:ASS_AssimilationHelpBeerRun_Player extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_HelpBeerRun Property ASS_HelpBeerRun Auto Const Mandatory
		{Beer Run script}
EndGroup

Group ModAssets
	FormList Property Assimilation_BeerList Auto Const Mandatory
		{the list of beer types}
EndGroup

; ======================================== EVENTS

Event OnPlayerLoadGame()
	AddInventoryEventFilter(Assimilation_BeerList)
	ASS_HelpBeerRun.CheckCount()
EndEvent

Event OnAliasInit()
	AddInventoryEventFilter(Assimilation_BeerList)
	ASS_HelpBeerRun.CheckCount()
EndEvent

Event OnAliasReset()
	AddInventoryEventFilter(Assimilation_BeerList)
	ASS_HelpBeerRun.CheckCount()
EndEvent

Event OnAliasShutdown()
	RemoveInventoryEventFilter(Assimilation_BeerList)
EndEvent

Event OnItemAdded(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
	ASS_HelpBeerRun.CheckCount()
EndEvent

Event OnItemRemoved(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akDestContainer)
	ASS_HelpBeerRun.CheckCount()		
EndEvent

