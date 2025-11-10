Scriptname Assimilation:ASS_HelpTakedown extends Quest
	{Takedown other enemy faction members help script}

Group ModScripts
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
	Assimilation:ASS_HelpTakedown_CombatTargets Property ASS_HelpTakedown_CombatTargets Auto Const Mandatory
		{Help Takedown Combat Targets script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Faction Property RaiderFaction Auto Const Mandatory
	Faction Property GunnerFaction Auto Const Mandatory
	Faction Property ChildrenOfAtomFaction Auto Const Mandatory
	Faction Property TriggermanFaction Auto Const Mandatory
	Faction Property TheForgedFaction Auto Const Mandatory
	Faction Property RailroadFaction Auto Const Mandatory
	Faction Property BrotherhoodofSteelFaction Auto Const Mandatory
	Faction Property InstituteFaction Auto Const Mandatory
	Faction Property MinutemenFaction Auto Const Mandatory
	Faction Property SuperMutantFaction Auto Const Mandatory
	Faction Property DLC01RaiderFaction Auto Const Mandatory
	Faction Property DLC03TrapperFaction Auto Const Mandatory
	Faction Property DLC04GangOperatorsFaction Auto Const Mandatory
	Faction Property DLC04GangPackFaction Auto Const Mandatory
	Faction Property DLC04GangDisciplesFaction Auto Const Mandatory
	Faction Property DLC04HubologistFaction Auto Const Mandatory
	Faction Property DN054AtomCatFaction Auto Const Mandatory
	Faction Property WorkshopNPCFaction Auto Const Mandatory
	Faction Property GenericNPCFaction Auto Const Mandatory
EndGroup

Group ModAssets
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{the partner}
	RefCollectionAlias Property CombatTargets Auto Const Mandatory
		{combat targets}

	Int Property MinNeeded Auto Const Mandatory
		{the minimum number of kills needed}
	Int Property MaxNeeded Auto Const Mandatory
		{the maximum number of kills needed}

	GlobalVariable Property AssimilationHelpTakedownNeeded Auto Const Mandatory
		{the number of faction members that need to be killed initialized during Quest Init}
	GlobalVariable Property AssimilationHelpTakedownCount Auto Const Mandatory
		{the number of faction members that have been killed}

	Float Property RefreshTimeInSeconds Auto Const Mandatory
		{the number of seconds to refresh during combat}

	Faction Property kFactionType Auto
		{the faction type to kill}
	Int Property iObjectiveNumber Auto
		{the objective number that corresponds to the faction type}
EndGroup

Group ListConstants
	FactionInfo[] Property kFactions Auto Const Mandatory
		{Database of faction information not stored in user save game}
EndGroup

Struct FactionInfo
	Faction pFaction
		{the related faction}
	FormList pEnemies
		{enemies of the faction}
EndStruct

Int iRefreshTimer = 1
Bool bShutdown = false

; ========================================

Function EvaluatePartnerPackage()
	Actor a = Alias_Partner.GetActorRef()
	If a
		a.EvaluatePackage(true)
	EndIf
EndFunction

Function ClearCombatTargets()
	CombatTargets.RemoveAll()
EndFunction

Function FillCombatTargets()
	CombatTargets.AddArray(GetCombatTargets())
	ASS_HelpTakedown_CombatTargets.RegisterForDeath()
EndFunction

ObjectReference[] Function GetCombatTargets()
	Actor[] kActors = PlayerRef.GetAllCombatTargets()
	Int i = 0
	While i < kActors.Length
		Bool bInTargetFaction = kActors[i].IsInFaction(kFactionType)
		ASS_API.DetailedDebug(GetName() + ": CombatTarget #" + i + " InTargetFaction:" + bInTargetFaction + " Actor:" + kActors[i] + " Name:" + kActors[i].GetDisplayName())
		i += 1
	EndWhile
	Return kActors as ObjectReference[]
EndFunction

; ======================================== EVENTS

Event OnQuestInit()
	Int iMin = Math.Max(1, MinNeeded as Float) as Int
	Int iNeeded = Utility.RandomInt(iMin, MaxNeeded)
	AssimilationHelpTakedownNeeded.SetValueInt(iNeeded)
	UpdateCurrentInstanceGlobal(AssimilationHelpTakedownNeeded)

	GetFactionType()
EndEvent

Event OnTimer(Int aiTimerID)
	If aiTimerID == iRefreshTimer
		If PlayerRef.IsInCombat()
			FillCombatTargets()
			StartRefreshTimer()
		EndIf
	EndIf
EndEvent

Function StartRefreshTimer()
	StartTimer(RefreshTimeInSeconds, iRefreshTimer)
EndFunction

Function StopRefreshTimer()
	CancelTimer(iRefreshTimer)
EndFunction

; ======================================== UTILITY

Faction Function GetFactionType()
	If kFactionType == None
		Int iFaction = ASS_Faction.GetAssimilatedFactionEnum(0)
		ASS_API.Debug(GetName() + ": Getting faction type for Faction:" + iFaction)
		kFactionType = GetRandomFaction(kFactions[iFaction].pEnemies)
		iObjectiveNumber = DetermineObjectiveNumber(kFactionType)
	EndIf
	Return kFactionType
EndFunction

Faction Function GetRandomFaction(FormList akFactions)
	Faction[] kList = new Faction[0]
	Int i = 0
	Int n = akFactions.GetSize()
	While i < n
		Faction f = akFactions.GetAt(i) as Faction
		If !PlayerRef.IsInFaction(f)
			kList.Add(f)
		EndIf
		i += 1
	EndWhile
	n = kList.Length
	If n > 0
		Return kList[Utility.RandomInt(0, n - 1)] as Faction
	Else
		Stop()   ; a very unlikely possibility
	EndIf
EndFunction

Int Function DetermineObjectiveNumber(Faction akFaction)
	If akFaction == RaiderFaction
		Return 20
	ElseIf akFaction == GunnerFaction
		Return 21
	ElseIf akFaction == ChildrenOfAtomFaction
		Return 22
	ElseIf akFaction == TriggermanFaction
		Return 23
	ElseIf akFaction == TheForgedFaction
		Return 24
	ElseIf akFaction == RailroadFaction
		Return 25
	ElseIf akFaction == BrotherhoodofSteelFaction
		Return 26
	ElseIf akFaction == InstituteFaction
		Return 27
	ElseIf akFaction == MinutemenFaction
		Return 28
	ElseIf akFaction == SuperMutantFaction
		Return 29
	ElseIf akFaction == DLC01RaiderFaction
		Return 30
	ElseIf akFaction == DLC03TrapperFaction
		Return 31
	ElseIf akFaction == DLC04GangOperatorsFaction
		Return 32
	ElseIf akFaction == DLC04GangPackFaction
		Return 33
	ElseIf akFaction == DLC04GangDisciplesFaction
		Return 34
	ElseIf akFaction == DLC04HubologistFaction
		Return 35
	ElseIf akFaction == WorkshopNPCFaction
		Return 36
	ElseIf akFaction == GenericNPCFaction
		Return 36
	ElseIf akFaction == DN054AtomCatFaction
		Return 37
	EndIf
EndFunction

Function UpdateCount(Actor akVictim)
	If akVictim.IsInFaction(kFactionType)
		ASS_API.DetailedDebug(GetName() + ": FACTION TARGET KILLED! Actor:" + akVictim + " Name:" + akVictim.GetDisplayName())
		Int iNeeded = AssimilationHelpTakedownNeeded.GetValueInt()
		Int iCount = AssimilationHelpTakedownCount.GetValueInt() + 1
		If iCount > iNeeded
			iCount = iNeeded
		EndIf
		AssimilationHelpTakedownCount.SetValueInt(iCount)
		UpdateCurrentInstanceGlobal(AssimilationHelpTakedownCount)
	Else
		ASS_API.DetailedDebug(GetName() + ": Non-Faction Target Killed. Actor:" + akVictim + " Name:" + akVictim.GetDisplayName())
	EndIf
EndFunction

Function CheckCount(Actor akVictim)
	If bShutdown || akVictim == None
		ASS_API.Debug(GetName() + ": Shutdown:" + bShutdown + " Victim:" + akVictim)
		Return
	EndIf

	Int iNeeded = AssimilationHelpTakedownNeeded.GetValueInt()
	Int iBeforeCount = AssimilationHelpTakedownCount.GetValueInt()
	If iBeforeCount > iNeeded
		iBeforeCount = iNeeded
	EndIf

	UpdateCount(akVictim)

	Int iAfterCount = AssimilationHelpTakedownCount.GetValueInt()

	Bool bPreviousDone = iBeforeCount >= iNeeded
	Bool bCurrentDone = iAfterCount >= iNeeded

	If GetStage() == 100
		If bCurrentDone && !bPreviousDone
			SetObjectiveCompleted(iObjectiveNumber, true)
			SetObjectiveCompleted(50, false)
			SetObjectiveDisplayed(50, true, true)
		ElseIf !bCurrentDone && bPreviousDone
			SetObjectiveCompleted(50, false)
			SetObjectiveCompleted(iObjectiveNumber, false)
			SetObjectiveDisplayed(iObjectiveNumber, true)
		ElseIf iBeforeCount != iAfterCount && iAfterCount < iNeeded
			SetObjectiveDisplayed(iObjectiveNumber, true, true)
		EndIf
	EndIf
EndFunction

Function DisplayInitialObjective()
	SetObjectiveCompleted(iObjectiveNumber, false)
	SetObjectiveDisplayed(iObjectiveNumber, true, true)
EndFunction

Function FinishHelpQuest()
	If !bShutdown
		ASS_API.FinishHelpQuest(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function Success()
	bShutdown = true
	ASS_API.FinishHelpQuestSuccess(Self, Alias_Partner.GetActorRef())
EndFunction

Function Failure()
	bShutdown = true
	ASS_API.FinishHelpQuestFailure(Self, Alias_Partner.GetActorRef())
EndFunction
