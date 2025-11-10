Scriptname Assimilation:ASS_Book_GiveSmellyMeat_Script extends ObjectReference Const
	{this script will spawn a package with smelly meat when opened that then becomes the parcel to deliver and tracked by predators}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utility script}
	Assimilation:ASS_HelpMail Property ASS_HelpMail Auto Const Mandatory
		{mail quest script}
EndGroup

Group QuestsAndAliases
	ReferenceAlias Property Alias_Parcel Auto Const
		{the MacGuffin}
	ReferenceAlias Property Alias_PredatorTarget Auto Const
		{the predator target from predator quest}
	Quest Property PredatorQuest Auto Const
		{the predator quest}
EndGroup

Group ScriptSettings
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	MiscObject Property PackageItem Auto Const Mandatory
		{The package item that is given}
	Keyword Property KeywordToAdd Auto Const
		{keyword for the package to add if set}
	Bool Property ShowConfirmMessage Auto Const
		{If true, confirm message is shown before opening}
	Message Property Assimilation_HelpMail_PackageConfirm_Message Auto Const 
		{Confirmation message}
	Message Property Assimilation_HelpMail_PackageFailed_Message Auto Const
		{Failed message}
	Message Property Assimilation_HelpMail_PackageGiven_Message Auto Const
		{Given  message}
	Float Property CleanupDelay Auto Const Mandatory
		{the delay before cleaning up}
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
		ASS_Util.DetailedDebug("ASS_Book_GiveSmellyMeat_Script: Package already opened")
		ShowNothingInsideMessage()
		Return
	EndIf

	ASS_HelpMail.SetParcelOpened(true)

	ASS_Util.DetailedDebug("ASS_Book_GiveSmellyMeat_Script: Package opened, spawning package item")

	If PlayerRef == None || PackageItem == None
		ASS_Util.Debug("ASS_Book_GiveSmellyMeat_Script: ERROR - Missing PlayerRef or PackageItem")
		ShowNothingInsideMessage()
		Return
	EndIf

	; Spawn and give the package item
	ObjectReference ref = PlayerRef.PlaceAtMe(PackageItem, 1, true, true)
	If ref == None
		ASS_Util.DetailedDebug("ASS_Book_GiveSmellyMeat_Script: ERROR - Failed to place package item")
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
		ASS_Util.DetailedDebug("ASS_Book_GiveSmellyMeat_Script: Assigned Parcel to: " + ref)
	Else
		ASS_Util.Debug("ASS_Book_GiveSmellyMeat_Script: WARNING - Parcel alias is None, cannot assign package item as delivery parcel")
	EndIf

	; Force the predator target alias (for the Predator quest)
	If PredatorQuest != None && PredatorQuest.IsRunning() && Alias_PredatorTarget != None
		Alias_PredatorTarget.ForceRefTo(ref)
		ASS_Util.DetailedDebug("ASS_Book_GiveSmellyMeat_Script: Assigned PredatorTarget to: " + ref)
	Else
		ASS_Util.Debug("ASS_Book_GiveSmellyMeat_Script: PredatorTarget alias not assigned (quest not running or alias is None)")
	EndIf

	ShowPackageGivenMessage()

	; Package spawned -- delivery now possible
	ASS_Util.DetailedDebug("ASS_Book_GiveSmellyMeat_Script: package item added to player")

	; Remove the wrapper package after some delay
	StartTimer(CleanupDelay, 1)
EndFunction
