Scriptname Assimilation:ASS_HelpMail_SourceMailbox extends ReferenceAlias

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
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AddParcelFilter - ParcelSource:" + ASS_HelpMail.ParcelSource + " Alias:" + r)
	If ASS_HelpMail.ParcelSource == 2 && r != None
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

	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemAdded - Base:" + akBaseItem + " Count:" + aiItemCount + " Ref:" + akItemReference + " Container:" + akContainer + " Alias:" + r)

	; 0=unset, 1=partner, 2=mailbox
	If GetOwningQuest().GetStage() == 200 && ASS_HelpMail.ParcelSource == 2 && akContainer == PlayerRef && (r == akItemReference || r.GetBaseObject() == akBaseItem)
		PlayerRef.RemoveItem(akBaseItem, aiItemCount, true, GetRef())
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemAdded - Re-adding Base:" + akBaseItem)
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemAdded - Did not re-add Base:" + akBaseItem)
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

	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemRemoved - Base:" + akBaseItem + " Ref:" + akItemReference + " Container:" + akContainer + " Alias:" + r)

	; 0=unset, 1=partner, 2=mailbox
	If GetOwningQuest().GetStage() == 100 && ASS_HelpMail.ParcelSource == 2 && akContainer == PlayerRef && (r == akItemReference || r.GetBaseObject() == akBaseItem)
		GetOwningQuest().SetStage(200)
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemRemoved - Parcel removed from source mailbox")
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnItemRemoved - Parcel not removed from source mailbox")
	EndIf
EndEvent