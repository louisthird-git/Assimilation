Scriptname Assimilation:ASS_AssimilationDone extends Quest
	{Periodically remind the user with a message when unassimilated}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
EndGroup

Group ModAssets
	Quest Property AssimilationQuest Auto Const Mandatory
		{Assimilation Quest}
	Message Property ReminderMessage Auto Const Mandatory
		{reminder message to show}
	GlobalVariable Property AssimilationDoneReminderCount Auto Const Mandatory
		{the number of reminder messages left}
	Int Property CountMin Auto Const Mandatory
		{the minimum number of times the user will be reminded that is allowed}
	Int Property CountMax Auto Const Mandatory
		{the maximum number of times the user will be reminded that is allowed}
	Int Property WaitTimeMin Auto Const Mandatory
		{the minimum number of times the user will be reminded that is allowed}
	Int Property WaitTimeMax Auto Const Mandatory
		{the maximum number of times the user will be reminded that is allowed}
EndGroup

; ========================================

Function SetupReminderCount()
	AssimilationDoneReminderCount.SetValue(ASS_Util.BoundedIntSetting("iUnassimilatedReminderCount:Assimilation", CountMin, CountMax))
EndFunction

Bool Function ShowReminderMessage()
	If AssimilationQuest.IsRunning()
		AssimilationQuest.SetActive(false)
		AssimilationQuest.Stop()
	EndIf
	Int iReminderCount = AssimilationDoneReminderCount.GetValue() as Int
	If iReminderCount > 0
		ReminderMessage.Show()
		iReminderCount -= 1
	Else
		iReminderCount = 0
	EndIf
	AssimilationDoneReminderCount.SetValue(iReminderCount)
	Return iReminderCount > 0
EndFunction

Function WaitForNextReminder()
	Int iWaitTime = ASS_Util.BoundedIntSetting("iUnassimilatedReminder:Assimilation", WaitTimeMin, WaitTimeMax)
	If iWaitTime > 0
		Utility.Wait(iWaitTime)
	Else
		iWaitTime = 0
	EndIf
EndFunction