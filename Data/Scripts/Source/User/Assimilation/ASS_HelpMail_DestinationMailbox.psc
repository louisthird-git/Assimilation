Scriptname Assimilation:ASS_HelpMail_DestinationMailbox extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_HelpMail Property ASS_HelpMail Auto Const Mandatory
		{Mail help quest script}
EndGroup

Group ModAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	ReferenceAlias Property Alias_Parcel Auto Const Mandatory
		{the MacGuffin}
EndGroup

Function AddParcelFilter()
	ObjectReference r = Alias_Parcel.GetRef()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AddParcelFilter - ParcelDestination:" + ASS_HelpMail.ParcelDestination + " Alias:" + r)
	If ASS_HelpMail.ParcelDestination == 2 && r != None
		RemoveAllInventoryEventFilters()
		Form f = r.GetBaseObject()
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AddParcelFilter - Adding Inventory Event Filter for Base:" + f)
		AddInventoryEventFilter(f)
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AddParcelFilter - Did not add Inventory Event Filter")
	EndIf
EndFunction

Event OnItemAdded(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akContainer)
	If Alias_Parcel == None
		ASS_Util.Debug(GetOwningQuest().GetName() + ": ERROR: Parcel reference alias is null")
	EndIf

	ObjectReference r = Alias_Parcel.GetRef()

	If r == None
		ASS_Util.Debug(GetOwningQuest().GetName() + ": ERROR: Parcel reference is null")
	EndIf

	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemAdded - Base:" + akBaseItem + " Ref:" + akItemReference + " Container:" + akContainer + " Alias:" + r)

	; 0=unset, 1=partner, 2=mailbox
	If GetOwningQuest().GetStage() == 200 && ASS_HelpMail.ParcelDestination == 2 && akContainer == PlayerRef && (r == akItemReference || r.GetBaseObject() == akBaseItem)
		GetOwningQuest().SetStage(300)
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemAdded - Parcel added to destination mailbox")
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemAdded - Parcel not added to destination mailbox")
	EndIf
EndEvent

Event OnItemRemoved(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akContainer)
	If Alias_Parcel == None
		ASS_Util.Debug(GetOwningQuest().GetName() + ": ERROR: Parcel reference alias is null")
	EndIf

	ObjectReference r = Alias_Parcel.GetRef()

	If r == None
		ASS_Util.Debug(GetOwningQuest().GetName() + ": ERROR: Parcel reference is null")
	EndIf

	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemRemoved - Base:" + akBaseItem + " Count:" + aiItemCount + " Ref:" + akItemReference + " Container:" + akContainer + " Alias:" + r)

	; 0=unset, 1=partner, 2=mailbox
	If GetOwningQuest().GetStage() == 300 && ASS_HelpMail.ParcelDestination == 2 && akContainer == PlayerRef && (r == akItemReference || r.GetBaseObject() == akBaseItem)
		PlayerRef.RemoveItem(akBaseItem, aiItemCount, true, GetRef())
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemRemoved - Re-adding Base:" + akBaseItem)
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemRemoved - Did not re-add Base:" + akBaseItem)
	EndIf
EndEvent
