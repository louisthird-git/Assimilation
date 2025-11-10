Scriptname Assimilation:ASS_AssimilationHelpFetchAmmo_Player extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_HelpFetchAmmo Property ASS_HelpFetchAmmo Auto Const Mandatory
		{fetch ammo script}
EndGroup

; ======================================== EVENTS

Event OnPlayerLoadGame()
	AddInventoryEventFilter(ASS_HelpFetchAmmo.GetAmmoType())
	ASS_HelpFetchAmmo.CheckCount()
EndEvent

Event OnAliasInit()
	AddInventoryEventFilter(ASS_HelpFetchAmmo.GetAmmoType())
	ASS_HelpFetchAmmo.CheckCount()
EndEvent

Event OnAliasReset()
	AddInventoryEventFilter(ASS_HelpFetchAmmo.GetAmmoType())
	ASS_HelpFetchAmmo.CheckCount()
EndEvent

Event OnAliasShutdown()
	RemoveInventoryEventFilter(ASS_HelpFetchAmmo.GetAmmoType())
EndEvent

Event OnItemAdded(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
	ASS_HelpFetchAmmo.CheckCount()
EndEvent

Event OnItemRemoved(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akDestContainer)
	ASS_HelpFetchAmmo.CheckCount()
EndEvent
