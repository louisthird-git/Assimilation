Scriptname Assimilation:ASS_Overseer extends Quest Conditional
	{Assimilation Overseer Quest Script}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
		{Theft script}
	Assimilation:ASS_Gift Property ASS_Gift Auto Const Mandatory
		{Gift script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the Player}
	Armor Property DLC04_ShockCollar Auto Const Mandatory
		{base game shock collar}
EndGroup

Group ModAssets
	Scene Property AssimilationOverseerForceGreetScene Auto Const Mandatory
		{overseer visit scene}
	Spell Property Assimilation_ElectricArcSpell Auto Const Mandatory
		{Shock Collar Spell}
	Quest Property AssimilationQuest Auto Const Mandatory
		{Assimilation Quest}
	Quest Property AssimilationTheftQuest Auto Const Mandatory
		{Theft Quest}
	Quest Property AssimilationOverseerPickQuest Auto Const Mandatory
		{Pick Overseer Quest}
	Quest Property AssimilationOverseerLateQuest Auto Const Mandatory
		{Late to Overseer Quest}
	ReferenceAlias Property Alias_SpawnMarker Auto Const Mandatory
		{SpawnMarker in Overseer Late Quest}
	LocationAlias Property Alias_OverseerLocation Auto Const Mandatory
		{The overseer location}
	ReferenceAlias Property Alias_Overseer Auto Const Mandatory
		{The overseer}
	GlobalVariable Property AssimilationOverseerDaysRemaining Auto Const Mandatory
		{the days remaining before check-in}
	GlobalVariable Property AssimilationOverseerDaysLate Auto Const Mandatory
		{the days late checking in}
	GlobalVariable Property AssimilationOverseerMaxVisitDays Auto Const Mandatory
		{the max days before visiting}
	GlobalVariable Property AssimilationOverseerMaxLateDays Auto Const Mandatory
		{the max days allowed to be late visiting}
	GlobalVariable Property AssimilationOverseerMaxLastChanceDays Auto Const Mandatory
		{the max days where your given a last chance}
	GlobalVariable Property AssimilationInfoRepNonFactionKilledPlayer Auto Const Mandatory
		{non-faction members killed by player}
	GlobalVariable Property AssimilationInfoHelpSuccess Auto Const Mandatory
		{successful help quests}
	GlobalVariable Property AssimilationOverseerNonFactionKilledPlayerCount Auto Const Mandatory
		{the count of how many non-faction members need to be killed like 2}
	GlobalVariable Property AssimilationOverseerNonFactionKilledPlayerNeeded Auto Const Mandatory
		{the total of how many non-faction members need to be killed like 202}
	GlobalVariable Property AssimilationOverseerHelpSuccessCount Auto Const Mandatory
		{the count of how many Help Quests need to be successful like 1}
	GlobalVariable Property AssimilationOverseerHelpSuccessNeeded Auto Const Mandatory
		{the total of how many Help Quests need to be successful  like 5}
	Int Property MaxVisit Auto Const Mandatory
		{the maximum days before Overseer must be visited}
	Int Property MaxLate Auto Const Mandatory
		{the maximum days before Overseer visit is late}
	Int Property MaxLastChance Auto Const Mandatory
		{the maximum days before Overseer visit is in its last chance}
	Int Property MaxNonFactionKilledPlayerMultiplier Auto Const Mandatory
		{the maximum multiplier allowed for the expected non-faction members killed by player}
	Int Property MaxHelpSuccessMultiplier Auto Const Mandatory
		{the maximum multiplier allowed for the expected help quests completed by player}
	Int Property MaxNonFactionKilledPlayerNeeded Auto Const Mandatory
		{the maximum non-faction members killed by player needed}
	Int Property MaxHelpSuccessNeeded Auto Const Mandatory
		{the maximum help quests completed by player needed}
	Float Property HoursPerDay Auto Const Mandatory
		{Err...24?}
	Int Property StealTimeout Auto Const Mandatory
		{The timeout for stealing}
	Int Property LateOverseerDoneStage Auto Const Mandatory
		{the success done stage for late to overseer quest}
EndGroup

Group ConditionalVariables
	Bool Property Collar Auto Conditional
		{DO NOT SET IN INIT AS ALIASES SET THIS: if a collar should be equipped}
	Bool Property BaseGameCollar Auto Conditional
		{DO NOT SET IN INIT AS ALIASES SET THIS: if a Base Game collar should be equipped}
	Bool Property DeviousDevicesCollar Auto Conditional
		{DO NOT SET IN INIT AS ALIASES SET THIS: if a Devious Devices collar should be equipped}
	Bool Property RealHandcuffsCollar Auto Conditional
		{DO NOT SET IN INIT AS ALIASES SET THIS: if a Real Handcuffs collar should be equipped}
	Bool Property RealHandcuffsRemote Auto Conditional
		{DO NOT SET IN INIT AS ALIASES SET THIS: if a Real Handcuffs remote is given to Overseer}

	Bool Property WearingCollar Auto Conditional
		{if a collar is being worn}
	Bool Property WearingBaseGameCollar Auto Conditional
		{if a Base Game collar is being worn}
	Bool Property WearingDeviousDevicesCollar Auto Conditional
		{if a Devious Devices collar is being worn}
	Bool Property WearingRealHandcuffsCollar Auto Conditional
		{if a Real Handcuffs collar is being worn}

	Bool Property CompletedNonFactionKilledPlayer Auto Conditional
		{true if the task is completed}
	Bool Property CompletedHelpSuccess Auto Conditional
		{true if the task is completed}
EndGroup

Int iSavedFaction = -1
Location SavedLocation = None
Actor SavedOverseer = None
Int iOverseerTimer = 3
Int iTortureTimer = 5
Bool bCheckNonFactionKilledPlayer = false
Bool bCheckHelpSuccess = false
Bool bSaveMarker = false
Bool bShuttingDown = false
Actor kLastPunisher

; Hit Squad settings
Bool bRealHandcuffsEnabled
Int iMaxVisitDays
Int iMaxLateDays
Int iMaxLastChanceDays
Int iTheftCapsPercentOverseer

; ======================================== SETTINGS

Function ReadSettings()
	bRealHandcuffsEnabled = ASS_Util.BoolSetting("bRealHandcuffs:Overseer")
	iMaxVisitDays = ASS_Util.BoundedIntSetting("iMaxVisitDays:Overseer", 1, MaxVisit)
	iMaxLateDays = ASS_Util.BoundedIntSetting("iMaxLateDays:Overseer", 1, MaxLate)
	iMaxLastChanceDays = ASS_Util.BoundedIntSetting("iMaxLastChanceDays:Overseer", 1, MaxLastChance)
	iTheftCapsPercentOverseer = ASS_Util.IntSetting("iTheftCapsPercentOverseer:Theft")
EndFunction

Function SettingChange(String id)
	If id == "bRealHandcuffs:Overseer" || id == "iMaxVisitDays:Overseer" || id == "iMaxLateDays:Overseer" || id == "iMaxLastChanceDays:Overseer" || id == "iTheftCapsPercentOverseer:Theft"
		ReadSettings()
	EndIf
EndFunction

Function Update()
	; Nothing to do for now
EndFunction

Function RefreshOnInit()
	ReadSettings()
EndFunction

Function RefreshOnLoad()
	ReadSettings()
EndFunction

; ======================================== REFERENCES

Location Function GetSavedLocation()
	Location a = Alias_OverseerLocation.GetLocation()
	If a == None
		a = SavedLocation
	EndIf
	Return a
EndFunction

Function SetSavedLocation(Location a)
	Alias_OverseerLocation.ForceLocationTo(a)
	SavedLocation = a
EndFunction

Function ClearSavedLocation()
	Alias_OverseerLocation.Clear()
	SavedLocation = None
EndFunction

Actor Function GetSavedOverseer()
	Actor a = Alias_Overseer.GetActorRef()
	If a == None
		a = SavedOverseer
	EndIf
	Return a
EndFunction

Function SetSavedOverseer(Actor a)
	Alias_Overseer.ForceRefTo(a)
	SavedOverseer = a
EndFunction

Function ClearSavedOverseer()
	Alias_Overseer.Clear()
	SavedOverseer = None
EndFunction

Function SetSaveMarker(Bool abSaveMarker)
	bSaveMarker = abSaveMarker
EndFunction

Bool Function GetSaveMarker()
	Return bSaveMarker
EndFunction

Function SetCollarFlags(Actor akActor = None, Actor akOverseer = None, Bool abEquipCollar = false)
	If !AssimilationQuest.IsRunning()
		Return
	EndIf

	If akActor == None
		akActor = PlayerRef
	EndIf

	Int iFaction = ASS_Assimilation.GetAssimilationInfo().pFaction

	; determine if player needs a collar by chance roll and if they are already wearing a collar
	Bool bCollarChancePasses = ASS_Util.OverseerCollarFactionChancePasses(iFaction)
	Bool bHasCollar = HasCollar(akActor)
	Bool bCollar = !bHasCollar && bCollarChancePasses

	; determine if player needs a collar from the Real Handcuffs mod
	Bool bHasBaseGameCollar = HasBaseGameCollar(akActor)
	Bool bHasRealHandcuffsCollar = HasRealHandcuffsCollar(akActor)
	Bool bRealHandcuffsAvailable = ASS_Deps.IsRealHandcuffsAvailable()
	Bool bTheftRunning = AssimilationTheftQuest.IsRunning()
	Bool bRealHandcuffsCollar = bRealHandcuffsEnabled && bRealHandcuffsAvailable && bTheftRunning && bCollarChancePasses && (!bHasCollar || bHasRealHandcuffsCollar)

	ASS_Util.DetailedDebug(GetName() + ": CollarChancePasses:" + bCollarChancePasses + " HasCollar:" + bHasCollar + " HasBaseGameCollar:" + bHasBaseGameCollar + " HasRealHandcuffsCollar:" + bHasRealHandcuffsCollar + " Collar:" + bCollar + " RealHandcuffsEnabled:" + bRealHandcuffsEnabled + " RealHandcuffsAvailable:" + bRealHandcuffsAvailable + " TheftRunning:" + bTheftRunning + " RealHandcuffsCollar:" + bRealHandcuffsCollar)

	; if quest is running then save the need for a collar or Real Handcuffs collar
	If IsRunning()
		Collar = bCollar
		RealHandcuffsCollar = bRealHandcuffsCollar
	EndIf

	If abEquipCollar
		EquipShockCollar(akActor, akOverseer, bCollar, bRealHandcuffsCollar)
	EndIf
EndFunction

; ======================================== EVENTS

Event OnTimerGameTime(Int aiTimerID)
	If bShuttingDown
		Return
	EndIf
	If aiTimerID == iOverseerTimer
		UpdateOverseer()
	ElseIf aiTimerID == iTortureTimer
		StartTorture()
	EndIf
EndEvent

Event OnQuestInit()
	ASS_Util.DetailedDebug(GetName() + ": Init")
	ReadSettings()
EndEvent

Event OnQuestShutdown()
	bShuttingDown = true
	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
	If AssimilationOverseerPickQuest.IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Stopping AssimilationOverseerPickQuest")
		AssimilationOverseerPickQuest.Stop()
	EndIf
	If AssimilationOverseerLateQuest.IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Stopping AssimilationOverseerLateQuest")
		AssimilationOverseerLateQuest.SetStage(LateOverseerDoneStage)
	EndIf
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

; ======================================== OVERSEER

Function RestartOverseer(Int aiStage = 200)
	; have Assimilation Quest handle stopping and then starting this quest again because this Quest cannot restart itself once it is stopped
	ASS_Assimilation.RestartOverseer(aiStage)
EndFunction

Function StopOverseer()
	Actor kOverseer = GetSavedOverseer()
	If kOverseer == None
		ASS_Util.Log(GetName() + ": ERROR: Stop with no overseer")
	ElseIf kOverseer.IsDead()
		ASS_Util.Log(GetName() + ": ERROR: Stop with dead overseer")
	EndIf

	Int iVisitDays = AssimilationOverseerDaysRemaining.GetValueInt()
	Int iLateDays = AssimilationOverseerDaysLate.GetValueInt()

	ASS_API.SOE(iSavedFaction, kOverseer, iVisitDays, iLateDays)

	CancelTimerGameTime(iOverseerTimer) ; quest shutdown should cancel it but just to make sure
	CancelTimerGameTime(iTortureTimer) ; quest shutdown should cancel it but just to make sure

	ClearSavedOverseer()
EndFunction

Function InitOverseer()
	AssimilationOverseerNonFactionKilledPlayerCount.SetValueInt(1)
	AssimilationOverseerHelpSuccessCount.SetValueInt(1)
EndFunction

Function StartOverseer()
	SetSaveMarker(false)

	iSavedFaction = ASS_Assimilation.GetAssimilationInfo().pFaction

	Actor kOverseer = GetSavedOverseer()
	If kOverseer == None
		ASS_Util.DetailedDebug(GetName() + ": Start with no overseer")
		Return
	EndIf
	If kOverseer.IsDead()
		ASS_Util.DetailedDebug(GetName() + ": Start with dead overseer")
		Return
	EndIf

	AssimilationOverseerNonFactionKilledPlayerNeeded.SetValueInt(AssimilationInfoRepNonFactionKilledPlayer.GetValueInt() + AssimilationOverseerNonFactionKilledPlayerCount.GetValueInt())
	SetObjectiveCompleted(6, false)
	SetObjectiveFailed(6, false)
	SetObjectiveDisplayed(6, true, true)

	AssimilationOverseerHelpSuccessNeeded.SetValueInt(AssimilationInfoHelpSuccess.GetValueInt() + AssimilationOverseerHelpSuccessCount.GetValueInt())
	SetObjectiveCompleted(8, false)
	SetObjectiveFailed(8, false)
	SetObjectiveDisplayed(8, true, true)

	AssimilationOverseerMaxVisitDays.SetValueInt(iMaxVisitDays)
	AssimilationOverseerMaxLateDays.SetValueInt(iMaxLateDays)
	AssimilationOverseerMaxLastChanceDays.SetValueInt(iMaxLastChanceDays)

	Int iVisitDays = iMaxVisitDays
	AssimilationOverseerDaysRemaining.SetValueInt(iVisitDays)
	UpdateCurrentInstanceGlobal(AssimilationOverseerDaysRemaining)

	Int iLateDays = 0
	AssimilationOverseerDaysLate.SetValueInt(iLateDays)
	UpdateCurrentInstanceGlobal(AssimilationOverseerDaysLate)

	UpdateObjective()

	ASS_Util.DetailedDebug(GetName() + ": New Overseer:" + kOverseer + " DisplayName:" + kOverseer.GetDisplayName() + " VisitDays:" + iVisitDays + " LateDays:" + iLateDays)

	ASS_API.SOB(iSavedFaction, kOverseer, iVisitDays)

	StartTimerGameTime(HoursPerDay, iOverseerTimer) ; every day
EndFunction

Function UpdateObjective()
	If AssimilationOverseerForceGreetScene.IsPlaying()
		ASS_Util.DetailedDebug(GetName() + ": Not updating objective as force greet scene is playing")
		Return
	EndIf

	Int iVisit = AssimilationOverseerDaysRemaining.GetValueInt()
	Int iLate = AssimilationOverseerDaysLate.GetValueInt()

	Int iMaxLate = AssimilationOverseerMaxLateDays.GetValueInt()
	If iMaxLate < 1
		iMaxLate = 1
	EndIf
	Int iMaxLastChance = AssimilationOverseerMaxLastChanceDays.GetValueInt()
	If iMaxLastChance < 1
		iMaxLastChance = 1
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Update Objective Visit:" + iVisit + " Late:" + iLate + " MaxLate:" + iMaxLate + " MaxLastChance:" + iMaxLastChance)

	Bool bRestart = false
	Int iPreviousObjective = 0
	Int iObjective = 0

	; Check if late or not
	If iLate > 0
		If iLate > (iMaxLate + iMaxLastChance)
			ASS_Util.DetailedDebug(GetName() + ": Overseer Last Chance Days Exceeded. Rewinding Assimilation and restarting Overseer.")
			iObjective = 70
			iPreviousObjective = 60
			bRestart = true
		ElseIf iLate > iMaxLate
			ASS_Util.DetailedDebug(GetName() + ": Overseer Late Days Exceeded. Starting marker search for spawning reminder group.")
			iObjective = 60
			iPreviousObjective = 50
			If ASS_Util.ChancePasses("iReminderGroupChance:Overseer")
				ASS_Util.DetailedDebug(GetName() + ": Reminder group chance passes so starting reminder group spawn marker search.")
				SetSaveMarker(true)
			Else
				ASS_Util.DetailedDebug(GetName() + ": Reminder group chance did not pass.")
			EndIf
		ElseIf iLate > 1
			iObjective = 50
			iPreviousObjective = 40
		ElseIf iLate == 1
			iObjective = 40
			iPreviousObjective = 30
		EndIf
	Else
		If iVisit == 0
			iObjective = 30
			iPreviousObjective = 20
		ElseIf iVisit == 1
			iObjective = 20
			iPreviousObjective = 10
		ElseIf iVisit > 1
			iObjective = 10
		EndIf
	EndIf

	If iPreviousObjective > 0
		SetObjectiveCompleted(iPreviousObjective, true)
	EndIf
	If iObjective > 0
		SetObjectiveCompleted(iObjective, false)
		SetObjectiveDisplayed(iObjective, true, true)
	EndIf

	CheckOverseerGoalObjectives()

	If bRestart
		RewindAssimilation()
		Utility.Wait(1.0)
		RestartOverseer(300)
	EndIf
EndFunction

Function FailNonFactionKilledGoal()
	SetObjectiveFailed(6)
	SetObjectiveDisplayed(6, true, true)
EndFunction

Function FailHelpSuccessGoal()
	SetObjectiveFailed(8)
	SetObjectiveDisplayed(8, true, true)
EndFunction

Function CheckOverseerGoalObjectives()
	CheckNonFactionKilledPlayerGoal()
	CheckHelpSuccessGoal()
EndFunction

Function CheckNonFactionKilledPlayerGoal()
	If bCheckNonFactionKilledPlayer || CompletedNonFactionKilledPlayer
		Return
	EndIf
	bCheckNonFactionKilledPlayer = true
	If !IsObjectiveCompleted(6) && AssimilationOverseerNonFactionKilledPlayerNeeded.GetValueInt() < AssimilationInfoRepNonFactionKilledPlayer.GetValueInt()
		CompletedNonFactionKilledPlayer = true
		SetObjectiveCompleted(6, true)
		SetObjectiveDisplayed(6, true, true)
	EndIf
	bCheckNonFactionKilledPlayer = false
EndFunction

Function CheckHelpSuccessGoal()
	If bCheckHelpSuccess || CompletedHelpSuccess
		Return
	EndIf
	bCheckHelpSuccess = true
	If !IsObjectiveCompleted(8) && AssimilationOverseerHelpSuccessNeeded.GetValueInt() < AssimilationInfoHelpSuccess.GetValueInt()
		CompletedHelpSuccess = true
		SetObjectiveCompleted(8, true)
		SetObjectiveDisplayed(8, true, true)
	EndIf
	bCheckHelpSuccess = false
EndFunction

Function UpdateOverseer()
	Actor kOverseer = GetSavedOverseer()
	If kOverseer == None
		ASS_Util.Log(GetName() + ": ERROR: Update with no overseer")
		Return
	EndIf
	If kOverseer.IsDead()
		ASS_Util.Log(GetName() + ": ERROR: Update with dead overseer")
		Return
	EndIf

	Int iVisitDays = AssimilationOverseerDaysRemaining.GetValueInt()
	Int iLateDays = AssimilationOverseerDaysLate.GetValueInt()

	; decrement days remaining until 0 then increment days late
	If iVisitDays > 0
		iVisitDays -= 1
	Else
		iLateDays += 1
	EndIf

	AssimilationOverseerDaysRemaining.SetValueInt(iVisitDays)
	UpdateCurrentInstanceGlobal(AssimilationOverseerDaysRemaining)

	AssimilationOverseerDaysLate.SetValueInt(iLateDays)
	UpdateCurrentInstanceGlobal(AssimilationOverseerDaysLate)

	UpdateObjective()

	ASS_Util.DetailedDebug(GetName() + ": Update Overseer:" + kOverseer + " VisitDays:" + iVisitDays + " LateDays:" + iLateDays)

	ASS_API.SOU(iSavedFaction, kOverseer, iVisitDays, iLateDays)

	StartTimerGameTime(HoursPerDay, iOverseerTimer) ; every day
EndFunction

Function IncNonFactionKilledPlayerCount()
	SetObjectiveCompleted(6, true)
	Int x = Math.Min(MaxNonFactionKilledPlayerNeeded, AssimilationOverseerNonFactionKilledPlayerCount.GetValueInt() * ASS_Util.BoundedIntSetting("iNonFactionKilledPlayerMultiplier:Overseer", 1, MaxNonFactionKilledPlayerMultiplier)) as Int
	AssimilationOverseerNonFactionKilledPlayerCount.SetValueInt(x)
	UpdateCurrentInstanceGlobal(AssimilationOverseerNonFactionKilledPlayerCount)
EndFunction

Function IncHelpSuccessCount()
	SetObjectiveCompleted(8, true)
	Int x = Math.Min(MaxHelpSuccessNeeded, AssimilationOverseerHelpSuccessCount.GetValueInt() * ASS_Util.BoundedIntSetting("iHelpSuccessMultiplier:Overseer", 1, MaxHelpSuccessMultiplier)) as Int
	AssimilationOverseerHelpSuccessCount.SetValueInt(x)
	UpdateCurrentInstanceGlobal(AssimilationOverseerHelpSuccessCount)
EndFunction

Function DecNonFactionKilledPlayerCount()
	SetObjectiveFailed(6, true)
	Int x = Math.Max(1, AssimilationOverseerNonFactionKilledPlayerCount.GetValueInt() / ASS_Util.BoundedIntSetting("iNonFactionKilledPlayerMultiplier:Overseer", 1, MaxNonFactionKilledPlayerMultiplier)) as Int
	AssimilationOverseerNonFactionKilledPlayerCount.SetValueInt(x)
	UpdateCurrentInstanceGlobal(AssimilationOverseerNonFactionKilledPlayerCount)
EndFunction

Function DecHelpSuccessCount()
	SetObjectiveFailed(8, true)
	Int x = Math.Max(1, AssimilationOverseerHelpSuccessCount.GetValueInt() / ASS_Util.BoundedIntSetting("iHelpSuccessMultiplier:Overseer", 1, MaxHelpSuccessMultiplier)) as Int
	AssimilationOverseerHelpSuccessCount.SetValueInt(x)
	UpdateCurrentInstanceGlobal(AssimilationOverseerHelpSuccessCount)
EndFunction

; ======================================= CONSEQUENCES

Function MiscGift()
	Actor kOverseer = GetSavedOverseer()
	If kOverseer == None
		ASS_Util.Log(GetName() + ": ERROR: Gift with no overseer")
		Return
	EndIf
	If kOverseer.IsDead()
		ASS_Util.Log(GetName() + ": ERROR: Gift with dead overseer")
		Return
	EndIf
	ASS_Gift.MiscGift(kOverseer, false, ASS_Gift.GetGiftCount())
EndFunction

Function UpdateRepAssimilationRewind()
	ASS_Faction.UpdateRepAssimilationRewind()
EndFunction

Function UpdateRepSupport()
	ASS_Faction.UpdateRepSupport()
EndFunction

Function RewindAssimilation()
	ASS_Assimilation.RewindPayback()
EndFunction

Bool Function TheftAllowed()
	Return AssimilationTheftQuest.IsRunning()
EndFunction

Function PunishAndStealMostExpensiveInventoryItem()
	Punish()
	StealMostExpensiveInventoryItem()
EndFunction

Function StealMostExpensiveInventoryItem(Actor akActor = None)
	Actor kPunisher = akActor
	If kPunisher == None
		kPunisher = GetSavedOverseer()
	EndIf
	If TheftAllowed()
		ASS_Theft.StealMostExpensiveInventoryItem(kPunisher)
	EndIf
EndFunction

Function PunishAndStealCaps()
	Punish()
	StealCaps()
EndFunction

Function PunishAndStealAllCaps()
	Punish()
	StealAllCaps()
EndFunction

Function StealCaps()
	Float fPercent = iTheftCapsPercentOverseer as Float
	ASS_Theft.StealCapsPercent(GetSavedOverseer(), fPercent)
EndFunction

Function StealAllCaps()
	ASS_Theft.StealCapsPercent(GetSavedOverseer(), 100.0)
EndFunction

Function PunishAndStealEverything()
	Punish()
	StealEverything()
EndFunction

Function StealEverything()
	If TheftAllowed()
		ASS_Theft.StealRepeat(GetSavedOverseer(), iSavedFaction)
	EndIf
EndFunction

Function WaitTillStealStart()
	Int i = 0
	While i < StealTimeout && !ASS_Theft.IsStealing()
		Utility.Wait(1.0)
		i += 1
	EndWhile
EndFunction

Function WaitTillStealFinish()
	Int i = 0
	While i < StealTimeout && ASS_Theft.IsStealing()
		Utility.Wait(1.0)
		i += 1
	EndWhile
EndFunction

Function Punish(Actor akPunisher = None)
	Actor kPunisher = akPunisher
	If kPunisher == None
		kPunisher = GetSavedOverseer()
	EndIf
	If kPunisher != None
		ASS_Util.DetailedDebug(GetName() + ": Punisher Found:" + kPunisher)
		If HasRealHandcuffsCollar(PlayerRef)
			TriggerRealHandcuffsShockCollar(kPunisher, PlayerRef)
		ElseIf HasDeviousDevicesCollar(PlayerRef)
			TriggerDeviousDevicesShockCollar(kPunisher, PlayerRef)
		ElseIf HasBaseGameCollar(PlayerRef)
			TriggerBaseGameShockCollar(kPunisher, PlayerRef)
		EndIf
	Else
		ASS_Util.DetailedDebug(GetName() + ": No Punisher Found")
	EndIf
EndFunction

Function StartTorture(Actor akPunisher = None)
	If akPunisher != None
		kLastPunisher = akPunisher
	EndIf
	If kLastPunisher != None
		Punish(kLastPunisher)
	EndIf
	StartTimerGameTime(0.1, iTortureTimer)
EndFunction

Function StopTorture()
	kLastPunisher = None
	CancelTimerGameTime(iTortureTimer) 
EndFunction

Bool Function HasBaseGameCollar(Actor a)
	WearingBaseGameCollar = a.GetItemCount(DLC04_ShockCollar) != 0 && a.IsEquipped(DLC04_ShockCollar)
	Return WearingBaseGameCollar
EndFunction

Bool Function HasRealHandcuffsCollar(Actor a)
	WearingRealHandcuffsCollar = ASS_Deps.IsWearingRealHandcuffsShockCollar(a)
	Return WearingRealHandcuffsCollar
EndFunction

Bool Function HasDeviousDevicesCollar(Actor a)
	WearingDeviousDevicesCollar = ASS_Deps.IsWearingCollar(a)
	Return WearingDeviousDevicesCollar
EndFunction

Bool Function HasCollar(Actor a = None)
	If !a
		Return false
	EndIf
	WearingCollar = HasBaseGameCollar(a) || HasRealHandcuffsCollar(a) || HasDeviousDevicesCollar(a)
	Return WearingCollar
EndFunction

Function TriggerRealHandcuffsShockCollar(Actor akSource, Actor akTarget)
	ASS_Deps.TriggerShockCollar(akSource, akTarget)
EndFunction

Function TriggerDeviousDevicesShockCollar(Actor akSource, Actor akTarget)
	CastShockSpell(akSource, akTarget)
EndFunction

Function TriggerBaseGameShockCollar(Actor akSource, Actor akTarget)
	CastShockSpell(akSource, akTarget)
EndFunction

Function CastShockSpell(Actor akSource, Actor akTarget)
	Assimilation_ElectricArcSpell.Cast(akSource, akTarget)
EndFunction

ObjectReference Function EquipBaseGameShockCollar(Actor akActor)
	If akActor.GetItemCount(DLC04_ShockCollar) == 0
		ASS_Util.DetailedDebug(GetName() + ": Adding base game shock collar")

		; add one collar to inventory, not silent
		akActor.AddItem(DLC04_ShockCollar, 1, false)
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Equipping base game shock collar")

	; equip collar and make it so the collar cannot be removed, not silent
	akActor.EquipItem(DLC04_ShockCollar, true, false)

	Return None
EndFunction

Function UnequipBaseGameShockCollar(Actor akActor, ObjectReference akCollar = None)
	ASS_Util.DetailedDebug(GetName() + ": Unequipping base game shock collar")

	; unequip collar which can be re-equipped, not silent
	If akCollar != None
		akActor.UnequipItem(akCollar, false, false)
	Else
		akActor.UnequipItem(DLC04_ShockCollar, false, false)
	EndIf
EndFunction

ObjectReference Function EquipShockCollar(Actor akActor, Actor akOverseer, Bool abCollar, Bool abRealHandcuffsCollar)
	Bool bHasCollar = HasCollar(akActor)

	ASS_Util.DetailedDebug(GetName() + ": Equipping shock collar. HasCollar:" + bHasCollar)

	ObjectReference kCollar = None
	If abCollar
		If abRealHandcuffsCollar && AssimilationTheftQuest.IsRunning()
			ASS_Util.DetailedDebug(GetName() + ": Equipping RealHandcuffs shock collar. RealHandcuffsCollar:" + abRealHandcuffsCollar)

			kCollar = ASS_Deps.EquipShockCollar(akActor, ASS_Theft.GetContainer())
			If akOverseer != None
				ASS_Util.DetailedDebug(GetName() + ": Giving Overseer shock collar remote")

				ASS_Deps.GiveShockCollarRemote(akOverseer)
				If IsRunning()
					RealHandcuffsRemote = true
				EndIf
			EndIf
			ASS_Message.Show(190)
		ElseIf !HasDeviousDevicesCollar(akActor) && !HasBaseGameCollar(akActor)
			kCollar = EquipBaseGameShockCollar(akActor)
			ASS_Message.Show(190)
		EndIf
	EndIf
	Return kCollar
EndFunction

Function UnequipShockCollar(Actor akActor, ObjectReference akCollar)
	ASS_Util.DetailedDebug(GetName() + ": Unequipping shock collar")
	If HasBaseGameCollar(akActor)
		UnequipBaseGameShockCollar(akActor, akCollar)
		ASS_Message.Show(191)
	EndIf
EndFunction

; ======================================== REMINDER GROUP

Function SendReminderGroup(ObjectReference akSpawnMarker)
	If AssimilationOverseerForceGreetScene.IsPlaying() || AssimilationOverseerLateQuest.IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Overseer scene is running or Late Reminder group quest running")
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Spawn Overseer Reminder Group at marker " + akSpawnMarker)

	Alias_SpawnMarker.ForceRefTo(akSpawnMarker)

	Bool bStarted = AssimilationOverseerLateQuest.Start()
	
	ASS_Util.DetailedDebug(GetName() + ": Starting AssimilationOverseerLateQuest, success?" + bStarted)

	If bStarted
		Alias_SpawnMarker.ForceRefTo(akSpawnMarker)
	EndIf
EndFunction
