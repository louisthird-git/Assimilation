Scriptname Assimilation:ASS_Faction extends Quest
	{Faction assimilation script}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Dependencies script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
		{Overseer script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
EndGroup

Group ModAssets
	Quest Property AssimilationQuest Auto Const Mandatory
		{Assimilation Quest}
	Quest Property OverseerQuest Auto Const Mandatory
		{Overseer Quest}
	GlobalVariable Property AssimilationState Auto Const Mandatory
		{State of Assimilation}
	ActorValue Property AssimilationFaction Auto Const Mandatory
		{The faction number that the player is assimilated into if zero or greater.}

	GlobalVariable Property AssimilationInfoFactionInitial Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionInitialTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionKickout Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionKickoutTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionRewind Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionRewindTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionRepeatSame Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionRepeatSameTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionRepeatDifferent Auto Const Mandatory
	GlobalVariable Property AssimilationInfoFactionRepeatDifferentTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepFactionKilled Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepFactionKilledPlayer Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepFactionKilledTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepNonFactionKilled Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepNonFactionKilledPlayer Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepNonFactionKilledTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoTheftInitial Auto Const Mandatory
	GlobalVariable Property AssimilationInfoTheftInitialTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoTheftRepeat Auto Const Mandatory
	GlobalVariable Property AssimilationInfoTheftRepeatTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepCurrent Auto Const Mandatory
	GlobalVariable Property AssimilationInfoRepLast Auto Const Mandatory
	GlobalVariable Property AssimilationInfoHelpStarted Auto Const Mandatory
	GlobalVariable Property AssimilationInfoHelpStartedTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoHelpFinished Auto Const Mandatory
	GlobalVariable Property AssimilationInfoHelpFinishedTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoHelpSuccess Auto Const Mandatory
	GlobalVariable Property AssimilationInfoHelpSuccessTotal Auto Const Mandatory
	GlobalVariable Property AssimilationInfoHelpFailure Auto Const Mandatory
	GlobalVariable Property AssimilationInfoHelpFailureTotal Auto Const Mandatory

	Int Property StartingStage Auto Const Mandatory
		{the quest starting stage}
	Int Property AssimilatedStage Auto Const Mandatory
		{the assimilated quest stage}
	Int Property PaidUpStage Auto Const Mandatory
		{ready to leave the faction stage}
	Int Property FailedStage Auto Const Mandatory
		{the quest was failed}
EndGroup

Group ListConstants
	FactionInfo[] Property kFactions Auto Const Mandatory
		{Database of faction information not stored in user save game}
EndGroup

Group Lists
	FactionStatus[] Property kStatus Auto
		{Database of faction status stored in user save game}
EndGroup

Struct FactionInfo
	Faction pFaction
	Int pMessage
	Int pReminder
	Int pUnoReminder
	Int pLeaveMessage
	FormList pEnemiesHard
	FormList pEnemies
	FormList pFriends
	FormList pGifts
EndStruct

Struct FactionStatus
	Float pReputation
	Int pAssimilations
	Int pKickouts
	Int pRepeatSame
	Int pRepeatDifferent
	Int pRepNonFactionKilled
	Int pRepNonFactionKilledPlayer
	Int pRepFactionKilled
	Int pRepFactionKilledPlayer
	Int pThefts
	Int pTheftRepeats
	Int pRewinds
	Int pHelpStarted
	Int pHelpFinished
	Int pHelpSuccess
	Int pHelpFailure
EndStruct

; ======================================== ASSIMILATION

Function Update()
	; nothing to do for now
EndFunction

Bool Function Assimilated()
	Return AssimilationQuest.IsRunning()
EndFunction

Int Function GetAssimilatedFactionEnum(Int f = -1)
	If Assimilated()
		Return PlayerRef.GetValue(AssimilationFaction) as Int
	EndIf
	If f == -1
		Return GetActorFactionEnum(PlayerRef)
	EndIf
	Return f
EndFunction

Int Function GetActorFactionEnum(Actor a)
	Return ASS_Util.DetermineFaction(a)
EndFunction

Bool Function SameAssimilatedFaction(Actor a)
	If a == None
		Return False
	EndIf
	Return GetAssimilatedFactionEnum() == GetActorFactionEnum(a)
EndFunction

Faction Function GetAssimilatedFaction(Faction f = None)
	If Assimilated()
		Return DetermineFaction(GetAssimilatedFactionEnum())
	EndIf
	If f == None
		Return DetermineFaction(GetActorFactionEnum(PlayerRef))
	EndIf
	Return f
EndFunction

Function AffectFaction(Int aiFaction, Actor akPartnerRef, Bool abRelocate, Bool abTheft, Bool abOverseer, Bool abDismiss, Bool abReward, Bool abCombat, Bool abHelping, Bool abSex, Bool abRape, Bool abHugging, Bool abKissing, Bool abPose, Bool abProstitution)
	String s = "Faction: Skipping assimilation as "
	If ASS_Util.CheckDebug(ASS_Util.InvalidFaction(aiFaction, "AffectFaction") || DetermineFaction(aiFaction) == None, s + "invalid Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")") || ASS_Util.CheckDebug(ASS_Assimilation.FinishingAssimilation(), s + "finishing the current assimilation") || ASS_Util.CheckDebug(PlayerRef.IsDead(), s + "player is dead") || ASS_Util.CheckDebug(akPartnerRef.IsDead(), s + "partner is dead")
		Return
	EndIf

	If Assimilated()
		If GetAssimilatedFactionEnum() < 0
			; error recovery as quest running with unassimilated faction number
			Int iState = AssimilationState.GetValue() as Int
			If iState == StartingStage
				ASS_Util.Debug("Faction: Cancelling previous assimilation as player never started it")
				AssimilationQuest.Stop()
			ElseIf iState == AssimilatedStage || iState == PaidUpStage
				ASS_Util.Debug("Faction: Finishing previous assimilation as player never ended or decided how to end it")
				AssimilationQuest.SetStage(FailedStage)
			Else
				ASS_Util.Debug(s + "scripts are currently changing assimilation settings")
				Return
			EndIf
		Else	
			ASS_Assimilation.SetAssimilationInfo(ASS_Assimilation.CreateAssimilationInfo(aiFaction, akPartnerRef, false, abRelocate, abTheft, abOverseer, abDismiss, abReward, abCombat, abHelping, abSex, abRape, abHugging, abKissing, abPose, abProstitution))
			ASS_Assimilation.Repeat()
		EndIf
	Else
		; do not start assimilation as player is still running AAF animations or busy with AAF Violate
		If ASS_Deps.IsPlayerBusy()
			ASS_Util.Debug(s + "player is busy running animations")
			Return
		Else
			AssimilationQuest.Start()
			ASS_Assimilation.SetAssimilationInfo(ASS_Assimilation.CreateAssimilationInfo(aiFaction, akPartnerRef, true, abRelocate, abTheft, abOverseer, abDismiss, abReward, abCombat, abHelping, abSex, abRape, abHugging, abKissing, abPose, abProstitution))
		EndIf
	EndIf
EndFunction

; ======================================== FACTION INFO

Faction Function DetermineFaction(Int f)
	If ASS_Util.InvalidFaction(f, "DetermineFaction")
		Return None
	EndIf
	FactionInfo info = kFactions[f]
	If info != None
		Return info.pFaction
	EndIf
	Return None
EndFunction

FormList Function GetFactionEnemies(Int f)
	If ASS_Util.InvalidFaction(f, "GetFactionEnemies")
		Return None
	EndIf
	FactionInfo info = kFactions[f]
	If info != None
		Return info.pEnemies
	EndIf
	Return None
EndFunction

FormList Function GetFactionEnemiesHard(Int f)
	If ASS_Util.InvalidFaction(f, "GetFactionEnemiesHard")
		Return None
	EndIf
	FactionInfo info = kFactions[f]
	If info != None
		Return info.pEnemiesHard
	EndIf
	Return None
EndFunction

FormList Function GetFactionFriends(Int f)
	If ASS_Util.InvalidFaction(f, "GetFactionFriends")
		Return None
	EndIf
	FactionInfo info = kFactions[f]
	If info != None
		Return info.pFriends
	EndIf
	Return None
EndFunction

FormList Function GetFactionGifts(Int f)
	If ASS_Util.InvalidFaction(f, "GetFactionGifts")
		Return None
	EndIf
	FactionInfo info = kFactions[f]
	If info != None
		Return info.pGifts
	EndIf
	Return None
EndFunction

Function ShowFactionAssimilationMessage(Int f, Bool abLeave)
	If ASS_Util.InvalidFaction(f, "ShowFactionAssimilationMessage")
		Return
	EndIf
	FactionInfo info = kFactions[f]
	If info != None
		If abLeave
			ASS_Message.Show(info.pLeaveMessage)
		Else
			ASS_Message.Show(info.pMessage)
		EndIf
	EndIf
EndFunction

Function ShowFactionReminderMessage(Int f, Int aiRemaining)
	If ASS_Util.InvalidFaction(f, "ShowFactionReminderMessage")
		Return
	EndIf
	FactionInfo info = kFactions[f]
	If info != None
		If aiRemaining == 1
			ASS_Message.Show(info.pUnoReminder)
		ElseIf aiRemaining > 0
			ASS_Message.Show(info.pReminder, aiRemaining as Float)
		EndIf
	EndIf
EndFunction

Function IncAssimilations(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncAssimilations")
		Return
	EndIf

	kStatus[f].pAssimilations += i
	AssimilationInfoFactionInitial.SetValueInt(kStatus[f].pAssimilations)
	AssimilationInfoFactionInitialTotal.Mod(1)

	AssimilationInfoRepLast.SetValue(GetRep(f))
	ClearRep(f)
EndFunction

Function IncKickouts(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncKickouts")
		Return
	EndIf

	kStatus[f].pKickouts += i
	AssimilationInfoFactionKickout.SetValueInt(kStatus[f].pKickouts)
	AssimilationInfoFactionKickoutTotal.Mod(1)
EndFunction

Function IncRewinds(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncRewinds")
		Return
	EndIf

	kStatus[f].pRewinds += i
	AssimilationInfoFactionRewind.SetValueInt(kStatus[f].pRewinds)
	AssimilationInfoFactionRewindTotal.Mod(1)
EndFunction

Function IncRepeatSame(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncRepeatSame")
		Return
	EndIf

	kStatus[f].pRepeatSame += i
	AssimilationInfoFactionRepeatSame.SetValueInt(kStatus[f].pRepeatSame)
	AssimilationInfoFactionRepeatSameTotal.Mod(1)
EndFunction

Function IncRepeatDifferent(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncRepeatDifferent")
		Return
	EndIf

	kStatus[f].pRepeatDifferent += i
	AssimilationInfoFactionRepeatDifferent.SetValueInt(kStatus[f].pRepeatDifferent)
	AssimilationInfoFactionRepeatDifferentTotal.Mod(1)
EndFunction

Function IncRepNonFactionKilled(Actor akKiller, Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncRepNonFactionKilled")
		Return
	EndIf

	If akKiller == PlayerRef
		kStatus[f].pRepNonFactionKilledPlayer += i
		AssimilationInfoRepNonFactionKilledPlayer.SetValueInt(kStatus[f].pRepNonFactionKilledPlayer)
	Else
		kStatus[f].pRepNonFactionKilled += i
		AssimilationInfoRepNonFactionKilled.SetValueInt(kStatus[f].pRepNonFactionKilled)
	EndIf
	AssimilationInfoRepNonFactionKilledTotal.Mod(1)
EndFunction

Function IncRepFactionKilled(Actor akKiller, Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncRepFactionKilled")
		Return
	EndIf

	If akKiller != None && akKiller == PlayerRef
		kStatus[f].pRepFactionKilledPlayer += i
		AssimilationInfoRepFactionKilledPlayer.SetValueInt(kStatus[f].pRepFactionKilledPlayer)
	Else
		kStatus[f].pRepFactionKilled += i
		AssimilationInfoRepFactionKilled.SetValueInt(kStatus[f].pRepFactionKilled)
	EndIf
	AssimilationInfoRepFactionKilledTotal.Mod(1)
EndFunction

Function IncThefts(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncThefts")
		Return
	EndIf

	kStatus[f].pThefts += i
	AssimilationInfoTheftInitial.SetValueInt(kStatus[f].pThefts)
	AssimilationInfoTheftInitialTotal.Mod(1)
EndFunction

Function IncTheftRepeats(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncTheftRepeats")
		Return
	EndIf

	kStatus[f].pTheftRepeats += i
	AssimilationInfoTheftRepeat.SetValueInt(kStatus[f].pTheftRepeats)
	AssimilationInfoTheftRepeatTotal.Mod(1)
EndFunction

Function IncHelpStarted(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncHelpStarted")
		Return
	EndIf

	kStatus[f].pHelpStarted += i
	AssimilationInfoHelpStarted.SetValueInt(kStatus[f].pHelpStarted)
	AssimilationInfoHelpStartedTotal.Mod(1)
EndFunction

Function IncHelpFinished(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncHelpFinished")
		Return
	EndIf

	kStatus[f].pHelpFinished += i
	AssimilationInfoHelpFinished.SetValueInt(kStatus[f].pHelpFinished)
	AssimilationInfoHelpFinishedTotal.Mod(1)
EndFunction

Function IncHelpSuccess(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncHelpSuccess")
		Return
	EndIf

	kStatus[f].pHelpSuccess += i
	AssimilationInfoHelpSuccess.SetValueInt(kStatus[f].pHelpSuccess)
	AssimilationInfoHelpSuccessTotal.Mod(1)
EndFunction

Function IncHelpFailure(Int f, Int i = 1)
	If ASS_Util.InvalidFaction(f, "IncHelpFailure")
		Return
	EndIf

	kStatus[f].pHelpFailure += i
	AssimilationInfoHelpFailure.SetValueInt(kStatus[f].pHelpFailure)
	AssimilationInfoHelpFailureTotal.Mod(1)
EndFunction

; ======================================== REPUTATION

; Return Range: 0.0 to MaxRep
Float Function UpdateRepAssimilationRewind()
	Return UpdateRep("fRepLossRewind:Assimilation", true, true)
EndFunction

; Return Range: 0.0 to MaxRep
Float Function UpdateRepAssimilationFinish(Bool abKickout)
	If abKickout
		Return UpdateRep("fRepLossKickOut:Assimilation", true, true)
	Else
		Return UpdateRep("fRepGainPaidUp:Assimilation", false, true)
	EndIf
EndFunction

; Return Range: 0.0 to MaxRep
Float Function UpdateRepHelp(Bool abSuccess)
	If abSuccess
		Return UpdateRep("fRepGainHelpSuccess:Assimilation", false, true)
	Else
		Return UpdateRep("fRepLossHelpFailure:Assimilation", true, true)
	EndIf
EndFunction

; Return Range: 0.0 to MaxRep
Float Function UpdateRepSex(Bool abIsInFaction)
	If abIsInFaction
		Return UpdateRep("fRepGainFactionSex:Assimilation", false, true)
	Else
		Return UpdateRep("fRepLossNonFactionSex:Assimilation", true, true)
	EndIf
EndFunction

; Return Range: 0.0 to MaxRep
Float Function UpdateRepSupport(Bool abSupport = true)
	If abSupport
		Return UpdateRep("fRepGainSupport:Assimilation", false, true)
	Else
		Return UpdateRep("fRepLossSupport:Assimilation", true, true)
	EndIf
EndFunction

Function Killed(Actor akVictim, Actor akKiller, Bool abIsInFaction)
	String sVictimName = "None"
	If akVictim != None
		sVictimName = akVictim.GetDisplayName()
	EndIf

	String sKillerName = "None"
	If akKiller != None
		sKillerName = akKiller.GetDisplayName()
	EndIf

	If Assimilated()
		Int iFaction = GetAssimilatedFactionEnum()
		ASS_Util.Debug("Faction: Actor:" + sVictimName + " InFaction:" + abIsInFaction + " was killed by Killer:" + sKillerName + " while assimilated to Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ")")
		Float fNewRep
		If abIsInFaction
			IncRepFactionKilled(akKiller, iFaction)
			If akKiller != None && akKiller == PlayerRef
				fNewRep = UpdateRep("fRepLossPlayerKillAllyFriend:Assimilation", true, false)
			Else
				fNewRep = UpdateRep("fRepLossKillAllyFriend:Assimilation", true, false)
			EndIf
		Else
			IncRepNonFactionKilled(akKiller, iFaction)
			If akKiller != None && akKiller == PlayerRef
				fNewRep = UpdateRep("fRepGainPlayerKillEnemy:Assimilation", false, false)
				If OverseerQuest.IsRunning()
					ASS_Overseer.CheckNonFactionKilledPlayerGoal()
				EndIf
			Else
				fNewRep = UpdateRep("fRepGainKillEnemy:Assimilation", false, false)
			EndIf
		EndIf
		ASS_Assimilation.RepCombat(iFaction, abIsInFaction, fNewRep)
	Else
		ASS_Util.DetailedDebug("Faction: Actor:" + sVictimName + " InFaction:" + abIsInFaction + " was killed by Killer:" + sKillerName + " while not-assimilated")
		ASS_Assimilation.StopTimers()
	EndIf
EndFunction

; Return Range: 0.0 to MaxRep
Float Function GetRep(Int f)
	If ASS_Util.InvalidFaction(f, "GetRep")
		Return 0.0
	EndIf
	Return kStatus[f].pReputation
EndFunction

Function SetRep(Int f, Float afRep)
	If ASS_Util.InvalidFaction(f, "SetRep")
		Return
	EndIf
	kStatus[f].pReputation = afRep

	AssimilationInfoRepCurrent.SetValue(kStatus[f].pReputation)
EndFunction

Function ClearRep(Int f)
	SetRep(f, 0.0)
EndFunction

Bool Function IsMaxRep(Int f)
	Float fRepMax = ASS_Util.IntSetting("iRepMax:Assimilation") as Float
	Float fRepCurrent = GetRep(f) as Float
	Bool bAtMax = fRepCurrent >= fRepMax
	ASS_Util.DetailedDebug("Faction: Reputation AtMax:" + bAtMax + " Current:" + fRepCurrent + " Max:" + fRepMax)
	Return bAtMax
EndFunction

; Return Range: 0.0 to MaxRep
Float Function UpdateRep(String asSetting, Bool abDecrease, Bool abMessage = true)
	ASS_Util.DetailedDebug("Faction: Reputation Setting:" + asSetting + " Decrease:" + abDecrease + " Message:" + abMessage)
	Return UpdateRepValue(ASS_Util.FloatSetting(asSetting), abDecrease, abMessage)
EndFunction

; Return Range: 0.0 to MaxRep
Float Function UpdateRepValue(Float afValue, Bool abDecrease, Bool abMessage = true)
	If abDecrease
		afValue = afValue * -1.0
	EndIf

	Float fOldRep = 0.0
	Float fNewRep = 0.0

	If Assimilated()
		fOldRep = GetAssimilatedRep()

		; check already at min/max
		Float fRepMax = ASS_Util.IntSetting("iRepMax:Assimilation") as Float
		Float fRepBefore = GetAssimilatedRep()
		If fRepBefore > fRepMax
			SetAssimilatedRep(fRepMax)
			fRepBefore = fRepMax
		ElseIf fRepBefore < 0.0
			SetAssimilatedRep(0.0)
			fRepBefore = 0.0
		EndIf

		; make the change
		IncAssimilatedRep(afValue)

		; show messages also checking for min/max
		Float fRepAfter = GetAssimilatedRep()
		If fRepAfter > fRepMax
			SetAssimilatedRep(fRepMax)
			If fRepBefore != fRepMax
				ASS_Message.Show(12, fRepMax)
			EndIf
			fNewRep = fRepMax
		ElseIf fRepAfter < 0.0
			SetAssimilatedRep(0.0)
			If fRepBefore != 0.0
				ASS_Message.Show(11)
			EndIf
			fNewRep = 0.0
		Else
			If abMessage && fRepBefore != fRepAfter
				If abDecrease
					ASS_Message.Show(7, fRepAfter)
				Else
					ASS_Message.Show(8, fRepAfter)
				EndIf
			EndIf
			fNewRep = fRepAfter
		EndIf
	EndIf

	If fOldRep != fNewRep
		ASS_API.SRC(fOldRep, fNewRep)
	EndIf

	ASS_Util.Debug("Faction: Reputation Value:" + afValue + " Decrease:" + abDecrease + " Old:" + fOldRep + " New:" + fNewRep)

	Return fNewRep
EndFunction

Function SetAssimilatedRep(Float afRep)
	If Assimilated()
		Int f = GetAssimilatedFactionEnum()
		If ASS_Util.InvalidFaction(f, "SetAssimilatedRep")
			Return
		EndIf
		SetRep(f, afRep)
	EndIf
EndFunction

Function IncAssimilatedRep(Float afValue)
	If Assimilated()
		SetAssimilatedRep(GetAssimilatedRep() + afValue)
	EndIf
EndFunction

Function DecAssimilatedRep(Float afValue)
	If Assimilated()
		SetAssimilatedRep(GetAssimilatedRep() - afValue)
	EndIf
EndFunction

Function ResetAssimilatedRep()
	If Assimilated()
		SetAssimilatedRep(0.0)
	EndIf
EndFunction

Float Function GetMaxAssimilatedRep()
	Return ASS_Util.IntSetting("iRepMax:Assimilation") as Float
EndFunction

Function SetMaxAssimilatedRep()
	If Assimilated()
		SetAssimilatedRep(GetMaxAssimilatedRep())
	EndIf
EndFunction

; Return Range: 0.0 to MaxRep
Float Function GetAssimilatedRep()
	Float fRep = 0.0
	If Assimilated()
		Int f = GetAssimilatedFactionEnum()
		If ASS_Util.InvalidFaction(f, "GetAssimilatedRep")
			Return 0.0
		EndIf
		fRep = GetRep(f)
	EndIf
	Return fRep
EndFunction

; Return Range: 0.0 to 1.0
Float Function GetRepPercent(Int f)
	Float fRep = GetRep(f)
	Float fRepMax = ASS_Util.IntSetting("iRepMax:Assimilation") as Float
	If fRep > fRepMax
		fRep = fRepMax
	EndIf
	Return fRep / fRepMax
EndFunction

; Return Range: 0.0 to 1.0
Float Function GetCharismaPercent()
	Return PlayerRef.GetValue(Game.GetCharismaAV()) / 100.0
EndFunction

; Return Range: 0.0 to 1.0
Float Function GetAssimilatedRepPercent()
	Float fRep = 1.0
	If Assimilated()
		Int f = GetAssimilatedFactionEnum()
		If ASS_Util.InvalidFaction(f, "GetAssimilatedRepPercent")
			Return 0.0
		EndIf
		fRep = GetRepPercent(f) + GetCharismaPercent()
	EndIf
	Return Math.Min(1.0, Math.Max(0.0, fRep))
EndFunction

Int Function GetAssimilatedRepAmount(Int i)
	Return Math.Ceiling(GetAssimilatedRepPercent() * i)
EndFunction