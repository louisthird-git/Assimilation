Scriptname Assimilation:ASS_HelpVillageBicycle extends Quest
	{Please NPCs script}

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Group ModAssets
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{the partner}
	GlobalVariable Property AssimilationHelpVillageBicycleCount Auto Const Mandatory
		{the global count of sex acts}
	GlobalVariable Property AssimilationHelpVillageBicycleNeeded Auto Const Mandatory
		{the number of sex acts needed}
	Int Property MinNeeded Auto Const Mandatory
		{the minimum needed sex acts}
	Int Property MaxNeeded Auto Const Mandatory
		{the maximum needed sex acts}
EndGroup

Assimilation:ASS_API ASS_API = None

Bool bShutdown = false

; ======================================== EVENTS

Event OnQuestInit()
	If ASS_API
		ASS_API.Debug(GetName() + ": Init")
	EndIf

	InitNeeded()

	ASS_API = Game.GetFormFromFile(0x07000F99, "Assimilation.esp") as Assimilation:ASS_API
	If ASS_API
		ASS_API.DetailedDebug(GetName() + ": Registering for CustomEvent OnRomanceEnd")
		RegisterForCustomEvent(ASS_API, "OnRomanceEnd")
	EndIf
EndEvent

Event OnQuestShutdown()
	If ASS_API
		ASS_API.DetailedDebug(GetName() + ": Unregistering for CustomEvent OnRomanceEnd")
		UnregisterForCustomEvent(ASS_API, "OnRomanceEnd")
	EndIf
EndEvent

Event Assimilation:ASS_API.OnRomanceEnd(Assimilation:ASS_API akSender, Var[] akArgs)
	Int iFaction = akArgs[0] as Int
	Actor kActor = akArgs[1] as Actor
	Bool bSex = akArgs[2] as Bool
	Bool bHug = akArgs[4] as Bool
	Bool bKiss = akArgs[5] as Bool
	Bool bPose = akArgs[6] as Bool
	Bool bMasturbation = akArgs[7] as Bool
	Bool bSameFaction = kActor != None && akSender.SameAssimilatedFaction(kActor)

	akSender.DetailedDebug(GetName() + ": Received CustomEvent OnRomanceEnd Faction:" + iFaction + " Actor:" + kActor + " Sex:" + bSex + " Hug:" + bHug + " Kiss:" + bKiss + " Pose:" + bPose + " Masturbation:" + bMasturbation + " SameFaction:" + bSameFaction)

	If !bSex || bHug || bKiss || bPose || bMasturbation || !bSameFaction
		akSender.DetailedDebug(GetName() + ": Skipping")
		Return
	EndIf

	akSender.DetailedDebug(GetName() + ": Checking Count")
	CheckCount()
EndEvent

; ======================================== UTILITY

Function InitNeeded()
	Int iMin = Math.Max(5, MinNeeded as Float) as Int
	Int iNeeded = Utility.RandomInt(iMin, MaxNeeded)
	If ASS_API
		ASS_API.DetailedDebug(GetName() + ": Init Needed:" + iNeeded)
	EndIf
	AssimilationHelpVillageBicycleNeeded.SetValueInt(iNeeded)
	UpdateCurrentInstanceGlobal(AssimilationHelpVillageBicycleNeeded)
EndFunction

Function UpdateCount()
	Int iNeeded = AssimilationHelpVillageBicycleNeeded.GetValueInt()
	Int iCount = Math.Min(iNeeded, AssimilationHelpVillageBicycleCount.GetValueInt() + 1) as Int
	If ASS_API
		ASS_API.DetailedDebug(GetName() + ": Update Count:" + iCount)
	EndIf
	AssimilationHelpVillageBicycleCount.SetValueInt(iCount)
	UpdateCurrentInstanceGlobal(AssimilationHelpVillageBicycleCount)
EndFunction

Function CheckCount()
	If bShutdown
		If ASS_API
			ASS_API.DetailedDebug(GetName() + ": Skipping count check during shutdown")
		EndIf
		Return
	EndIf

	Int iBeforeCount =AssimilationHelpVillageBicycleCount.GetValueInt()
	UpdateCount()
	Int iAfterCount = AssimilationHelpVillageBicycleCount.GetValueInt()

	Int iNeeded = AssimilationHelpVillageBicycleNeeded.GetValueInt()
	Bool bPreviousDone = iBeforeCount >= iNeeded
	Bool bCurrentDone = iAfterCount >= iNeeded

	If ASS_API
		ASS_API.DetailedDebug(GetName() + ": Needed:" + iNeeded + " BeforeCount:" + iBeforeCount + " AfterCount:" + iAfterCount + " PreviousDone:" + bPreviousDone + " CurrentDone:" + bCurrentDone)
	EndIf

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
	If !bShutdown && ASS_API
		ASS_API.FinishHelpQuest(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function Success()
	bShutdown = true
	If ASS_API
		ASS_API.FinishHelpQuestSuccess(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function Failure()
	bShutdown = true
	If ASS_API
		ASS_API.FinishHelpQuestFailure(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction
