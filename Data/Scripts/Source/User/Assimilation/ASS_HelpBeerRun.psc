Scriptname Assimilation:ASS_HelpBeerRun extends Quest
	{Find beers for NPC script}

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

	FormList Property Assimilation_BeerList Auto Const Mandatory
		{the list of beer types}

	GlobalVariable Property AssimilationHelpBeerRunNeeded Auto Const Mandatory
		{the number of beers that need to be found initialized during Quest Init}
	GlobalVariable Property AssimilationHelpBeerRunFound Auto Const Mandatory
		{the number of beers that have been found}

	Int Property MinBeers Auto Const Mandatory
		{the minimum number of beers to be found}
	Int Property MaxBeers Auto Const Mandatory
		{the maximum number of beers to be found}
EndGroup

Bool bShutdown = false

; ======================================== EVENTS

Event OnQuestInit()
	Int iMin = Math.Max(2, MinBeers as Float) as Int
	Int iNeeded = Utility.RandomInt(iMin, MaxBeers)
	AssimilationHelpBeerRunNeeded.SetValueInt(iNeeded)
	UpdateCurrentInstanceGlobal(AssimilationHelpBeerRunNeeded)
	CheckCount()
EndEvent

; ======================================== UTILITY

Function UpdateFound()
	Int iNeeded = AssimilationHelpBeerRunNeeded.GetValueInt()
	Int iFound = PlayerRef.GetItemCount(Assimilation_BeerList)
	If iFound > iNeeded
		iFound = iNeeded
	EndIf
	AssimilationHelpBeerRunFound.SetValueInt(iFound)
	UpdateCurrentInstanceGlobal(AssimilationHelpBeerRunFound)
EndFunction

Function CheckCount()
	If bShutdown
		Return
	EndIf

	Int iNeeded = AssimilationHelpBeerRunNeeded.GetValueInt()
	Int iBeforeCount = AssimilationHelpBeerRunFound.GetValueInt()
	If iBeforeCount > iNeeded
		iBeforeCount = iNeeded
	EndIf

	UpdateFound()

	Int iAfterCount = AssimilationHelpBeerRunFound.GetValueInt()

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
	Int iNeeded = AssimilationHelpBeerRunNeeded.GetValueInt()
	PlayerRef.RemoveItem(Assimilation_BeerList, iNeeded, false, kActor)
	ASS_API.FinishHelpQuestSuccess(Self, kActor)
EndFunction

Function Failure()
	bShutdown = true
	ASS_API.FinishHelpQuestFailure(Self, Alias_Partner.GetActorRef())
EndFunction
