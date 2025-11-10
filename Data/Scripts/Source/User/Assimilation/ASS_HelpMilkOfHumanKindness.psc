Scriptname Assimilation:ASS_HelpMilkOfHumanKindness extends Quest
	{Find milk for NPC script}

Group ModScripts
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Group ModAssets
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{the partner}
	Int Property MinMilk Auto Const Mandatory
		{the minimum number of milk to be found}
	Int Property MaxMilk Auto Const Mandatory
		{the maximum number of milk to be found}
	GlobalVariable Property AssimilationHelpMilkOfHumanKindnessNeeded Auto Const Mandatory
		{the number of milk that need to be found initialized during Quest Init}
	GlobalVariable Property AssimilationHelpMilkOfHumanKindnessFound Auto Const Mandatory
		{the number of milk that have been found}
	FormList Property Assimilation_MilkList Auto Const Mandatory
		{the list of milk types}
EndGroup

Bool bShutdown = false

; ======================================== EVENTS

Event OnQuestInit()
	ASS_API.Debug(GetName() + ": Init")
	Int iMin = Math.Max(2, MinMilk as Float) as Int
	Int iNeeded = Utility.RandomInt(iMin, MaxMilk)
	AssimilationHelpMilkOfHumanKindnessNeeded.SetValueInt(iNeeded)
	UpdateCurrentInstanceGlobal(AssimilationHelpMilkOfHumanKindnessNeeded)
	CheckCount()
EndEvent

; ======================================== UTILITY

Function UpdateFound()
	Int iNeeded = AssimilationHelpMilkOfHumanKindnessNeeded.GetValueInt()
	Int iFound = PlayerRef.GetItemCount(Assimilation_MilkList)
	If iFound > iNeeded
		iFound = iNeeded
	EndIf
	AssimilationHelpMilkOfHumanKindnessFound.SetValueInt(iFound)
	UpdateCurrentInstanceGlobal(AssimilationHelpMilkOfHumanKindnessFound)
EndFunction

Function CheckCount()
	If bShutdown
		Return
	EndIf

	Int iNeeded = AssimilationHelpMilkOfHumanKindnessNeeded.GetValueInt()
	Int iBeforeCount = AssimilationHelpMilkOfHumanKindnessFound.GetValueInt()
	If iBeforeCount > iNeeded
		iBeforeCount = iNeeded
	EndIf

	UpdateFound()

	Int iAfterCount = AssimilationHelpMilkOfHumanKindnessFound.GetValueInt()

	Bool bPreviousDone = iBeforeCount >= iNeeded
	Bool bCurrentDone = iAfterCount >= iNeeded

	If GetStage() == 100
		If bCurrentDone && !bPreviousDone
			SetObjectiveCompleted(20, true)
			SetObjectiveCompleted(30, false)
			SetObjectiveDisplayed(30, true, true)
		ElseIf !bCurrentDone && bPreviousDone
			SetObjectiveCompleted(20, false)
			SetObjectiveCompleted(30, false)
			SetObjectiveDisplayed(20, true)
		ElseIf iBeforeCount != iAfterCount && iAfterCount < iNeeded
			SetObjectiveDisplayed(20, true, true)
		EndIf
	EndIf
EndFunction

Function EvaluatePartnerPackage()
	Actor a = Alias_Partner.GetActorRef()
	If a
		a.EvaluatePackage(true)
	EndIf
EndFunction

Function FinishHelpQuest()
	If !bShutdown
		ASS_API.FinishHelpQuest(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function Success()
	bShutdown = true
	Actor kActor = Alias_Partner.GetActorRef()
	Int iNeeded = AssimilationHelpMilkOfHumanKindnessNeeded.GetValueInt()
	PlayerRef.RemoveItem(Assimilation_MilkList, iNeeded, false, kActor)
	ASS_API.FinishHelpQuestSuccess(Self, kActor)
EndFunction

Function Failure()
	bShutdown = true
	ASS_API.FinishHelpQuestFailure(Self, Alias_Partner.GetActorRef())
EndFunction

