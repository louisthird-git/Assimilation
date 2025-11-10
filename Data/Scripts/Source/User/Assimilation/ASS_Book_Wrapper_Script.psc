Scriptname Assimilation:ASS_Book_Wrapper_Script extends ObjectReference Const

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_HelpMail Property ASS_HelpMail Auto Const Mandatory
		{Help Mail script}
	Assimilation:ASS_HelpMail_DestinationMailbox Property ASS_HelpMail_DestinationMailbox Auto Const Mandatory
		{Destination mailbox script}
EndGroup

Group ModAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	ReferenceAlias Property Alias_Parcel Auto Const Mandatory
		{the MacGuffin}
	FormList Property ActualList Auto Const Mandatory
		{The list of actual forms (175 total)}
	FormList Property UsedList Auto Const
		{Empty initially. Tracks already picked forms. Should persist.  If None then used forms are not tracked.}
	Bool Property ShowConfirmMessage Auto Const
		{If true, confirm message is shown before opening; otherwise it is not}
	Message Property Assimilation_HelpMail_OpenConfirm_Message Auto Const Mandatory
		{Confirmation message}
	Message Property Assimilation_HelpMail_NothingInside_Message Auto Const Mandatory
		{Nothing inside the wrapper message}
EndGroup

Event OnRead()
	If ASS_HelpMail.GetParcelGiven()
		If ShowConfirmMessage
			Int iChoice = Assimilation_HelpMail_OpenConfirm_Message.Show()
			; first button is "Yes"
			If iChoice == 0
				GiveActual()
			EndIf
		Else
			GiveActual()
		EndIf
	Else
		ASS_HelpMail.SetParcelGiven(true)
	EndIf
EndEvent

Function GiveActual()
	; Get number of actual forms in the list
	Int total = ActualList.GetSize()
	If total <= 0
		Assimilation_HelpMail_NothingInside_Message.Show()
		ASS_Util.Debug("[HelpMailBookWrapper] No forms defined in ActualList")
		Return
	EndIf

	Bool bTrackUsage = (UsedList != None)

	; If we track usage, ensure not all have been used
	If bTrackUsage
		Int used = UsedList.GetSize()
		If used >= total
			Assimilation_HelpMail_NothingInside_Message.Show()
			ASS_Util.Debug("[HelpMailBookWrapper] All forms have already been used")
			Return
		EndIf
	EndIf

	Int index
	Int size
	Form choice

	; Choose a random form from the appropriate list
	If bTrackUsage
		; Build list of unused forms if tracking usage
		Form[] unusedNotes = new Form[total - UsedList.GetSize()]
		Int i = 0
		Int count = 0
		While i < total
			Form note = ActualList.GetAt(i)
			If !UsedList.HasForm(note)
				unusedNotes[count] = note
				count += 1
			EndIf
			i += 1
		EndWhile

		If count <= 0
			Assimilation_HelpMail_NothingInside_Message.Show()
			ASS_Util.Debug("[HelpMailBookWrapper] ERROR: No unused notes found unexpectedly")
			Return
		EndIf

		size = unusedNotes.Length
		index = Utility.RandomInt(0, size - 1)
		choice = unusedNotes[index]
	Else
		; Use ActualList directly if not tracking usage
		size = ActualList.GetSize()
		index = Utility.RandomInt(0, size - 1)
		choice = ActualList.GetAt(index)
	EndIf

	If index < 0 || index >= size
		Assimilation_HelpMail_NothingInside_Message.Show()
		ASS_Util.Debug("[HelpMailBookWrapper] ERROR: index " + index + " is out of bounds (size=" + size + ")")
		Return
	EndIf

	If choice == None
		Assimilation_HelpMail_NothingInside_Message.Show()
		ASS_Util.Debug("[HelpMailBookWrapper] ERROR: choice " + index + " is unexpectedly none")
		Return
	EndIf

	If Alias_Parcel == None
		Assimilation_HelpMail_NothingInside_Message.Show()
		ASS_Util.Debug("[HelpMailBookWrapper] ERROR: Parcel alias is unexpectedly none")
		Return
	EndIf

	; Place and give to player
	ObjectReference ref = PlayerRef.PlaceAtMe(choice, 1, true, true)
	If ref == None
		Assimilation_HelpMail_NothingInside_Message.Show()
		ASS_Util.Debug("[HelpMailBookWrapper] Failed to create new reference (" + index + "): " + choice)
		Return
	EndIf

	PlayerRef.AddItem(ref, 1, true)
	Alias_Parcel.ForceRefTo(ref)
	PlayerRef.RemoveItem(self, 1, true)
	ASS_HelpMail_DestinationMailbox.AddParcelFilter()

	If bTrackUsage
		UsedList.AddForm(choice)
	EndIf

	ASS_Util.Debug("[HelpMailBookWrapper] Wrapper replaced with actual (" + index + " of " + size + "): " + choice)
EndFunction
