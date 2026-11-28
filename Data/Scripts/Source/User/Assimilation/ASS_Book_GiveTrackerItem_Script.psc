Scriptname Assimilation:ASS_Book_GiveTrackerItem_Script extends ObjectReference Const
	{this script will spawn a package with a tracked item when opened that then becomes the parcel to deliver and tracked by spawned NPCs}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_HelpMail Property ASS_HelpMail Auto Const Mandatory
		{Mail Quest script}
EndGroup

Group QuestsAndAliases
	ReferenceAlias Property Alias_Parcel Auto Const
		{The MacGuffin}
	ReferenceAlias Property Alias_Target Auto Const
		{The Target from Tracker Quest}
	Quest Property TrackerQuest Auto Const
		{The Tracker Quest}
EndGroup

Group ScriptSettings
	String Property BookName Auto Const Mandatory
		{The name of this book}
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	MiscObject Property PackageItem Auto Const Mandatory
		{The package item that is given}
	Keyword Property KeywordToAdd Auto Const
		{Keyword for the package to add if set}
	Bool Property ShowConfirmMessage Auto Const
		{If true, confirm message is shown before opening}
	Message Property Assimilation_HelpMail_PackageConfirm_Message Auto Const 
		{Confirmation message}
	Message Property Assimilation_HelpMail_PackageFailed_Message Auto Const
		{Failed message}
	Message Property Assimilation_HelpMail_PackageGiven_Message Auto Const
		{Given message}
	Float Property CleanupDelay Auto Const Mandatory
		{The delay before cleaning up}
EndGroup

; ================================================== EVENTS

Event OnRead()
	If ShowConfirmMessage
		Int iChoice = Assimilation_HelpMail_PackageConfirm_Message.Show()
		If iChoice == 0
			SpawnPackage()
		EndIf
	Else
		SpawnPackage()
	EndIf
EndEvent

Event OnTimer(int aiTimerID)
	If aiTimerID == 1
		; cleanup after safe delay
		Int count = PlayerRef.GetItemCount(Self)
		If count > 0
			PlayerRef.RemoveItem(Self, count, true)
		EndIf
	EndIf
EndEvent

; ================================================== UTILITY

Function ShowNothingInsideMessage()
	If Assimilation_HelpMail_PackageFailed_Message != None
		Assimilation_HelpMail_PackageFailed_Message.Show()
	EndIf
EndFunction

Function ShowPackageGivenMessage()
	If Assimilation_HelpMail_PackageGiven_Message != None
		Assimilation_HelpMail_PackageGiven_Message.Show()
	EndIf
EndFunction

Function SpawnPackage()
	If ASS_HelpMail.GetParcelOpened()
		ASS_Util.DetailedDebug(BookName + ": Package already opened")
		ShowNothingInsideMessage()
		Return
	EndIf

	ASS_HelpMail.SetParcelOpened(true)

	ASS_Util.DetailedDebug(BookName + ": Package opened, spawning package item")

	If PlayerRef == None || PackageItem == None
		ASS_Util.Debug(BookName + ": ERROR - Missing PlayerRef or PackageItem")
		ShowNothingInsideMessage()
		Return
	EndIf

	; Spawn and give the package item
	ObjectReference ref = PlayerRef.PlaceAtMe(PackageItem, 1, true, true)
	If ref == None
		ASS_Util.DetailedDebug(BookName + ": ERROR - Failed to place package item")
		ShowNothingInsideMessage()
		Return
	EndIf

	; disable to avoid flicker
	ref.DisableNoWait()

	; add the keyword to the spawned package
	If KeywordToAdd != None
		ref.AddKeyword(KeywordToAdd)
	EndIf

	; Give the package item
	PlayerRef.AddItem(ref, 1, true)

	; This item is now the parcel that needs to be delivered (for the Mail quest)
	If Alias_Parcel != None
		Alias_Parcel.ForceRefTo(ref)
		ASS_Util.DetailedDebug(BookName + ": Assigned Parcel to: " + ref)
	Else
		ASS_Util.Debug(BookName + ": WARNING - Parcel alias is None, cannot assign package item as delivery parcel")
	EndIf

	; Force the target alias (for the tracker quest)
	If TrackerQuest != None && TrackerQuest.IsRunning() && Alias_Target != None
		Alias_Target.ForceRefTo(ref)
		ASS_Util.DetailedDebug(BookName + ": Assigned Target to: " + ref)
	Else
		ASS_Util.Debug(BookName + ": Target alias not assigned (quest not running or alias is None)")
	EndIf

	ShowPackageGivenMessage()

	; Package spawned -- delivery now possible
	ASS_Util.DetailedDebug(BookName + ": package item added to player")

	; Remove the wrapper package after some delay
	StartTimer(CleanupDelay, 1)
EndFunction

