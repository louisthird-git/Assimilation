Scriptname Assimilation:ASS_HelpFood extends Quest
	{Find food for NPC script}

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
	Keyword Property ObjectTypeFood Auto Const Mandatory
		{food object type}
	GlobalVariable Property AssimilationHelpFoodNeeded Auto Const Mandatory
		{the number of food that need to be found initialized during Quest Init}
	GlobalVariable Property AssimilationHelpFoodFound Auto Const Mandatory
		{the number of food that have been found}
	Int Property MinFood Auto Const Mandatory
		{the minimum number of food to be found}
	Int Property MaxFood Auto Const Mandatory
		{the maximum number of food to be found}
EndGroup

Bool bShutdown = false

; ======================================== EVENTS

Event OnQuestInit()
	Int iMin = Math.Max(2, MinFood as Float) as Int
	Int iNeeded = Utility.RandomInt(iMin, MaxFood)
	AssimilationHelpFoodNeeded.SetValueInt(iNeeded)
	UpdateCurrentInstanceGlobal(AssimilationHelpFoodNeeded)
	CheckCount()
EndEvent

; ======================================== UTILITY

Function UpdateFound()
	Int iNeeded = AssimilationHelpFoodNeeded.GetValueInt()

	Int iFound = PlayerRef.GetItemCount(ObjectTypeFood)

	If iFound > iNeeded
		iFound = iNeeded
	EndIf
	AssimilationHelpFoodFound.SetValueInt(iFound)
	UpdateCurrentInstanceGlobal(AssimilationHelpFoodFound)
EndFunction

Function CheckCount()
	If bShutdown
		Return
	EndIf

	Int iNeeded = AssimilationHelpFoodNeeded.GetValueInt()
	Int iBeforeCount = AssimilationHelpFoodFound.GetValueInt()
	If iBeforeCount > iNeeded
		iBeforeCount = iNeeded
	EndIf

	UpdateFound()

	Int iAfterCount = AssimilationHelpFoodFound.GetValueInt()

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
	Int iNeeded = AssimilationHelpFoodNeeded.GetValueInt()

	PlayerRef.RemoveItem(ObjectTypeFood, iNeeded, false, kActor)

	ASS_API.FinishHelpQuestSuccess(Self, kActor)
EndFunction

Function Failure()
	bShutdown = true
	ASS_API.FinishHelpQuestFailure(Self, Alias_Partner.GetActorRef())
EndFunction
