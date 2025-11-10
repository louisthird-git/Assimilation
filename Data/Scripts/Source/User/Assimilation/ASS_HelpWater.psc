Scriptname Assimilation:ASS_HelpWater extends Quest
	{Find water for NPC script}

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

	Keyword Property ObjectTypeWater Auto Const Mandatory
		{water object type}

	GlobalVariable Property AssimilationHelpWaterNeeded Auto Const Mandatory
		{the number of water that need to be found initialized during Quest Init}
	GlobalVariable Property AssimilationHelpWaterFound Auto Const Mandatory
		{the number of water that have been found}

	Int Property MinWater Auto Const Mandatory
		{the minimum number of water to be found}
	Int Property MaxWater Auto Const Mandatory
		{the maximum number of water to be found}
EndGroup

Bool bShutdown = false

; ======================================== EVENTS

Event OnQuestInit()
	Int iMin = Math.Max(2, MinWater as Float) as Int
	Int iNeeded = Utility.RandomInt(iMin, MaxWater)
	AssimilationHelpWaterNeeded.SetValueInt(iNeeded)
	UpdateCurrentInstanceGlobal(AssimilationHelpWaterNeeded)
	CheckCount()
EndEvent

; ======================================== UTILITY

Function UpdateFound()
	Int iNeeded = AssimilationHelpWaterNeeded.GetValueInt()

	Int iFound = PlayerRef.GetItemCount(ObjectTypeWater)

	If iFound > iNeeded
		iFound = iNeeded
	EndIf
	AssimilationHelpWaterFound.SetValueInt(iFound)
	UpdateCurrentInstanceGlobal(AssimilationHelpWaterFound)
EndFunction

Function CheckCount()
	If bShutdown
		Return
	EndIf

	Int iNeeded = AssimilationHelpWaterNeeded.GetValueInt()
	Int iBeforeCount = AssimilationHelpWaterFound.GetValueInt()
	If iBeforeCount > iNeeded
		iBeforeCount = iNeeded
	EndIf

	UpdateFound()

	Int iAfterCount = AssimilationHelpWaterFound.GetValueInt()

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
	Int iNeeded = AssimilationHelpWaterNeeded.GetValueInt()

	PlayerRef.RemoveItem(ObjectTypeWater, iNeeded, false, kActor)

	ASS_API.FinishHelpQuestSuccess(Self, kActor)
EndFunction

Function Failure()
	bShutdown = true
	ASS_API.FinishHelpQuestFailure(Self, Alias_Partner.GetActorRef())
EndFunction
