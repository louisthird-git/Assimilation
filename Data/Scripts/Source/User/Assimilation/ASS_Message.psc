Scriptname Assimilation:ASS_Message extends Quest

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
EndGroup

Group ModAssets
	Quest Property AssimilationQuest Auto Const Mandatory
		{Assimilation Quest}
	GlobalVariable Property AssimilationPaybackCount Auto Const Mandatory
	GlobalVariable Property AssimilationPaybackNeeded Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepCurrent Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepFactionKilledTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepNonFactionKilledTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionInitialTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionRepeatSameTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionRepeatDifferentTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoTheftInitialTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoTheftRepeatTotal Auto Const Mandatory
EndGroup

Group ListConstants
	Message[] Property messageDatabase Auto Const Mandatory
		{Messages database}
	Int[] Property romanceMessages Auto Const Mandatory
		{Romance messages}
EndGroup

Int Function Show(Int aiMessage, float afArg1 = 0.0, float afArg2 = 0.0, float afArg3 = 0.0, float afArg4 = 0.0, float afArg5 = 0.0, float afArg6 = 0.0, float afArg7 = 0.0, float afArg8 = 0.0, float afArg9 = 0.0)
	If ASS_Util.BoolSetting("bNotifications:General")
		Message messageObj = messageDatabase[aiMessage]
		If messageObj != None
			Return messageObj.Show(afArg1, afArg2, afArg3, afArg4, afArg5, afArg6, afArg7, afArg8, afArg9)
		EndIf
	EndIf
	Return -1
EndFunction

Function ShowFadeMessage(Int aiMessage)
	InputEnableLayer myLayer
	myLayer = InputEnableLayer.Create()
	myLayer.DisablePlayerControls()
	Game.FadeOutGame(true, true, 0.0, 2.0, true)
	Utility.Wait(2.0)
	myLayer.Delete()
	Game.FadeOutGame(false, true, 0.0, 2.0, false)

	Show(aiMessage)

	myLayer = InputEnableLayer.Create()
	myLayer.DisablePlayerControls()
	Utility.Wait(2.0)
	myLayer.Delete()
EndFunction

Int Function MapRomanceTypeToMessage(Int aiType)
	If !ASS_Util.BoolSetting("bRomanceNotifications:General") || aiType < 0 || aiType >= romanceMessages.Length
		Return 174  ; Default message: That was great!
	EndIf
	Return romanceMessages[aiType]
EndFunction

Int Function GetPaybackCount()
	Return AssimilationPaybackCount.GetValue() as Int
EndFunction

Int Function GetPaybackNeeded()
	Return AssimilationPaybackNeeded.GetValue() as Int
EndFunction

Int Function GetPaybackDiff()
	Int c = GetPaybackCount()
	Int n = GetPaybackNeeded()
	Int d = n - c
	ASS_Util.Debug(GetName() + ": Payback Needed:" + n + " Count:" + c + " Diff:" + d)
	Return d
EndFunction

Function ShowAssimilationInfoMessage()
	If AssimilationQuest.IsRunning()
		Show(189, GetPaybackDiff(), AssimilationInfoRepCurrent.GetValue(), AssimilationInfoRepFactionKilledTotal.GetValue(), AssimilationInfoRepNonFactionKilledTotal.GetValue(), AssimilationInfoFactionInitialTotal.GetValue(), AssimilationInfoFactionRepeatSameTotal.GetValue(), AssimilationInfoFactionRepeatDifferentTotal.GetValue(), AssimilationInfoTheftInitialTotal.GetValue(), AssimilationInfoTheftRepeatTotal.GetValue())
	Else
		Show(188, AssimilationInfoRepFactionKilledTotal.GetValue(), AssimilationInfoRepNonFactionKilledTotal.GetValue(), AssimilationInfoFactionInitialTotal.GetValue(), AssimilationInfoFactionRepeatSameTotal.GetValue(), AssimilationInfoFactionRepeatDifferentTotal.GetValue(), AssimilationInfoTheftInitialTotal.GetValue(), AssimilationInfoTheftRepeatTotal.GetValue())
	EndIf
EndFunction

Int Function ModInt(Int a, Int b)
	Return a - ((a / b) * b)
EndFunction

Function Progress(Int m, Int i, Int n)
	If i > 0 && ModInt(i, 10) == 0
		Show(m, i, n)
	EndIf
EndFunction

