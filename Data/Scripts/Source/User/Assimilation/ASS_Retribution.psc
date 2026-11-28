Scriptname Assimilation:ASS_Retribution extends Quest Conditional

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Dependencies script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Messages script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
	Assimilation:ASS_Main Property ASS_Main Auto Const Mandatory
		{Main script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_HitSquad Property ASS_HitSquad Auto Const Mandatory
		{Hit Squad script}
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
		{Theft script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
	Assimilation:ASS_Observation Property ASS_Observation Auto Const Mandatory
		{Observation script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	ActorValue Property Health Auto Const Mandatory
		{the health actor value}
	Sound Property FXMeleePunchMedium Auto Const Mandatory
		{Medium Punch Sound}
EndGroup

Group ModAssets
	Keyword Property AssimilationHitSquad Auto Const Mandatory
		{indicates Hit Squad actors}
	Keyword Property AssimilationCombat Auto Const Mandatory
		{indicates being affected from combat, i.e. not romance}

	GlobalVariable Property AssimilationRetributionKickoutThreshold Auto Const Mandatory
		{threshold for assimilated faction kickout}
	GlobalVariable Property AssimilationRetributionObserveThreshold Auto Const Mandatory
		{threshold for assimilated faction observation}
	GlobalVariable Property AssimilationRetributionIntimidateThreshold Auto Const Mandatory
		{threshold for assimilated faction intimidation}
	GlobalVariable Property AssimilationRetributionHarrassThreshold Auto Const Mandatory
		{threshold for assimilated faction harrassment}
	GlobalVariable Property AssimilationRetributionSevereThreshold Auto Const Mandatory
		{threshold for assimilated faction severe harrassment}

	Int Property ForgivenStage Auto Const Mandatory
		{the forgiven stage}

	Float Property HitSquadHoursMin Auto Const Mandatory
		{the minimum number of hit squad hours (default: 5.0)}
	Float Property ForgivenessHoursMin Auto Const Mandatory
		{the minimum number of forgiveness hours (default: 5.0)}

	Float Property HarrassPushMin Auto Const Mandatory
		{Minimum push force for Harrass() (default: 80.0)}
	Float Property HarrassPushMax Auto Const Mandatory
		{Maximum push force for Harrass() (default: 120.0)}

	Float Property SeverePushMin Auto Const Mandatory
		{Minimum push force for SevereHarrass() (default: 100.0)}
	Float Property SeverePushMax Auto Const Mandatory
		{Maximum push force for SevereHarrass() (default: 150.0)}

	Float Property SevereDamageMin Auto Const Mandatory
		{Minimum damage dealt in SevereHarrass() (default: 5.0)}
	Float Property SevereDamageMax Auto Const Mandatory
		{Maximum damage dealt in SevereHarrass() (default: 20.0)}

	Float Property ObservePercent Auto Const Mandatory
		{threshold for observation (default: 0.10)}
	Float Property IntimidatePercent Auto Const Mandatory
		{threshold for intimidation (default: 0.25)}
	Float Property HarrassPercent Auto Const Mandatory
		{threshold for harrassment (default: 0.50)}
	Float Property SeverePercent Auto Const Mandatory
		{threshold for severe harrassment (default: 0.75)}
EndGroup

Struct RetributionInfo
	String pName
		{The name of the faction that has retribution}
	Float pRetribution
		{How much retribution this faction currently has. >0 means they are still angry.}
	Float pForgiveness
		{Current accumulated forgiveness toward this faction; when = Retribution, they forgive you.}
	Float pLastKillGameTime
		{The GameTime hour when the last hostile kill for this faction occurred. Used for decay models.}
	Int pIncreaseMessage
		{The number of the message that is shown when retribution is increased for the faction.}
EndStruct

Group RetributionGroup
	RetributionInfo[] Property FactionRetributions Auto
		{The per faction Retribution info}
EndGroup

Group ConditionalGroup
	Float Property CurrentRetribution Auto Conditional
		{The current faction retribution when assimilated}
	Float Property CurrentForgiveness Auto Conditional
		{The current faction forgiveness when assimilated}
	Float Property CurrentDiff Auto Conditional
		{The current difference between retribution and forgiveness}
	Float Property CurrentLastKillGameTime Auto Conditional
		{The current game time when you last killed an assimilated faction member}
EndGroup

Int iForgivenessTimerId = 1
Int iHitSquadTimerId = 2
Float HoursPerDay = 24.0
Bool bInitialized = False
Bool bStopping = False
Bool bHitSquadTimerRunning = False

; Retribution settings
Bool bEnable
Bool bEnableRetribution
Int iOccurs
Float fHitSquadHours
Float fForgivenessHours
Float fForgivenessAmount
Float fAssimilateMult
Float fForgivenessKillGapHours
Bool bForgivenessMessages
Float fAssimilationRetributionAmount
Float fRetributionAmount
Bool bRetributionHitSquad
Bool bRetributionMessages
Int iHitSquadMax
Int iHarrassCapsMin
Int iHarrassCapsMax
Bool bRomanceEnabled
Int iSevereHarrassCapsMin
Int iSevereHarrassCapsMax
Int iDuration
Int iFurnitureRadius
Bool bUseFurniture

; ======================================== SETTINGS

Function ReadSettings()
	bEnable = ASS_Util.BoolSetting("bEnable:General")
	bEnableRetribution = ASS_Util.BoolSetting("bEnable:Retribution")
	iOccurs = ASS_Util.IntSetting("iOccurs:Retribution")
	fHitSquadHours = ASS_Util.FloatSetting("fHitSquadHours:Retribution")
	fForgivenessHours = ASS_Util.FloatSetting("fForgivenessHours:Retribution")
	fForgivenessAmount = ASS_Util.FloatSetting("fForgivenessAmount:Retribution")
	fAssimilateMult = ASS_Util.FloatSetting("fForgivenessMultiplier:Retribution")
	fForgivenessKillGapHours = ASS_Util.FloatSetting("fForgivenessKillGapHours:Retribution")
	bForgivenessMessages = ASS_Util.BoolSetting("bForgivenessMessages:Retribution")
	fAssimilationRetributionAmount = ASS_Util.FloatSetting("fAssimilationRetributionAmount:Retribution")
	fRetributionAmount = ASS_Util.FloatSetting("fRetributionAmount:Retribution")
	bRetributionHitSquad = ASS_Util.BoolSetting("bRetributionHitSquad:Retribution")
	bRetributionMessages = ASS_Util.BoolSetting("bRetributionMessages:Retribution")
	iHitSquadMax = ASS_Util.IntSetting("iHitSquadMax:Retribution")
	iHarrassCapsMin = ASS_Util.IntSetting("iHarrassCapsMin:Retribution")
	iHarrassCapsMax = ASS_Util.IntSetting("iHarrassCapsMax:Retribution")
	bRomanceEnabled = ASS_Util.BoolSetting("bSexEnable:Retribution")
	iSevereHarrassCapsMin = ASS_Util.IntSetting("iSevereHarrassCapsMin:Retribution")
	iSevereHarrassCapsMax = ASS_Util.IntSetting("iSevereHarrassCapsMax:Retribution")
	iDuration = ASS_Util.IntSetting("iSexDuration:Retribution")
	iFurnitureRadius = ASS_Util.IntSetting("iSexFurnitureRadius:Retribution")
	bUseFurniture = ASS_Util.BoolSetting("bSexUseFurniture:Retribution")
EndFunction

Function SettingChange(String id)
	If id == "bEnable:General" || id == "bEnable:Retribution" || id == "iOccurs:Retribution" || id == "fHitSquadHours:Retribution" || id == "fForgivenessAmount:Retribution" || id == "fForgivenessMultiplier:Retribution" || id == "fForgivenessHours:Retribution" || id == "fForgivenessKillGapHours:Retribution" || id == "bForgivenessMessages:Retribution" || id == "fAssimilationRetributionAmount:Retribution" || id == "fRetributionAmount:Retribution" || id == "bRetributionHitSquad:Retribution" || id == "bRetributionMessages:Retribution" || id == "iHitSquadMax:Retribution" || id == "iHarrassCapsMin:Retribution" || id == "iHarrassCapsMax:Retribution" || id == "bSexEnable:Retribution" || id == "iSevereHarrassCapsMin:Retribution" || id == "iSevereHarrassCapsMax:Retribution" || id == "iSexDuration:Retribution" || id == "iSexFurnitureRadius:Retribution" || id == "bSexUseFurniture:Retribution"
		ReadSettings()
	ElseIf id == "fKickoutThreshold:Retribution"
		CalculateThresholds()
	EndIf
EndFunction

Function Update()
	; Nothing to do for now
EndFunction

Function RefreshOnInit()
	ReadSettings()
	CalculateThresholds()
EndFunction

Function RefreshOnLoad()
	ReadSettings()
	CalculateThresholds()
EndFunction

Function CalculateThresholds()
	Float fKickoutThreshold = ASS_Util.FloatSetting("fKickoutThreshold:Retribution")
	AssimilationRetributionKickoutThreshold.SetValue(fKickoutThreshold)
	AssimilationRetributionObserveThreshold.SetValue(fKickoutThreshold * ObservePercent)
	AssimilationRetributionIntimidateThreshold.SetValue(fKickoutThreshold * IntimidatePercent)
	AssimilationRetributionHarrassThreshold.SetValue(fKickoutThreshold * HarrassPercent)
	AssimilationRetributionSevereThreshold.SetValue(fKickoutThreshold * SeverePercent)
EndFunction

; ======================================== UTILITY

Float Function GetForgiveness(Int aiFaction)
	If aiFaction < 0 || aiFaction >= FactionRetributions.Length
		Return 0.0
	EndIf
	Return FactionRetributions[aiFaction].pForgiveness
EndFunction

Float Function GetRetribution(Int aiFaction)
	If aiFaction < 0 || aiFaction >= FactionRetributions.Length
		Return 0.0
	EndIf
	Return FactionRetributions[aiFaction].pRetribution
EndFunction

Float Function GetLastKillGameTime(Int aiFaction)
	If aiFaction < 0 || aiFaction >= FactionRetributions.Length
		Return 0.0
	EndIf
	Return FactionRetributions[aiFaction].pLastKillGameTime
EndFunction

Function InitAssimilatedFactionConditionals()
	CurrentRetribution = 0.0
	CurrentForgiveness = 0.0
	CurrentDiff = 0.0
	CurrentLastKillGameTime = 0.0
EndFunction

; ======================================== EVENTS

Event OnQuestInit()
	If bInitialized || bStopping
		Return
	EndIf
	bInitialized = True

	ASS_Util.Debug(GetName() + ": Init: faction betrayal detected")
	ReadSettings()
	CalculateThresholds()
	InitAssimilatedFactionConditionals()
	StartForgivenessTimer()
	StartHitSquadTimer()
EndEvent

Event OnQuestShutdown()
	If bStopping
		Return
	EndIf
	bStopping = True

	ASS_Util.Debug(GetName() + ": Shutdown: all factions have forgiven the player")
	StopForgivenessTimer()
	StopHitSquadTimer()
	ASS_HitSquad.FinishHitSquad()
	ASS_Observation.StopQuest()
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

Event OnTimerGameTime(int aiTimerId)
	If aiTimerId == iForgivenessTimerId
		ProcessForgiveness()
	ElseIf aiTimerId == iHitSquadTimerId
		ProcessHitSquad()
	EndIf
EndEvent

; ======================================== HIT SQUADS

Function StartHitSquadTimer()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip start hit squad timer. Quest was stopping.")
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Starting hit squad timer.")
	Float fHours = Math.Max(HitSquadHoursMin, fHitSquadHours)
	CancelTimerGameTime(iHitSquadTimerId)
	StartTimerGameTime(fHours, iHitSquadTimerId)
	bHitSquadTimerRunning = True
EndFunction

Function StopHitSquadTimer()
	ASS_Util.DetailedDebug(GetName() + ": Stopping hit squad timer.")
	CancelTimerGameTime(iHitSquadTimerId)
	bHitSquadTimerRunning = False
EndFunction

Function ProcessHitSquad()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip process hit squad. Quest was stopping.")
		StartHitSquadTimer()
		Return
	EndIf

	If GetFactionsWithRetribution(True).Length <= 0
		ASS_Util.DetailedDebug(GetName() + ": No factions with retribution. Skipping hit squad.")
		StartHitSquadTimer()
		Return
	EndIf

	ASS_HitSquad.StartHitSquad()
	StartHitSquadTimer()
EndFunction

Int Function GetHitSquadFaction()
	Return ASS_HitSquad.GetHitSquadFaction()
EndFunction

Function DismissHitSquad(Int aiFaction)
	If ASS_HitSquad.HitSquadActive() && aiFaction == GetHitSquadFaction()
		ASS_HitSquad.FinishHitSquad()
	EndIf
EndFunction		

; ======================================== FORGIVENESS

Function StartForgivenessTimer()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip start forgiveness timer. Quest was stopping.")
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Starting forgiveness timer.")
	Float fHours = Math.Max(ForgivenessHoursMin, fForgivenessHours)
	CancelTimerGameTime(iForgivenessTimerId)
	StartTimerGameTime(fHours, iForgivenessTimerId)
EndFunction

Function StopForgivenessTimer()
	ASS_Util.DetailedDebug(GetName() + ": Stopping forgiveness timer.")
	CancelTimerGameTime(iForgivenessTimerId)
EndFunction

Function ProcessForgiveness()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip process forgiveness. Quest was stopping.")
		Return
	EndIf

	; ================================================================
	; Applies forgiveness to each faction once per forgiveness tick.
	; Forgiveness gained = BaseRate   Assimilation Mult   TimeSinceKill Mult
	; ================================================================

	Float fAssimilationFactor
	Float fHoursSinceKill
	Float fTimeFactor
	Float fForgiveThisTick
	Float fBaseAmount = Math.Max(0, fForgivenessAmount)

	Bool bAssimilated = ASS_Faction.Assimilated()
	Int iAssimilatedFaction
	If bAssimilated
		iAssimilatedFaction = ASS_Faction.GetAssimilatedFactionEnum()
	Else
		iAssimilatedFaction = -1
	EndIf

	; Current GameTime is in DAYS
	Float fNow = Utility.GetCurrentGameTime()

	Int iCount = FactionRetributions.Length

	ASS_Util.DetailedDebug(GetName() + ": Starting Forgiveness for " + iCount + " Factions. Assimilated:" + bAssimilated + " AssimilatedFaction:" + iAssimilatedFaction)

	Bool bForgiven = False
	Int iFaction = 0
	While iFaction < iCount

		String f = "Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ")"

		; Only evaluate factions that have retribution, i.e. a value greater than zero
		If HasActiveRetribution(iFaction)

			; =======================================================
			; 1) Assimilation   Reputation Multiplier
			; =======================================================
			Bool bAssimilatedToFaction = (iFaction == iAssimilatedFaction)
			If bAssimilatedToFaction
				fAssimilationFactor = ASS_Faction.GetAssimilatedRepAmountFloat(fAssimilateMult)
			Else
				fAssimilationFactor = 1.0
			EndIf

			; =======================================================
			; 2) Time-since-last-kill multiplier
			;    GameTime is in days ? convert to hours
			; =======================================================
			fHoursSinceKill = (fNow - FactionRetributions[iFaction].pLastKillGameTime) * HoursPerDay
			fHoursSinceKill = Math.Max(fHoursSinceKill, 0.0) ; no negative hours

			; Prevent divide-by-zero
			If fForgivenessKillGapHours <= 0.0
				fTimeFactor = 1.0
			Else
				; The "longer you wait the higher the multiplier"
				fTimeFactor = fHoursSinceKill / (fHoursSinceKill + fForgivenessKillGapHours)
			EndIf

			; =======================================================
			; 3) Calculate final forgiveness for this tick
			; =======================================================
			fForgiveThisTick = fBaseAmount * fAssimilationFactor * fTimeFactor

			Float OldForgiveness = FactionRetributions[iFaction].pForgiveness

			If bForgivenessMessages && !bForgiven && fForgiveThisTick > 0.0
				bForgiven = True
			EndIf

			FactionRetributions[iFaction].pForgiveness += fForgiveThisTick

			ASS_Util.DetailedDebug(GetName() + ": " + f + " AssimilatedToFaction:" + bAssimilatedToFaction + " OldForgiveness:" + OldForgiveness + " NewForgiveness:" + FactionRetributions[iFaction].pForgiveness + " Amount:" + fForgiveThisTick + " BaseAmount:" + fBaseAmount + " AssimilationFactor:" + fAssimilationFactor + " TimeFactor:" + fTimeFactor)

			ASS_API.SFI(iFaction, fForgiveThisTick, FactionRetributions[iFaction].pForgiveness)

			; If fully forgiven, reset both forgiveness and retribution
			If FactionRetributions[iFaction].pForgiveness >= FactionRetributions[iFaction].pRetribution
				ASS_Util.DetailedDebug(GetName() + ": " + f + " is fully forgiven")
				FactionRetributions[iFaction].pForgiveness = 0.0
				FactionRetributions[iFaction].pRetribution = 0.0
				If bAssimilatedToFaction
					ASS_Observation.StopQuest()
				EndIf
			EndIf

			; Update the current assimilated faction forgiveness
			If bAssimilatedToFaction
				CurrentRetribution = FactionRetributions[iFaction].pRetribution
				CurrentForgiveness = FactionRetributions[iFaction].pForgiveness
				CurrentDiff = CurrentRetribution - CurrentForgiveness
				ASS_Util.DetailedDebug(GetName() + ": " + f + " AssimilatedToFaction:" + bAssimilatedToFaction + " CurrentRetribution:" + CurrentRetribution + " CurrentForgiveness:" + CurrentForgiveness + " CurrentDiff:" + CurrentDiff)
			EndIf
		EndIf

		iFaction += 1
	EndWhile

	If bForgiven
		ASS_Message.Show(221)
	EndIf

	; See if quest can stop
	If !CheckForgiveness()
		StartForgivenessTimer()
	EndIf

	; See if Hit Squad timer is running
	If !bHitSquadTimerRunning
		StartHitSquadTimer()
	EndIf
EndFunction

Bool Function CheckForgiveness()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip check forgiveness. Quest was stopping.")
		Return True
	EndIf

	If !IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Retribution quest not running. All forgiven.")
		Return True
	EndIf

	Int[] arr = GetFactionsWithRetribution(False)
	If arr.Length > 0
		Return False
	EndIf

	ASS_Util.Debug(GetName() + ": All retribution cleared. Stopping Retribution quest.")
	StopForgivenessTimer()
	SetStage(ForgivenStage)
	Return True
EndFunction

; ======================================== RETRIBUTION

; return how many triads from 1-8 are sent after the player based on their retribution and forgiveness
Int Function CalculateTriadCount(Int aiFaction)
	If aiFaction < 0 || aiFaction >= FactionRetributions.Length
		Return 0
	EndIf

	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip calculate triad count. Quest was stopping.")
		Return 0
	EndIf

	Float retribution = GetRetribution(aiFaction)
	If retribution <= 0.0
		Return 0
	EndIf

	Float forgiveness = GetForgiveness(aiFaction)

	; Remaining retribution that still needs to be forgiven
	Float remaining = retribution - forgiveness
	remaining = Math.Max(0.0, remaining)

	; Base scaling using sqrt
	Int count = Math.Sqrt(remaining) as Int

	; Ensure at least 1 triad if there is retribution
	count = Math.Max(1, count) as Int

	; Cap by player level to protect low-level players
	Int playerLevel = Game.GetPlayer().GetLevel()
	Int levelCap = (playerLevel / 5) + 1
	count = Math.Min(count, levelCap) as Int

	; Final clamp to configured max
	count = Math.Min(count, iHitSquadMax) as Int

	Return count
EndFunction

Int Function GetRandomFactionIndex(Bool abSkipAssimilatedFaction = True)
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip get random faction index. Quest was stopping.")
		Return -1
	EndIf

	Int[] arr = GetFactionsWithRetribution(abSkipAssimilatedFaction)
	If arr.Length == 0
		Return -1
	EndIf
	Return arr[Utility.RandomInt(0, arr.Length - 1)]
EndFunction
	
Int[] Function GetFactionsWithRetribution(Bool abSkipAssimilatedFaction)
	Bool bAssimilated = ASS_Faction.Assimilated()
	Int iAssimilatedFaction
	If bAssimilated
		iAssimilatedFaction = ASS_Faction.GetAssimilatedFactionEnum()
	Else
		iAssimilatedFaction = -1
	EndIf

	Int[] arr = new Int[0]
	If bStopping
		Return arr
	EndIf
	Int iCount = FactionRetributions.Length
	Int iFaction = 0
	While iFaction < iCount
		If FactionRetributions[iFaction].pRetribution > 0.0 && (!abSkipAssimilatedFaction || !bAssimilated || iAssimilatedFaction != iFaction)
			String f = "Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ")"
			ASS_Util.DetailedDebug(GetName() + ": " + f + " still has Forgiveness:" + FactionRetributions[iFaction].pForgiveness + " Retribution:" + FactionRetributions[iFaction].pRetribution + " Diff:" + (FactionRetributions[iFaction].pRetribution - FactionRetributions[iFaction].pForgiveness))
			arr.Add(iFaction)
		EndIf
		iFaction += 1
	EndWhile
	Return arr
EndFunction

Bool Function HasActiveRetribution(Int aiFaction)
	If aiFaction < 0 || aiFaction >= FactionRetributions.Length
		Return False
	EndIf
	Return FactionRetributions[aiFaction].pRetribution > 0.0
EndFunction

Bool Function StartRetribution(Actor akActor)
	If !bEnable || !bEnableRetribution
		ASS_Util.DetailedDebug(GetName() + ": Skip start. Retribution not started as disabled")
		Return False
	EndIf

	Int iFaction = ASS_Util.DetermineFaction(akActor)
	If !ASS_Enum.IsAssimilationFaction(iFaction)
		ASS_Util.DetailedDebug(GetName() + ": Skip start. Retribution not started as it does not apply for Actor:" + akActor)
		Return False
	EndIf

	String f = "Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ")"
	If iOccurs == 2
		ASS_Util.DetailedDebug(GetName() + ": chance setting passes for " + f + " due to always selection")
	ElseIf iOccurs == 1
		ASS_Util.DetailedDebug(GetName() + ": chance setting fails for " + f + " due to never selection")
		Return False
	ElseIf !ASS_Util.RetributionFactionChancePasses(iFaction)
		ASS_Util.DetailedDebug(GetName() + ": chance setting fails for " + f + " due to not passing")
		Return False
	EndIf

	If !IsRunning()
		Bool bStarted = Start()
		If !ASS_Util.WaitForQuestToStart(Self)
			ASS_Util.DetailedDebug(GetName() + ": ERROR: Retribution quest did not fully initialize.")
			Return False
		Else
			ASS_Util.DetailedDebug(GetName() + ": Actor:" + akActor + " started Retribution quest.")
		EndIf
	EndIf

	IncrementRetributionFaction(akActor, iFaction)
	Return True
EndFunction

Function IncrementRetributionActor(Actor akActor)
	IncrementRetributionFaction(akActor, -1)
EndFunction

Bool Function IncrementRetributionFaction(Actor akActor, Int aiFaction)
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip retribution increment. Retribution is stopping and cannot increase.")
		Return False
	EndIf

	If akActor == None
		ASS_Util.DetailedDebug(GetName() + ": Retribution not incremented as Actor is None")
		CheckForgiveness()
		Return False
	EndIf

	If akActor.HasKeyword(AssimilationHitSquad) && !bRetributionHitSquad
		ASS_Util.DetailedDebug(GetName() + ": Retribution not incremented as Hit Squad Actor:" + akActor)
		Return False
	EndIf

	If ASS_Enum.InvalidFaction(aiFaction)
		aiFaction = ASS_Util.DetermineFaction(akActor)
	EndIf

	If ASS_Enum.InvalidFaction(aiFaction)
		ASS_Util.DetailedDebug(GetName() + ": Retribution not incremented as invalid Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ") Actor:" + akActor)
		CheckForgiveness()
		Return False
	EndIf

	If !ASS_Enum.IsAssimilationFaction(aiFaction)
		ASS_Util.DetailedDebug(GetName() + ": Retribution not incremented as not Assimilation Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ") Actor:" + akActor)
		CheckForgiveness()
		Return False
	EndIf

	Float fAmount
	If ASS_Faction.Assimilated()
		fAmount = Math.Max(0.0, fAssimilationRetributionAmount)
	Else
		fAmount = Math.Max(0.0, fRetributionAmount)
	EndIf

	Int iMsgNum = FactionRetributions[aiFaction].pIncreaseMessage
	If bRetributionMessages && iMsgNum >= 0
		ASS_Message.Show(iMsgNum)
	EndIf

	FactionRetributions[aiFaction].pRetribution += fAmount
	FactionRetributions[aiFaction].pLastKillGameTime = Utility.GetCurrentGameTime()

	ASS_API.SRI(aiFaction, akActor, fAmount, FactionRetributions[aiFaction].pRetribution)

	If ASS_Faction.Assimilated() && ASS_Faction.GetAssimilatedFactionEnum() == aiFaction
		CurrentRetribution = FactionRetributions[aiFaction].pRetribution
		CurrentDiff = CurrentRetribution - CurrentForgiveness
		CurrentLastKillGameTime = FactionRetributions[aiFaction].pLastKillGameTime
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Increased Retribution for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ") Actor:" + akActor + " by " + fAmount + " for a total of " + FactionRetributions[aiFaction].pRetribution)
	Return True
EndFunction

; ======================================== MESSAGE

Float Function GetArg(Int aiFaction)
	If aiFaction < 0 || aiFaction >= FactionRetributions.Length
		Return 0.0
	EndIf
	Return Math.Max(0.0, FactionRetributions[aiFaction].pRetribution - FactionRetributions[aiFaction].pForgiveness)
EndFunction

Function ShowRetributionInfoMessage()
	If IsRunning() && !bStopping
		ASS_Message.Show(214, GetArg(ASS_Enum.EFactionRaider), GetArg(ASS_Enum.EFactionGunner), GetArg(ASS_Enum.EFactionForged), GetArg(ASS_Enum.EFactionMutant), GetArg(ASS_Enum.EFactionRustDevil), GetArg(ASS_Enum.EFactionTrapper), GetArg(ASS_Enum.EFactionOperator), GetArg(ASS_Enum.EFactionPack), GetArg(ASS_Enum.EFactionDisciple))
		ASS_Message.Show(215, GetArg(ASS_Enum.EFactionChildrenOfAtom), GetArg(ASS_Enum.EFactionTriggermen), GetArg(ASS_Enum.EFactionRailroad), GetArg(ASS_Enum.EFactionBrotherhoodOfSteel), GetArg(ASS_Enum.EFactionInstitute), GetArg(ASS_Enum.EFactionMinutemen), GetArg(ASS_Enum.EFactionHubologist), GetArg(ASS_Enum.EFactionAtomCat))
	EndIf
EndFunction

; ======================================== HARRASS

Function HarrassPlayer(Int aiType, Actor akActor)
	If aiType == 0
		Observe()
	ElseIf aiType == 1
		Intimidate(akActor)
	ElseIf aiType == 2
		Harrass(akActor)
	ElseIf aiType == 3
		SevereHarrass(akActor)
	ElseIf aiType == 4
		KickOut(akActor)
	EndIf
EndFunction

Function Observe()
	Int iChoice = Utility.RandomInt(1, 2) ; 50% chance nothing happens
	ASS_Util.DetailedDebug(GetName() + ": Observe Choice:" + iChoice)
	If iChoice == 1
		ASS_Observation.StartObservationQuest()
	EndIf
EndFunction

Function Intimidate(Actor akActor)
	If akActor == None
		Return
	EndIf
	Int iChoice = Utility.RandomInt(1, 4) ; 25% chance nothing happens
	ASS_Util.DetailedDebug(GetName() + ": Intimidate Choice:" + iChoice)
	If iChoice == 1
		ASS_Observation.StartObservationQuest()		
	ElseIf iChoice == 2
		FXMeleePunchMedium.Play(akActor)
		akActor.PushActorAway(PlayerRef, Utility.RandomFloat(HarrassPushMin, HarrassPushMax))
	ElseIf iChoice == 3
		Bool bHasCombatKeyword =  akActor.HasKeyword(AssimilationCombat)
		ASS_Util.ActorKeyword(akActor, AssimilationCombat)
		ASS_Main.AffectActor(akActor)
		If !bHasCombatKeyword
			ASS_Util.ActorKeyword(akActor, AssimilationCombat, true)
		EndIf
	EndIf
EndFunction

Function Harrass(Actor akActor)
	If akActor == None
		Return
	EndIf
	Int iChoice = Utility.RandomInt(1, 5) ; 20% chance nothing happens
	ASS_Util.DetailedDebug(GetName() + ": Harrass Choice:" + iChoice)
	If iChoice == 1
		ASS_Observation.StartObservationQuest()		
	ElseIf iChoice == 2
		FXMeleePunchMedium.Play(akActor)
		akActor.PushActorAway(PlayerRef, Utility.RandomFloat(HarrassPushMin, HarrassPushMax))
	ElseIf iChoice == 3
		Bool bHasCombatKeyword =  akActor.HasKeyword(AssimilationCombat)
		ASS_Util.ActorKeyword(akActor, AssimilationCombat)
		ASS_Main.AffectActor(akActor)
		If !bHasCombatKeyword
			ASS_Util.ActorKeyword(akActor, AssimilationCombat, true)
		EndIf
	ElseIf iChoice == 4
		Int min = iHarrassCapsMin
		If min < 1
			min = 1
		EndIf
		Int max = iHarrassCapsMax
		If max < 1
			max = 1
		EndIf
		ASS_Theft.StealCapsRange(akActor, min, max)
	EndIf
EndFunction

Function SevereHarrass(Actor akActor)
	If akActor == None
		Return
	EndIf
	Int iMax = 4 ; something always happens for severe
	If bRomanceEnabled
		iMax += 1
	EndIf
	Int iChoice = Utility.RandomInt(1, iMax)
	ASS_Util.DetailedDebug(GetName() + ": Severe Harrass Choice:" + iChoice)
	If iChoice == 1
		FXMeleePunchMedium.Play(akActor)
		akActor.PushActorAway(PlayerRef, Utility.RandomFloat(SeverePushMin, SeverePushMax))
		PlayerRef.DamageValue(Health, Utility.RandomFloat(SevereDamageMin, SevereDamageMax))
	ElseIf iChoice == 2
		Bool bHasCombatKeyword =  akActor.HasKeyword(AssimilationCombat)
		ASS_Util.ActorKeyword(akActor, AssimilationCombat)
		ASS_Main.AffectActor(akActor)
		If !bHasCombatKeyword
			ASS_Util.ActorKeyword(akActor, AssimilationCombat, true)
		EndIf
	ElseIf iChoice == 3
		Int min = iSevereHarrassCapsMin
		If min < 1
			min = 1
		EndIf
		Int max = iSevereHarrassCapsMax
		If max < 1
			max = 1
		EndIf
		ASS_Theft.StealCapsRange(akActor, min, max)
	ElseIf iChoice == 4
		ASS_Theft.StealRandomInventoryItem(akActor)
	ElseIf iChoice == 5
		Actor[] arr = new Actor[2]
		AddActor(arr, PlayerRef)
		AddActor(arr, akActor)
		StartAnimation(RandomlySwap(arr), 6)
	EndIf
EndFunction

Function KickOut(Actor akActor)
	If akActor == None
		Return
	EndIf

	If !ASS_Faction.Assimilated()
		ASS_Util.Debug(GetName() + ": WARNING: Attempted to kick player out of their assimilated faction but they were not assimilated.")
		Return
	EndIf

	Int iFaction = ASS_Util.DetermineFaction(akActor)
	String sFactionName = ASS_Enum.GetFactionName(iFaction)

	Int iAssimilatedFaction = ASS_Faction.GetAssimilatedFactionEnum()
	String sAssimilatedName = ASS_Enum.GetFactionName(iAssimilatedFaction)

	If iFaction != iAssimilatedFaction
		ASS_Util.Debug(GetName() + ": WARNING: Attempted to kick player out of their assimilated faction but they were not talking to a member of their assimilated faction.")
		Return
	EndIf

	ASS_Assimilation.FinishAssimilationKickedOut(iAssimilatedFaction, sAssimilatedName, iFaction, sFactionName)
EndFunction

Function AddActor(Actor[] arr, Actor a)
	If !a.IsDead() && !ASS_Deps.IsActorBusy(a) && arr
		arr.Add(a)
	EndIf
EndFunction

Actor[] Function RandomlySwap(Actor[] akActors)
	If akActors.Length < 2
		Return akActors
	EndIf
	If Utility.RandomInt(0, 1) == 1
		Actor temp = akActors[1]
		akActors[1] = akActors[0]
		akActors[0] = temp
	EndIf
	Return akActors
EndFunction

Function StartAnimation(Actor[] akActors, Int aiType)
	ASS_Util.DetailedDebug(GetName() + ": Sex Actors:" + akActors + " Type:" + aiType)
	ASS_Main.StartAnimation(akActors, aiType, iDuration, iFurnitureRadius, bUseFurniture)
EndFunction