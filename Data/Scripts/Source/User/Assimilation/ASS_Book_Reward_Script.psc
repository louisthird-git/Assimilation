Scriptname Assimilation:ASS_Book_Reward_Script extends ObjectReference Const

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_HelpMail Property ASS_HelpMail Auto Const Mandatory
		{Help mail quest script}
EndGroup

Group RewardSettings
	LeveledItem Property RewardLeveledItem Auto Const Mandatory
		{Leveled item to give when this package is opened}
	Bool Property AddToInventory Auto Const
		{If true, reward is added to player inventory; otherwise, placed at their feet}
	Bool Property ShowConfirmMessage Auto Const
		{If true, confirm message is shown before opening; otherwise it is not}
	Message Property Assimilation_HelpMail_OpenConfirm_Message Auto Const Mandatory
		{Confirmation message}
EndGroup

Group RewardMessages
	Message Property Msg_InventoryReward Auto Const Mandatory
		{Shown when reward is added to inventory}
	Message Property Msg_SpawnedReward Auto Const Mandatory
		{Shown when item is placed at player}
	Message Property Msg_EmptyPackage Auto Const Mandatory
		{Shown when the package has no reward}
	Message Property Msg_SpawnFailed Auto Const Mandatory
		{Shown when placement fails}
EndGroup

Event OnRead()
	If ShowConfirmMessage
		Int iChoice = Assimilation_HelpMail_OpenConfirm_Message.Show()
		; first button is "Yes"
		If iChoice == 0
			GiveReward()
		EndIf
	Else
		GiveReward()
	EndIf
EndEvent

Function GiveReward()
	If ASS_HelpMail.GetParcelOpened()
		ASS_Util.DetailedDebug("[ASS_Package_LeveledReward_Script] ERROR: already rewarded.")
		Msg_EmptyPackage.Show()
		Return
	EndIf

	; Flag mail quest that parcel was opened
	ASS_HelpMail.SetParcelOpened(true)

	If RewardLeveledItem == None
		ASS_Util.DetailedDebug("[ASS_Package_LeveledReward_Script] ERROR: RewardLeveledItem is None.")
		Msg_EmptyPackage.Show()
		Return
	EndIf

	If AddToInventory
		Game.GetPlayer().AddItem(RewardLeveledItem, 1, true)
		Msg_InventoryReward.Show()
		ASS_Util.DetailedDebug("[ASS_Package_LeveledReward_Script] Gave player leveled item directly: " + RewardLeveledItem)
	Else
		ObjectReference rewardRef = Game.GetPlayer().PlaceAtMe(RewardLeveledItem, 1, true, true)
		If rewardRef == None
			Msg_SpawnFailed.Show()
			ASS_Util.DetailedDebug("[ASS_Package_LeveledReward_Script] ERROR: Failed to spawn leveled item on ground: " + RewardLeveledItem)
			Return
		EndIf
		Msg_SpawnedReward.Show()
		ASS_Util.DetailedDebug("[ASS_Package_LeveledReward_Script] Placed leveled item at player: " + rewardRef.GetDisplayName())
	EndIf
EndFunction