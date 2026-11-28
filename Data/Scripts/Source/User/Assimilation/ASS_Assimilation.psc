Scriptname Assimilation:ASS_Assimilation extends Quest Conditional
	{Assimilation Quest}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
	Assimilation:ASS_Main Property ASS_Main Auto Const Mandatory
	Assimilation:ASS_Relocate Property ASS_Relocate Auto Const Mandatory
	Assimilation:ASS_Perk Property ASS_Perk Auto Const Mandatory
	Assimilation:ASS_FactionMembers Property ASS_FactionMembers Auto Const Mandatory
	Assimilation:ASS_NonFactionMembers Property ASS_NonFactionMembers Auto Const Mandatory
	Assimilation:ASS_AssimilationGift Property ASS_AssimilationGift Auto Const Mandatory
	Assimilation:ASS_AssimilationCompanion Property ASS_AssimilationCompanion Auto Const Mandatory
	Assimilation:ASS_PlayerBehavior Property ASS_PlayerBehavior Auto Const Mandatory
	Assimilation:ASS_Behavior Property ASS_Behavior Auto Const Mandatory
	Assimilation:ASS_Gift Property ASS_Gift Auto Const Mandatory
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
	Assimilation:ASS_Talk Property ASS_Talk Auto Const Mandatory
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
	Assimilation:ASS_Greeting Property ASS_Greeting Auto Const Mandatory
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
	Faction Property PlayerFaction Auto Const Mandatory
EndGroup

Group ModAssets
	Quest Property DismissCompanionsQuest Auto Const Mandatory
	Quest Property DismissDogmeatQuest Auto Const Mandatory
	Quest Property GiftQuest Auto Const Mandatory
	Quest Property DoneQuest Auto Const Mandatory
	Quest Property TheftQuest Auto Const Mandatory
	Quest Property BehaviorQuest Auto Const Mandatory
	Quest Property OverseerQuest Auto Const Mandatory

	Scene Property AssimilationForceGreetScene Auto Const Mandatory
	Keyword Property AssimilationPartner Auto Const Mandatory

	GlobalVariable Property AssimilationInfoFaction Auto Const Mandatory
	GlobalVariable Property AssimilationState Auto Const Mandatory
		{Assimilation Quest state since certain Stages are repeatable and avoids GetStage giving highest}
	GlobalVariable Property AssimilationPaybackCount Auto Const Mandatory
	GlobalVariable Property AssimilationPaybackNeeded Auto Const Mandatory

	ReferenceAlias Property Alias_AssimilatorRef Auto Const Mandatory
	ReferenceAlias Property Alias_PartnerRef Auto Const Mandatory
	RefCollectionAlias Property FactionMembersRef Auto Const Mandatory
	RefCollectionAlias Property NonFactionMembersRef Auto Const Mandatory

	FormList Property Assimilation_SearchKeywordList Auto Const Mandatory
		{array of keywords to search for faction/non-faction members}
	FormList Property Assimilation_ResetableZoneList Auto Const Mandatory
		{zones that have been marked as resetable}
	ActorValue Property AssimilationFaction Auto Const Mandatory
		{faction number that the player is assimilated into if zero or greater}

	Int Property StartingStage Auto Const Mandatory
		{quest starting stage}
	Int Property FinishedStage Auto Const Mandatory
		{quest finished stage}
	Int Property CompletedStage Auto Const Mandatory
		{quest was completed successfully}
	Int Property FailedStage Auto Const Mandatory
		{quest was failed}
	Int Property AssimilatedStage Auto Const Mandatory
		{quest assimilated stage}
	Int[] Property BusyStages Auto Const Mandatory
		{stages where quest is busy}

	Int Property TooFarDistance Auto Const Mandatory
		{the furthest distance where the actor is too far}
EndGroup

Group ConditionalVariables
	Bool Property TheftPasses Auto Conditional
		{ALIAS SET}
	Bool Property OverseerPasses Auto Conditional
		{ALIAS SET}
	Bool Property RomanceEnabled Auto Conditional
		{INIT SET}
	Bool Property SexAttributes Auto Conditional
		{INIT SET}
	Bool Property PlayerDesperate Auto Conditional
		{INIT SET}
	Bool Property PlayerSlut Auto Conditional
		{INIT SET}
	Bool Property Pregnant Auto Conditional
		{EVENT SET}
EndGroup

Struct AssimilationInfo
	Int pFaction
	Actor pActor
	Bool pInitial
	Bool pRelocate
	Bool pTheft
	Bool pOverseer
	Bool pDismiss
	Bool pReward
	Bool pCombat
	Bool pHelping
	Bool pSex
	Bool pRape
	Bool pHugging
	Bool pKissing
	Bool pPose
	Bool pProstitution
EndStruct

Struct FactionRelation
	Faction pFaction
		{the faction}
	Int pReaction
		{the faction reaction}
	Bool pExpelled
		{expelled from faction?}
	Bool pEnemy
		{is faction enemy?}
EndStruct

Int iAssimilationReminderTimerId = 1001002
Int iFillMemberAliasTimerId = 1001004

; loaded settings
Bool bClearedWorkshopLocationReset = false
Float fSearchRadius = 2048.0
Float fFillMemberAliasRefreshTime = -1.0

; set each assimilation for either initial or repeat
AssimilationInfo kAssimilationInfo = None

; set pre-assimlation with Faction.GetFactionReaction(Actor) -- used to call SetAlly and SetEnemy post-assimilation
FactionRelation[] kFactionRelations = None

AssimilationInfo Function CreateAssimilationInfo(Int aiFaction, Actor akActor, Bool abInitial, Bool abRelocate, Bool abTheft, Bool abOverseer, Bool abDismiss, Bool abReward, Bool abCombat, Bool abHelping, Bool abSex, Bool abRape, Bool abHugging, Bool abKissing, Bool abPose, Bool abProstitution)
	AssimilationInfo i = new AssimilationInfo
	i.pFaction = aiFaction
	i.pActor = akActor
	i.pInitial = abInitial
	i.pRelocate = abRelocate
	i.pTheft = abTheft
	i.pOverseer = abOverseer
	i.pDismiss = abDismiss
	i.pReward = abReward
	i.pCombat = abCombat
	i.pHelping = abHelping
	i.pSex = abSex
	i.pRape = abRape
	i.pHugging = abHugging
	i.pKissing = abKissing
	i.pPose = abPose
	i.pProstitution = abProstitution
	Return i
EndFunction

Function SetAssimilationInfo(AssimilationInfo i)
	kAssimilationInfo = i
	If i && i.pActor != None
		SetActorRef(i.pActor)
		i.pActor.EvaluatePackage(true)
	EndIf
EndFunction

AssimilationInfo Function GetAssimilationInfo()
	Return kAssimilationInfo
EndFunction

Bool bCleanup = false
Actor kSavedAssimilator

; ============================== REFERENCES

Actor Function GetSavedAssimilator()
	Return kSavedAssimilator
EndFunction

Function SetSavedAssimilator(Actor a)
	kSavedAssimilator = a
EndFunction

Actor Function GetAssimilator()
	Actor a = Alias_AssimilatorRef.GetActorRef()
	If !a
		a = GetSavedAssimilator()
	EndIf
	Return a
EndFunction

Actor Function SetAssimilator(Actor a)
	SetSavedAssimilator(a)
	If a
		Alias_AssimilatorRef.ForceRefTo(a)
		a.EvaluatePackage(true)
	EndIf
	Return a
EndFunction

Function ClearActorRef()
	SetAssimilator(None)
EndFunction

Actor Function SetActorRef(Actor a)
	Return SetAssimilator(a)
EndFunction

Actor Function GetActorRef()
	Return GetAssimilator()
EndFunction

Function EvaluateActorRef()
	Actor a = GetAssimilator()
	If a
		a.EvaluatePackage(true)
	EndIf
EndFunction

Bool Function IsValidActor()
	Actor a = GetAssimilator()
	If !a
		ASS_Util.DetailedDebug(GetName() + ": IsValidActor Actor is none")
		Return false
	EndIf
	ASS_Util.DetailedDebug(GetName() + ": Checking IsValid Actor" + a + " Dead:" + a.IsDead() + " Distance:" + a.GetDistance(PlayerRef) + " TooFarDistance:" + TooFarDistance)
	If a.IsDead() || a.GetDistance(PlayerRef) >= TooFarDistance
		Return false
	EndIf
	Return true
EndFunction

Function StopCombat()
	ASS_Util.StopCombat(GetAssimilator())
EndFunction

Function RemoveKeywords()
	ASS_Util.ActorKeyword(GetAssimilator(), AssimilationPartner, true)
EndFunction

; ============================== EVENTS

Event Assimilation:ASS_Greeting.OnForceGreetTimeout(Assimilation:ASS_Greeting akSender, Var[] akArgs)
	TimeoutCheck()
EndEvent

Function TimeoutCheck()
	Int s = GetStage()
	If s == StartingStage
		ASS_Util.Debug(GetName() + ": Assimilation timeout at Stage:" + s)
		ClearActorRef()
		CleanupDialog()
	EndIf
EndFunction

Function CombatCheck()
	If PlayerRef.IsInCombat()
		FillMemberAliases()
		StartFillMemberAliasesTimer()
	EndIf
EndFunction

Function EventCheck()
	RomanceEnabled = ASS_Util.BoolSetting("bSexEnable:Talk")
	SexAttributes = RomanceEnabled && ASS_Util.BoolSetting("bSexAttributes:Talk") && ASS_Deps.IsSexAttributesAvailable()
	PlayerDesperate = SexAttributes && ASS_Deps.IsDesperate(PlayerRef)
	PlayerSlut = SexAttributes && ASS_Deps.IsSlut(PlayerRef)
	Pregnant = ASS_Deps.IsPregnant(PlayerRef)
EndFunction

Event OnTimer(Int aiTimerId)
	If aiTimerId == iFillMemberAliasTimerId
		CombatCheck()
	EndIf
EndEvent

Event OnTimerGameTime(Int aiTimerId)
	If aiTimerId == iAssimilationReminderTimerId
		Int i = GetReminder()
		If i > 0
			ASS_Faction.ShowFactionReminderMessage(ASS_Faction.GetAssimilatedFactionEnum(), GetPaybackDiff())
			StartReminder(i)
		EndIf
	EndIf
EndEvent

Event OnQuestInit()
	ASS_Util.DetailedDebug(GetName() + ": Init")
	ReadSettings()
	RegisterForRemoteEvent(PlayerRef, "OnPlayerLoadGame")
	RegisterForRemoteEvent(PlayerRef, "OnCombatStateChanged")
	RegisterForRemoteEvent(PlayerRef, "OnLocationChange")
	RegisterForPlayerSleep()
	RegisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
	EventCheck()
EndEvent

Event OnQuestShutdown()
	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
	UnregisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
	UnregisterForPlayerSleep()
	UnregisterForRemoteEvent(PlayerRef, "OnLocationChange")
	UnregisterForRemoteEvent(PlayerRef, "OnCombatStateChanged")
	UnregisterForRemoteEvent(PlayerRef, "OnPlayerLoadGame")
	RemoveKeywords()
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

Event Actor.OnPlayerLoadGame(Actor akSender)
	ReadSettings()
	ClearMemberAliases()
	FillMemberAliases()
	ASS_AssimilationCompanion.CheckCompanions()
	StartReminder(GetReminder())
	EventCheck()
EndEvent

Function ReadSettings()
	bClearedWorkshopLocationReset = ASS_Util.BoolSetting("bClearedWorkshopLocationReset:Assimilation")
	fSearchRadius = ASS_Util.FloatSetting("fRepSearchRadius:Assimilation")
EndFunction

Function SettingChange(String id)
	If id == "bClearedWorkshopLocationReset:Assimilation" || id == "fRepSearchRadius:Assimilation"
		ReadSettings()
	ElseIf id == "iAssimilationReminder:Assimilation"
		StartReminder(GetReminder())
	EndIf
EndFunction

Event Actor.OnCombatStateChanged(Actor akSender, Actor akTarget, int aeCombatState)
	If aeCombatState == 0
		ASS_Util.DetailedDebug(GetName() + ": Leaving combat")
		CancelFillMemberAliasesTimer()
	Else
		ASS_Util.DetailedDebug(GetName() + ": Entering combat")
		FillMemberAliases()
		StartFillMemberAliasesTimer()
	EndIf
	EventCheck()
EndEvent

Event Actor.OnLocationChange(Actor akSender, Location akOldLoc, Location akNewLoc)
	ProhibitReset(akOldLoc)
	ProhibitReset(akNewLoc)
	FillMemberAliases()
	ASS_AssimilationCompanion.CheckCompanions()
	EventCheck()
EndEvent

Function ProhibitReset(Location akLoc)
	If akLoc == None
		Return
	EndIf
	EncounterZone z = akLoc.GetEncounterZone()
	If z != None && z.IsWorkshop() && !z.IsNeverResetable() &&  !bClearedWorkshopLocationReset && (akLoc.IsCleared() || akLoc.HasEverBeenCleared())
		ASS_Util.Debug(GetName() + ": Location:" + akLoc.GetName() + " Zone:" + z.GetName() + " set never resetable")
		z.SetNeverResetable(true)
		Assimilation_ResetableZoneList.AddForm(z)
	EndIf
EndFunction

Event OnPlayerSleepStop(Bool abInterrupted, ObjectReference akBed)
	FillMemberAliases()
	ASS_AssimilationCompanion.CheckCompanions()
	EventCheck()
EndEvent

; ============================= ASSIMILATION

Int Function GetAssimilatedFactionEnum()
	Return ASS_Faction.GetAssimilatedFactionEnum()
EndFunction

Int Function GetAssimilationState()
	Return AssimilationState.GetValue() as Int
EndFunction

Bool Function IsAssimilating()
	Return IsRunning() && GetAssimilationState() == StartingStage
EndFunction

Bool Function FinishingAssimilation()
	If !IsRunning()
		Return false
	EndIf
	Int iState = GetAssimilationState()
	If BusyStages.Find(iState) >= 0  ; assimilated or busy
		Return false
	EndIf
	CleanupDialog(iState)
	Return true
EndFunction

Function CleanupDialog(Int aiState = -1)
	If bCleanup
		Return
	EndIf
	If aiState < 0
		aiState = GetAssimilationState()
	EndIf
	If IsValidActor()
		Return
	Else
		ClearActorRef()
	EndIf
	bCleanup = true
	If aiState == StartingStage
		StopCombat()
		FailAllObjectives()
		SetActive(false)
		CompleteQuest()
		BehaviorQuest.Stop()
		Stop()
	ElseIf aiState == FinishedStage
		StopCombat()
		ApplyPayback(-1)
		SetObjectiveCompleted(30, false)
		SetStage(AssimilatedStage)
	EndIf
	bCleanup = false
EndFunction

Function Initial()
	Actor a = kAssimilationInfo.pActor
	Int iFaction = kAssimilationInfo.pFaction
	String f = "Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ") Actor:" + a
	If ASS_Util.InvalidFaction(iFaction, "Initial")
		ASS_Util.Log(GetName() + ": ERROR: Unable to start for invalid " + f)
		DoneQuest.Start()
		Return
	EndIf

	Faction kNewFaction = ASS_Faction.DetermineFaction(iFaction)
	If kNewFaction == None
		ASS_Util.Log(GetName() + ": ERROR: Unable to start for unsupported " + f)
		DoneQuest.Start()
		Return
	EndIf

	Int d = ASS_Util.IntSetting("iDifficulty:Assimilation")
	ASS_API.SIAB(iFaction, a, d)
	ASS_Util.Debug(GetName() + ": Entering " + f + " Difficulty:" + ASS_Enum.GetDifficultyName(d) + "(" + d + ")")
	DoneQuest.Stop()
	DismissCompanions()
	AddToFactions(iFaction)
	ASS_Faction.IncAssimilations(iFaction)
	StopCombat()
	StartTheft(a, iFaction, TheftPasses, true)
	StartOverseer(OverseerPasses)
	SaveFactionRelations(iFaction, d)
	ChangeFactionRelations(iFaction, d)
	Common()
	WaitForQuests()
	Relocate(kNewFaction, iFaction)
	ASS_Retribution.DismissHitSquad(iFaction)
	ASS_Perk.EnablePerk(iFaction)
	ASS_API.SIAE(iFaction, a)
EndFunction

Function DismissCompanions()
	If kAssimilationInfo.pDismiss
		If ASS_Util.BoolSetting("bDismissDogmeat:Assimilation")
			DismissDogmeatQuest.Start()
		EndIf
		If ASS_Util.BoolSetting("bDismissCompanions:Assimilation")
			DismissCompanionsQuest.Start()
		EndIf
	EndIf
EndFunction

Function StartTheft(Actor a, Int aiFaction, Bool abPass, Bool abInitial = false)
	If kAssimilationInfo.pTheft && abPass
		If !TheftQuest.IsRunning()
			TheftQuest.Start()
		Else
			ASS_Theft.StealRepeat(a, aiFaction, abInitial)
		EndIf
	EndIf
EndFunction

Function StartOverseer(Bool abPass)
	If kAssimilationInfo.pOverseer && abPass
		Collar()
		ASS_Overseer.InitOverseer()		
		OverseerQuest.Start()
	EndIf
EndFunction

Function RestartOverseer(Int aiStage = 200)
	OverseerQuest.SetStage(aiStage)
	WaitForOverseerStop()
	If !OverseerQuest.IsRunning()
		OverseerQuest.Start()
	Else
		ASS_Message.Show(192)
	EndIf
EndFunction

Function WaitForOverseerStop()
	Int i = 0
	While i < 600 && OverseerQuest.IsRunning()
		Utility.Wait(0.1)
		i += 1
	EndWhile
EndFunction

Function Collar()
	ASS_Overseer.SetCollarFlags(None, None, true)
EndFunction

Function WaitForQuests()
	Int n = ASS_Util.IntSetting("iRelocateDelay:Assimilation") * 10
	If n > 0
		Int i = 0
		While i < n && (ASS_Gift.IsGifting() || ASS_Theft.IsStealing())
			Utility.Wait(0.1)
			i += 1
		EndWhile
	EndIf
EndFunction

Function Relocate(Faction akFaction, Int f)
	If kAssimilationInfo.pRelocate
		ASS_Relocate.RelocatePlayer(akFaction, f)
	EndIf
EndFunction

Function Reward()
	If kAssimilationInfo.pReward && !ASS_AssimilationGift.RewardPlayer(kAssimilationInfo) && ASS_AssimilationCompanion.CheckCompanion(kAssimilationInfo)
		ASS_AssimilationCompanion.StartCompanion(kAssimilationInfo.pActor)
	EndIf
EndFunction

Function Restart()
	Common()
EndFunction

Function Common()
	InitializePayback()
	StartReminder(GetReminder())
	ClearMemberAliases()
	Reward()
EndFunction

Function Repeat()
	Actor a = kAssimilationInfo.pActor
	Int iFaction = kAssimilationInfo.pFaction
	String sName = ASS_Enum.GetFactionName(iFaction)
	If ASS_Util.InvalidFaction(iFaction, "Repeat")
		ASS_Util.Log(GetName() + ": ERROR: Unable to repeat for invalid Faction:" + sName + "(" + iFaction + ") Actor:" + a)
		Return
	EndIf

	ASS_API.SRAB(iFaction, a)

	Int iAssimilatedFaction = GetAssimilatedFactionEnum()
	String sAssimilatedName = ASS_Enum.GetFactionName(iAssimilatedFaction)
	If iAssimilatedFaction == iFaction
		SetActorRef(a)
		ASS_Util.Debug(GetName() + ": Repeat same Faction:" + sName + "(" + iFaction + ") Actor:" + a)
		ASS_Faction.IncRepeatSame(iAssimilatedFaction)
		Bool bRepPayback = RepRepeat(kAssimilationInfo, true)
		Bool bPayback = UpdatePayback(kAssimilationInfo)
		If bRepPayback || bPayback
			FinishAssimilationWithDelay(iAssimilatedFaction, sAssimilatedName)
		Else
			Reward()
		EndIf
	Else
		ASS_Util.Debug(GetName() + ": Repeat different Faction:" + sName + "(" + iFaction + ")" + " from current Faction:" + sAssimilatedName + "(" + iAssimilatedFaction + ") Actor:" + a)
		ASS_Faction.IncRepeatDifferent(iAssimilatedFaction)
		Bool bKickOut = ASS_Util.ChancePasses("iKickOutChance:Assimilation")
		Bool bRepPayback = RepRepeat(kAssimilationInfo, false)
		Bool bTheft = ASS_Util.TheftFactionChancePasses(iFaction, false)
		If bKickOut
			FinishAssimilationKickedOut(iAssimilatedFaction, sAssimilatedName, iFaction, sName)
		ElseIf bRepPayback
			FinishAssimilationWithDelay(iAssimilatedFaction, sAssimilatedName)
		Else
			StartTheft(a, iFaction, bTheft)
		EndIf
	EndIf

	ASS_API.SRAE(iFaction, a)
EndFunction

Function PreFinish()
	Actor a = GetAssimilator()
	Int iFaction = GetAssimilatedFactionEnum()
	ASS_API.SFAB(iFaction, a)
	ASS_Util.Debug(GetName() + ": Leaving Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ") Actor:" + a)
	StopCombat()
	StopTimers()
	ASS_Talk.StopAllHelpQuests()
	ASS_Talk.ClearAllDoctors()
	DismissDogmeatQuest.Stop()
	DismissCompanionsQuest.Stop()
	ASS_AssimilationCompanion.StopCompanions()
	ASS_Perk.DisablePerk(iFaction)
	ClearPayback()
	ClearActorRef()
EndFunction

Function Finish(Bool bPreFinish = true)
	Actor a = GetAssimilator()
	Int iFaction = GetAssimilatedFactionEnum()
	If bPreFinish
		PreFinish()
	Else
		ClearActorRef()
	EndIf
	ASS_Faction.ClearRep(iFaction)
	RestoreFactionRelations()
	RemoveFromFactions(iFaction)
	UnlockStolenGear()
	OverseerQuest.Stop()
	DoneQuest.Start()
	ASS_API.SFAE(iFaction, a)
EndFunction

Function UnlockStolenGear()
	If TheftQuest.IsRunning()
		ASS_Theft.UnlockStolenGear(PlayerRef)
	EndIf
EndFunction

Function StopTimers()
	ASS_Util.DetailedDebug(GetName() + ": Stopping timers")
	CancelTimerGameTime(iAssimilationReminderTimerId)
	CancelFillMemberAliasesTimer()
	ClearMemberAliases()
EndFunction

Int Function GetReminder()
	Return Math.Max(0, ASS_Util.IntSetting("iAssimilationReminder:Assimilation")) as Int
EndFunction

Function StartReminder(Int i)
	CancelTimerGameTime(iAssimilationReminderTimerId)
	If i > 0
		StartTimerGameTime(i, iAssimilationReminderTimerId)
	EndIf
EndFunction

Function PacificationWait()
	Float f = ASS_Util.IntSetting("iPacification:Assimilation") as Float
	ASS_Message.Show(4, f)
	Utility.Wait(f)
EndFunction

Function FinishAssimilationWithDelay(Int aiFaction, String asName)
	If GetStage() < FinishedStage
		ASS_Util.Debug(GetName() + ": Leaving with delay Faction:" + asName + "(" + aiFaction + ")")
		SetStage(FinishedStage)
	EndIf
EndFunction

Function FinishAssimilationImmediately()
	If IsRunning() && !FinishingAssimilation()
		SetStage(CompletedStage)
	EndIf
EndFunction

Function FinishAssimilationKickedOut(Int aiAssimilatedFaction, String asAssimilatedName, Int aiFaction, String asName)
	ASS_Util.Debug(GetName() + ": Kicked from Faction:" + asAssimilatedName + "(" + aiAssimilatedFaction + ")" + " by Faction:" + asName + "(" + aiFaction + ")")
	ASS_Faction.IncKickouts(aiFaction)
	ASS_Message.Show(127)
	SetStage(FailedStage)
EndFunction

; ============================== RELATIONS

FactionRelation Function NewFactionRelation(Faction aFaction, Int aReaction, Bool aEnemy, Bool aExpelled)
	FactionRelation relation = new FactionRelation
	relation.pFaction = aFaction
	relation.pReaction = aReaction
	relation.pEnemy = aEnemy
	relation.pExpelled = aExpelled
	Return relation
EndFunction

Bool Function SaveFactionRelations(Int aiFaction, Int aiDifficulty = 0)
	String s = GetName() + ": Relations: "
	If kFactionRelations != None
		ASS_Util.Log(s + "ERROR: Faction relations already saved")
		Return false
	EndIf

	If ASS_Util.InvalidFaction(aiFaction)
		ASS_Util.Log(s + "ERROR: save faction relations invalid Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")")
		Return false
	EndIf

	FormList kEnemies
	If aiDifficulty > 0
		kEnemies = ASS_Faction.GetFactionEnemiesHard(aiFaction)
	Else
		kEnemies = ASS_Faction.GetFactionEnemies(aiFaction)
	EndIf
	If kEnemies == None
		ASS_Util.Log(s + "ERROR: No faction relations to save")
		Return false
	EndIf

	Int i = 0
	Int n = kEnemies.GetSize()
	Int b = Math.Max(10, n / 10) as Int
	kFactionRelations = new FactionRelation[n]
	ASS_Util.Debug(s + "Saving " + n + " faction relations")
	While i < n
		Faction f = kEnemies.GetAt(i) as Faction
		Int reaction = f.GetFactionReaction(PlayerRef)
		Bool enemy = f.IsPlayerEnemy()
		Bool expelled = f.IsPlayerExpelled()
		kFactionRelations[i] = NewFactionRelation(f, reaction, enemy, expelled)
		ASS_Util.DetailedDebug(s + "Save #" + (i+1) + " " + f + " Name:" + f.GetName() + " Reaction:" + ASS_Util.GetFactionReactionString(reaction) + " Enemy:" + ASS_Util.GetShortBool(enemy) + " Expelled:" + ASS_Util.GetShortBool(expelled))
		ASS_Message.Progress(210, i+1, n)
		If i > 0 && (i % b) == 0
			Utility.Wait(0.0)
		EndIf
		i += 1
	EndWhile

	Return true
EndFunction

Bool Function ChangeFactionRelations(Int aiFaction, Int aiDifficulty = 0)
	String s = GetName() + ": Relations: "
	If ASS_Util.InvalidFaction(aiFaction)
		ASS_Util.Log(s + "ERROR: change faction relations invalid Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")")
		Return false
	EndIf

	FormList kEnemies
	If aiDifficulty > 0
		kEnemies = ASS_Faction.GetFactionEnemiesHard(aiFaction)
	Else
		kEnemies = ASS_Faction.GetFactionEnemies(aiFaction)
	EndIf
	If kEnemies == None
		ASS_Util.Log(s + "ERROR: No faction enemies to change")
		Return false
	EndIf

	Int i = 0
	Int n = kEnemies.GetSize()
	Int b = Math.Max(10, n / 10) as Int
	ASS_Util.Debug(s + "Changing " + n + " faction relations")
	While i < n
		Faction f = kEnemies.GetAt(i) as Faction

		PlayerFaction.SetEnemy(f, false, false)
		f.SetEnemy(PlayerFaction, false, false)
		f.SetPlayerEnemy(true)
		f.SetPlayerExpelled(true)
		; not doing attackonsight here as it is pretty aggressive

		Int reaction = f.GetFactionReaction(PlayerRef)
		Bool enemy = f.IsPlayerEnemy()
		Bool expelled = f.IsPlayerExpelled()

		ASS_Util.DetailedDebug(s + "Change #" + (i+1) + " " + f + " Name:" + f.GetName() + " Reaction:" + ASS_Util.GetFactionReactionString(reaction) + " Enemy:" + ASS_Util.GetShortBool(enemy) + " Expelled:" + ASS_Util.GetShortBool(expelled))
		ASS_Message.Progress(211, i+1, n)
		If i > 0 && (i % b) == 0
			Utility.Wait(0.0)
		EndIf
		i += 1
	EndWhile

	Return true
EndFunction

Bool Function RestoreFactionRelations()
	String s = GetName() + ": Relations: "
	If kFactionRelations == None
		ASS_Util.Log(s + "ERROR: No faction relations to restore")
		Return false
	EndIf

	Int i = 0
	Int n = kFactionRelations.Length
	Int b = Math.Max(10, n / 10) as Int
	ASS_Util.Debug(s + "Restoring " + n + " faction relations")
	While i < n
		FactionRelation relation = kFactionRelations[i]
		Faction f = relation.pFaction

		Int reaction = f.GetFactionReaction(PlayerRef)
		Bool enemy = f.IsPlayerEnemy()
		Bool expelled = f.IsPlayerExpelled()

		If (relation.pReaction == 0) && (reaction == 1)  ; saved Neutral and current Enemy
			PlayerFaction.SetEnemy(f, true, true)
			f.SetEnemy(PlayerFaction, true, true)
		ElseIf (relation.pReaction == 1)  ; saved Enemy and current anything (could not get worse!)
			PlayerFaction.SetEnemy(f, false, false)
			f.SetEnemy(PlayerFaction, false, false)
		ElseIf relation.pReaction == 2 && (reaction == 0 || reaction == 1)  ; saved Ally and current Neutral or Enemy
			PlayerFaction.SetAlly(f, false, false)
			f.SetAlly(PlayerFaction, false, false)
		ElseIf relation.pReaction == 3 && (reaction == 0 || reaction == 1 || reaction == 2)  ; saved Friend and current Neutral, Enemy or Ally
			PlayerFaction.SetAlly(f, true, true)
			f.SetAlly(PlayerFaction, true, true)
		EndIf
		If enemy
			f.SetPlayerEnemy(relation.pEnemy)
		EndIf
		If expelled
			f.SetPlayerExpelled(relation.pExpelled)
		EndIf

		reaction = f.GetFactionReaction(PlayerRef)
		enemy = f.IsPlayerEnemy()
		expelled = f.IsPlayerExpelled()

		ASS_Util.DetailedDebug(s + "Restore #" + (i+1) + " " + f + " Name:" + f.GetName() + " Reaction:" + ASS_Util.GetFactionReactionString(reaction) + " Enemy:" + ASS_Util.GetShortBool(enemy) + " Expelled:" + ASS_Util.GetShortBool(expelled))
		ASS_Message.Progress(212, i+1, n)
		If i > 0 && (i % b) == 0
			Utility.Wait(0.0)
		EndIf
		i += 1
	EndWhile
	kFactionRelations = None

	Return true
EndFunction

Bool Function RemoveFromFactions(Int aiFaction)
	AssimilationInfoFaction.SetValue(0.0)
	Return ChangeFactions(aiFaction, true)
EndFunction

Bool Function AddToFactions(Int aiFaction)
	AssimilationInfoFaction.SetValue(aiFaction)
	Return ChangeFactions(aiFaction, false)
EndFunction

Bool Function ChangeFactions(Int aiFaction, Bool abLeave)
	String m = "Add"
	If abLeave
		m = "Remove"
	EndIf
	String s = GetName() + ": Relations: "
	String sf = "Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")"

	If ASS_Util.InvalidFaction(aiFaction)
		ASS_Util.Log(s + "ERROR: Unable to " + m + " factions for invalid " + sf)
		Return false
	EndIf

	FormList kFriends = ASS_Faction.GetFactionFriends(aiFaction)
	If kFriends == None
		ASS_Util.Log(s + "ERROR: No faction friends to " + m)
		Return false
	EndIf

	ASS_Util.Debug(s + m + " " + kFriends.GetSize() + " factions for " + sf)
	Int n = kFriends.GetSize()
	Int i = 0
	While i < n
		Faction f = kFriends.GetAt(i) as Faction
		ASS_Util.DetailedDebug(s + m + " #" + (i+1) + " " + f + " Name:" + f.GetName())
		If abLeave
			PlayerRef.RemoveFromFaction(f)
		Else
			PlayerRef.AddToFaction(f)
		EndIf
		i += 1
	EndWhile

	If abLeave
		ASS_Faction.ShowFactionAssimilationMessage(aiFaction, true)
		PlayerRef.SetValue(AssimilationFaction, -1.0)
	Else
		ASS_Faction.ShowFactionAssimilationMessage(aiFaction, false)
		PlayerRef.SetValue(AssimilationFaction, aiFaction as Float)
		ASS_Message.Show(1)
	EndIf

	Return true
EndFunction

; ============================== PAYBACK

Int Function GetPaybackCount()
	Return AssimilationPaybackCount.GetValue() as Int
EndFunction

Function SetPaybackCount(Int c, Bool abObjective = false)
	AssimilationPaybackCount.SetValueInt(c)
	UpdateCurrentInstanceGlobal(AssimilationPaybackCount)
	If abObjective
		SetObjectiveDisplayed(20, true, true)
	EndIf
EndFunction

Int Function GetPaybackNeeded()
	Return AssimilationPaybackNeeded.GetValue() as Int
EndFunction

Function SetPaybackNeeded(Int n)
	AssimilationPaybackNeeded.SetValueInt(n)
	UpdateCurrentInstanceGlobal(AssimilationPaybackNeeded)
EndFunction

Int Function GetPaybackDiff()
	Int c = GetPaybackCount()
	Int n = GetPaybackNeeded()
	Int d = n - c
	ASS_Util.Debug(GetName() + ": Payback Needed:" + n + " Count:" + c + " Diff:" + d)
	Return d
EndFunction

Function ClearPayback()
	ASS_Util.Debug(GetName() + ": Payback Clearing")
	SetPaybackCount(0)
	SetPaybackNeeded(0)
EndFunction

Function InitializePayback()
	Int n = Utility.RandomInt(ASS_Util.IntSetting("iPaybackMin:Assimilation"), ASS_Util.IntSetting("iPaybackMax:Assimilation"))
	ASS_Util.Debug(GetName() + ": Payback: Initializing to " + n)
	SetPaybackCount(0)
	SetPaybackNeeded(n)
EndFunction

Function RewindPayback()
	SetPaybackCount(0, true)
	ASS_Faction.UpdateRepAssimilationRewind()
	ASS_Faction.IncRewinds(GetAssimilatedFactionEnum())
	Int d = GetPaybackDiff()
	ASS_Message.Show(196, d as Float)
EndFunction

Bool Function UpdatePayback(AssimilationInfo info)
	String s = GetName() + ": Payback "
	String t = " chance failed"
	String x = ":Assimilation"
	String p = "iPayback"

	If FinishingAssimilation()
		ASS_Util.Debug(s + "Assimilation is finishing")
		Return false
	ElseIf info.pSex && (info.pPose || (info.pRape && !ASS_Util.ChancePasses(p + "Rape" + x)) || (info.pHugging && !ASS_Util.ChancePasses(p + "Hug" + x)) || (info.pKissing && !ASS_Util.ChancePasses(p + "Kiss" + x)) || (info.pProstitution && !ASS_Util.ChancePasses(p + "Prostitution" + x)) || !ASS_Util.ChancePasses(p + "Sex" + x))
		ASS_Util.Debug(s + "Sex" + t)
		Return false
	ElseIf info.pHelping && !ASS_Util.ChancePasses(p + "Help" + x)
		ASS_Util.Debug(s + "Help" + t)
		Return false
	ElseIf info.pCombat && !ASS_Util.ChancePasses(p + "Combat" + x)
		ASS_Util.Debug(s + "Combat" + t)
		Return false
	EndIf

	Return ApplyPayback()
EndFunction

Bool Function ApplyPayback(Int x = 1)
	Int d1 = GetPaybackDiff()
	Int c = GetPaybackCount()
	Int n = GetPaybackNeeded()
	c = Math.Max(0, Math.Min(n, c + x)) as Int
	SetPaybackCount(c, true)
	Int d2 = GetPaybackDiff()
	If d1 != d2
		ASS_API.SPC(d1, d2)
	EndIf

	If ASS_Util.IntSetting("bPaybackMessage:Assimilation")
		If d2 <= 0
			ASS_Message.Show(128)
		ElseIf d2 == 1
			ASS_Message.Show(5)
		Else
			ASS_Message.Show(6, d2 as Float)
		EndIf
	EndIf

	Return d2 <= 0
EndFunction

; ============================== REPUTATION

Function RepCombat(Bool abIsInFaction, Float afNewRep)
	If abIsInFaction
		ASS_Message.Show(9, afNewRep)
	Else
		ASS_Message.Show(10, afNewRep)
	EndIf
EndFunction

Bool Function RepRepeat(AssimilationInfo info, Bool abIsInFaction)
	If info.pSex
		ASS_Faction.UpdateRepSex(abIsInFaction, false)
	EndIf
	Return ASS_Faction.CheckAssimilationCompletion(false)
EndFunction

Bool Function RepFinish(Bool abKickout)
	ASS_Faction.UpdateRepAssimilationFinish(abKickout)
	Return true
EndFunction

Function FillMemberAliases()
	String s = GetName()

	If ASS_Util.CheckDebug(FinishingAssimilation(), s + ": Skip fill member aliases as assimilation processing.")
		Return
	EndIf

	fSearchRadius = Math.Max(0, fSearchRadius)

	If NonFactionMembersRef.GetCount() >= 127
		NonFactionMembersRef.RemoveAll()
	EndIf
	If FactionMembersRef.GetCount() >= 127
		FactionMembersRef.RemoveAll()
	EndIf

	Int iFaction = GetAssimilatedFactionEnum()
	Int n = Assimilation_SearchKeywordList.GetSize()
	Int i = 0
	While i < n
		ObjectReference[] kActors = PlayerRef.FindAllReferencesWithKeyword(Assimilation_SearchKeywordList.GetAt(i), fSearchRadius)
		Int iPlayerIndex = kActors.Find(PlayerRef as Actor)
		If iPlayerIndex >= 0
			kActors.Remove(iPlayerIndex)
		EndIf
		Int j = 0
		While j < kActors.Length
			Actor a = kActors[j] as Actor
			If a != None
				If iFaction != ASS_Util.DetermineFaction(a)
					If NonFactionMembersRef.Find(a) < 0
						NonFactionMembersRef.AddRef(a)
						ASS_Util.Debug(s + ": Added non-faction member #" + NonFactionMembersRef.GetCount() + " DisplayName:" + a.GetDisplayName())
					EndIf
				Else
					If FactionMembersRef.Find(a) < 0
						FactionMembersRef.AddRef(a)
						ASS_Util.Debug(s + ": Added faction member #" + FactionMembersRef.GetCount() + " DisplayName:" + a.GetDisplayName())
					EndIf
				EndIf
			EndIf
			j += 1
		EndWhile
		i += 1
	EndWhile

	ASS_FactionMembers.RegisterForDeath()
	ASS_NonFactionMembers.RegisterForDeath()
EndFunction

Function ClearMemberAliases()
	fFillMemberAliasRefreshTime = -1.0
	ASS_FactionMembers.UnregisterForDeath()
	ASS_NonFactionMembers.UnregisterForDeath()
	NonFactionMembersRef.RemoveAll()
	FactionMembersRef.RemoveAll()
EndFunction

Function StartFillMemberAliasesTimer()
	If fFillMemberAliasRefreshTime < 0.0
		fFillMemberAliasRefreshTime = ASS_Util.FloatSetting("fRepSearchRefreshTime:Assimilation")
	EndIf
	If fFillMemberAliasRefreshTime > 0.0
		StartTimer(fFillMemberAliasRefreshTime, iFillMemberAliasTimerId)
	Else
		ClearMemberAliases()
		CancelFillMemberAliasesTimer()
	EndIf
EndFunction

Function CancelFillMemberAliasesTimer()
	fFillMemberAliasRefreshTime = -1.0
	CancelTimer(iFillMemberAliasTimerId)
EndFunction

Function HarrassPlayer(Int aiType, Actor akActor)
	ASS_Retribution.HarrassPlayer(aiType, akActor)
EndFunction