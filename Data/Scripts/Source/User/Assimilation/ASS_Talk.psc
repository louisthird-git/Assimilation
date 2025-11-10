Scriptname Assimilation:ASS_Talk extends Quest Conditional
	{Talking to another NPC Quest}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
	Assimilation:ASS_Main Property ASS_Main Auto Const Mandatory
	Assimilation:ASS_Gift Property ASS_Gift Auto Const Mandatory
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
	Assimilation:ASS_AssimilationCompanion Property ASS_AssimilationCompanion Auto Const Mandatory
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
	Assimilation:ASS_Greeting Property ASS_Greeting Auto Const Mandatory
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{player}
	GlobalVariable Property GameDaysPassed Auto Const Mandatory
		{number of game days passed as Float}
	Faction Property DialogueDoctorsFaction Auto Const Mandatory
		{doctors faction}
	Faction Property WorkshopVendorFactionClinic Auto Const Mandatory
		{doctors vendors faction - DEPRECATED}
	Quest Property DialogueGenericDoctors Auto Const Mandatory
		{base game doctors quest}
	ReferenceAlias Property Doctor Auto Const Mandatory
		{reference alias from the base game doctors quest}
EndGroup

Group ModAssets
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
	ReferenceAlias Property Alias_Partner2nd Auto Const Mandatory
	ReferenceAlias Property Alias_Partner3rd Auto Const Mandatory
	ReferenceAlias Property Alias_Partner4th Auto Const Mandatory
	ReferenceAlias Property Alias_Partner5th Auto Const Mandatory
	ReferenceAlias Property Alias_Partner6th Auto Const Mandatory
	ReferenceAlias Property Alias_Partner7th Auto Const Mandatory
	ReferenceAlias Property Alias_Partner8th Auto Const Mandatory
	ReferenceAlias Property Alias_Partner9th Auto Const Mandatory
	ReferenceAlias Property Alias_Partner10th Auto Const Mandatory

	; assimilation features allowed
	GlobalVariable Property AssimilationRelocate Auto Const Mandatory
	GlobalVariable Property AssimilationTheft Auto Const Mandatory
	GlobalVariable Property AssimilationOverseer Auto Const Mandatory
	GlobalVariable Property AssimilationDismiss Auto Const Mandatory
	GlobalVariable Property AssimilationReward Auto Const Mandatory

	Faction Property AssimilationDoctorVendorFaction Auto Const Mandatory
		{Assimilation doctor vendor faction}
	RefCollectionAlias Property LocalBosses Auto Const Mandatory
		{bosses at the current local location}
	RefCollectionAlias Property Doctors Auto Const Mandatory
		{actors assigned the DialogueDoctorsFaction}
	ActorValue Property AssimilationTalkUnlockGameDays Auto Const Mandatory
		{game days when the actor can be talked to again}
	Keyword Property AssimilationPartner Auto Const Mandatory
		{partner for the player}
	Keyword Property AssimilationSex Auto Const Mandatory
		{player asking for sex}
	Keyword Property AssimilationHelp Auto Const Mandatory
		{player asking to help}
	Keyword Property AssimilationProstitution Auto Const Mandatory
		{player asking for prostitution}
	Keyword Property AssimilationChat Auto Const
		{player gain reputation if chatting with the partner}
	Keyword Property AssimilationTalk Auto Const
		{partner forced to talk}
	Keyword Property AssimilationCompanion Auto Const
		{companion keyword}

	Quest Property HelpDefaultQuest Auto Const Mandatory
	Quest Property AssimilationQuest Auto Const Mandatory
	Quest Property TheftQuest Auto Const Mandatory
	Quest Property OverseerQuest Auto Const Mandatory

	ActorValue Property AssimilationInfoChatCountAV Auto Const Mandatory
		{times this actor has chatted or the total number of times the player has chatted}
	ActorValue Property AssimilationInfoHelpSuccessAV Auto Const Mandatory
		{times the player has succeeded help}
	ActorValue Property AssimilationInfoHelpFailureAV Auto Const Mandatory
		{times the player has failed help}
	ActorValue Property AssimilationInfoHelpFinishedAV Auto Const Mandatory
		{times the player has finished help}
	ActorValue Property AssimilationInfoHelpStartedAV Auto Const Mandatory
		{times the player has started help}

	Int[] Property StuckStages Auto Const Mandatory
		{stages where the quest is stuck}
	Int Property TooFarDistance Auto Const Mandatory
		{Distance where it is too far to talk}

	Int Property LockedMin Auto Const Mandatory
		{min time for talking being locked allowed}
	Int Property LockedMax Auto Const Mandatory
		{max time for talking being locked allowed}

	Int Property MinActors Auto Const Mandatory
		{min number of actors}
	Int Property MaxActors Auto Const Mandatory
		{max number of actors}

	Int Property SexDurationMin Auto Const Mandatory
		{min duration for sex allowed}
	Int Property SexDurationMax Auto Const Mandatory
		{max duration for sex allowed}

	Int Property FurnitureRadiusMin Auto Const Mandatory
		{min search radius for furniture during sex allowed}
	Int Property FurnitureRadiusMax Auto Const Mandatory
		{max search radius for furiture during sex allowed}

	Int Property HelpWaitCount Auto Const Mandatory
		{wait count for Help Quests to start}
	Float Property HelpWaitTime Auto Const Mandatory
		{amount of time each count to wait for Help Quests to start}

	Int Property GiftWaitCount Auto Const Mandatory
		{wait count for Gifts to be given}
	Float Property GiftWaitTime Auto Const Mandatory
		{amount of time each count to wait for Gifts to be given}
EndGroup

Group ConditionalVariables
	Int Property PartnerCount Auto Conditional
		{DO NOT SET IN INIT AS ALIASES SET THIS: The count of partners available}

	Bool Property RomanceEnabled Auto Conditional
		{SET IN INIT}
	Bool Property DoctorAllowed Auto Conditional
		{SET IN INIT}
	Bool Property CompanionAllowed Auto Conditional
		{SET IN INIT}
	Bool Property PlayerDesperate Auto Conditional
		{SET IN INIT}
	Bool Property PlayerSlut Auto Conditional
		{SET IN INIT}
	Bool Property SexAttributes Auto Conditional
		{SET IN INIT}

	Bool Property StartingHug Auto Conditional
	Bool Property StartingKiss Auto Conditional
	Bool Property StartingPlease Auto Conditional
	Bool Property StartingSex Auto Conditional
	Bool Property StartingThreesome Auto Conditional
	Bool Property StartingMultiple Auto Conditional
	Bool Property StartingProstitution Auto Conditional
	Bool Property StartingMasturbation Auto Conditional

	Int Property ProstitutionDiscount Auto Conditional
		{The control for the negotiated discount on prostitution}
	Float Property DiscountMultiplier Auto Conditional
		{The prostitution discount multiplier}

	Bool Property StartChat Auto Conditional
	Bool Property StartRomance Auto Conditional
	Bool Property StartHelping Auto Conditional
	Bool Property StartSupplies Auto Conditional

	Bool Property StartingHelp Auto Conditional
	Bool Property StartedHelp Auto Conditional
	Int Property HelpQuestPicked Auto Conditional
		{help quest picked or -1 if none matched}

	Bool Property StartRepay Auto Conditional
		{Start a repay scenario via Help or Romance or Other}
	Bool Property Gifting Auto Conditional
		{Getting gift}
EndGroup

Struct HelpQuest
	String pName
		{the name of the help quest}
	Int pFormId
		{DECIMAL format of the quest FormID}
	String pFilename
		{plugin filename containing the quest}
	Int pType
		{desired quest type 0=any, 1=fetch, 2=deliver, 3=eliminate}
	Int pSex
		{required player sex 0=male, 1=female, 2=both}
	Int pLevel
		{minimum required player level 0=any}
	Float pRep
		{minimum required player reputation percent 0=any, 0.0-100.0%}
	String pPlugins
		{comma separated list of plugins required to start the help quest ""=no plugin requirements}
	Bool pRomance
		{if true then romance must be enabled}
EndStruct

Group HelpQuestStaticGroup
	HelpQuest[] Property kHelpQuests Auto Const Mandatory
	Int[] Property kMatches Auto Mandatory
	Int[] Property kOther Auto Const Mandatory
	Int[] Property kRaider Auto Const Mandatory
	Int[] Property kGunner Auto Const Mandatory
	Int[] Property kChildrenOfAtom Auto Const Mandatory
	Int[] Property kTriggermen Auto Const Mandatory
	Int[] Property kForged Auto Const Mandatory
	Int[] Property kRailroad Auto Const Mandatory
	Int[] Property kBrotherhoodOfSteel Auto Const Mandatory
	Int[] Property kInstitute Auto Const Mandatory
	Int[] Property kMinutemen Auto Const Mandatory
	Int[] Property kHuman Auto Const Mandatory
	Int[] Property kGhoul Auto Const Mandatory
	Int[] Property kFeralGhoul Auto Const Mandatory
	Int[] Property kMutant Auto Const Mandatory
	Int[] Property kSynth Auto Const Mandatory
	Int[] Property kRobot Auto Const Mandatory
	Int[] Property kAnimal Auto Const Mandatory
	Int[] Property kAlien Auto Const Mandatory
	Int[] Property kBug Auto Const Mandatory
	Int[] Property kSea Auto Const Mandatory
	Int[] Property kRustDevil Auto Const Mandatory
	Int[] Property kTrapper Auto Const Mandatory
	Int[] Property kOperator Auto Const Mandatory
	Int[] Property kPack Auto Const Mandatory
	Int[] Property kDisciple Auto Const Mandatory
	Int[] Property kHubologist Auto Const Mandatory
	Int[] Property kAtomCat Auto Const Mandatory
EndGroup

Struct HelpQuestData
	Float pUnlockGameDays
		{the game days when the quest can be run again}
EndStruct

Group HelpQuestDynamicGroup
	HelpQuestData[] Property kHelpQuestInfo Auto
EndGroup

Actor kSavedPartner = None
Int iCapsNeeded = 0
Quest kHelpQuest = None

; ========================================

Int[] Function GetIndex(Int f)
	Int[] h
	If f == 0
		h = kOther
	ElseIf f == 1
		h = kRaider
	ElseIf f == 2
		h = kGunner
	ElseIf f == 3
		h = kChildrenOfAtom
	ElseIf f == 4
		h = kTriggermen
	ElseIf f == 5
		h = kForged
	ElseIf f == 6
		h = kRailroad
	ElseIf f == 7
		h = kBrotherhoodOfSteel
	ElseIf f == 8
		h = kInstitute
	ElseIf f == 9
		h = kMinutemen
	ElseIf f == 10
		h = kHuman
	ElseIf f == 11
		h = kGhoul
	ElseIf f == 12
		h = kFeralGhoul
	ElseIf f == 13
		h = kMutant
	ElseIf f == 14
		h = kSynth
	ElseIf f == 15
		h = kRobot
	ElseIf f == 16
		h = kAnimal
	ElseIf f == 17
		h = kAlien
	ElseIf f == 18
		h = kBug
	ElseIf f == 19
		h = kSea
	ElseIf f == 20
		h = kRustDevil
	ElseIf f == 21
		h = kTrapper
	ElseIf f == 22
		h = kOperator
	ElseIf f == 23
		h = kPack
	ElseIf f == 24
		h = kDisciple
	ElseIf f == 25
		h = kHubologist
	ElseIf f == 26
		h = kAtomCat
	EndIf
	Return h
EndFunction

; ======================================== REFERENCES

Actor Function GetSavedPartner()
	Return kSavedPartner
EndFunction

Function SetSavedPartner(Actor a)
	kSavedPartner = a
EndFunction

Actor Function GetPartner()
	Actor a = Alias_Partner.GetActorRef()
	If a == None
		a = GetSavedPartner()
	EndIf
	Return a
EndFunction

Function EvaluatePartnerPackage()
	Actor a = GetPartner()
	If a
		a.EvaluatePackage(true)
	EndIf
EndFunction

; ======================================== EVENTS

Event Assimilation:ASS_Greeting.OnForceGreetTimeout(Assimilation:ASS_Greeting akSender, Var[] akArgs)
	StopOnStuckDialogue()
EndEvent

Event OnQuestInit()
	ASS_Util.DetailedDebug(GetName() + ": Init")

	ResetSpeechChallenges()

	RegisterForRemoteEvent(PlayerRef, "OnLocationChange")
	RegisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")

	Actor a = GetPartner()
	If a != None
		CompanionAllowed = ASS_AssimilationCompanion.CheckCompanion(ASS_Assimilation.CreateAssimilationInfo(ASS_Util.DetermineFaction(a), a, false, false, false, false, false, false, false, false, true, false, false, false, false, false))
	Else
		CompanionAllowed = false
	EndIf

	DoctorAllowed = IsNewDoctorAllowed()

	RomanceEnabled = ASS_Util.BoolSetting("bSexEnable:Talk")
	SexAttributes = RomanceEnabled && ASS_Util.BoolSetting("bSexAttributes:Talk") && ASS_Deps.IsSexAttributesAvailable()
	PlayerDesperate = SexAttributes && ASS_Deps.IsDesperate(PlayerRef)
	PlayerSlut = SexAttributes && ASS_Deps.IsSlut(PlayerRef)

	StartRepay = false
	iCapsNeeded = 0

	StartedHelp = false
	HelpQuestPicked = -1

	Gifting = false

	If PlayerDesperate && (DoctorAllowed || a.IsInFaction(DialogueDoctorsFaction)) ; no dialogue options available
		IncreaseLockedGameDays()
		ASS_Message.Show(158)
		Stop()
	EndIf
EndEvent

Event OnQuestShutdown()
	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
	UnregisterForRemoteEvent(PlayerRef, "OnLocationChange")
	UnregisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

Event Actor.OnLocationChange(Actor akSender, Location akOldLoc, Location akNewLoc)
	TooFar()
EndEvent

Function RefreshOnInit()
	InitMatch()
	TooFar()
EndFunction

Function RefreshOnLoad()
	InitMatch()
	TooFar()
EndFunction

Function InitMatch()
	If kMatches == None
		kMatches = new Int[kHelpQuests.Length]
		Int i = 0
		While i < kHelpQuests.Length
			kMatches[i] = 0
			i += 1
		EndWhile
	EndIf
EndFunction

; ======================================== UTILITY

Function TooFar()
	Actor a = GetPartner()
	If a == None || a.GetDistance(PlayerRef) > TooFarDistance
		StopOnTooFarAway()
	EndIf
EndFunction

Function IncreaseLockedGameDays(Bool abUpset = false)
	Actor a = GetPartner()
	If a == None
		ASS_Util.Debug(GetName() + ": Actor was not set to lock to game days")
		Return
	EndIf

	String s
	If a.IsInFaction(DialogueDoctorsFaction)
		s = "fDoctorLockedGameHours"
	ElseIf abUpset
		s = "fUpsetLockedGameHours"
	Else
		s = "fLockedGameHours"
	EndIf

	Float fAmount = ASS_Util.BoundedFloatSetting(s + ":Talk", LockedMin, LockedMax)
	Float fDays = GameDaysPassed.GetValue() + (fAmount / 24.0)
	ChangeLockedGameDays(a, fDays)
EndFunction

Function ChangeLockedGameDays(Actor a, Float f)
	ASS_Util.Debug(GetName() + ": Talking is unlocked at " + f + " game days for Actor:" + a + " DisplayName:" + a.GetDisplayName())
	a.SetValue(AssimilationTalkUnlockGameDays, f)
EndFunction

Function StopOnTooFarAway()
	ASS_Util.Debug(GetName() + ": Partner too far away at Stage:" + GetStage())
	ClearPartnerDoctor()
	Stop()
EndFunction

Function StopOnStuckDialogue()
	Int iStage = GetStage()
	If StuckStages.Find(iStage) >= 0
		ASS_Util.Debug(GetName() + ": Partner dialogue stuck at Stage:" + iStage)
		ClearPartnerDoctor()
		Stop()
	EndIf
EndFunction

Function RemoveKeywords(Actor a = None)
	If a == None
		a = GetPartner()
	EndIf
	If a != None
		ASS_Util.ActorKeyword(a, AssimilationChat, true)
		ASS_Util.ActorKeyword(a, AssimilationProstitution, true)
		ASS_Gift.RemoveKeywords(a)
		Keyword[] k = None
		If StartedHelp
			k = new Keyword[2]
			k[1] = AssimilationHelp
		Else
			k = new Keyword[1]
		EndIf
		k[0] = AssimilationPartner
		ASS_Main.RemoveKeywords(a, k)
	EndIf
EndFunction

Function AddRepayKeywords(Actor a = None)
	If a == None
		a = GetPartner()
	EndIf
	If a != None
		ASS_Util.ActorKeyword(a, AssimilationSex)
		ASS_Util.ActorKeyword(a, AssimilationHelp)
	EndIf
EndFunction
		
; ======================================== DOCTOR

Function MakePartnerDoctor()
	If !AssimilationQuest.IsRunning() || !ASS_Faction.Assimilated()
		Return
	EndIf
	Actor a = GetPartner()
	If a != None && !a.IsInFaction(DialogueDoctorsFaction)
		a.AddToFaction(DialogueDoctorsFaction)
		a.AddToFaction(AssimilationDoctorVendorFaction)
		Doctors.AddRef(a)
		ASS_Util.Debug(GetName() + ": Added Actor:" + a + " added to DialogueDoctorsFaction")
		ASS_API.SDA(a)
	EndIf
EndFunction

Function ClearPartnerDoctor()
	ClearDoctor(GetPartner())
EndFunction

Function ClearDoctor(Actor a = None)
	If a != None
		If Doctors.Find(a) >= 0
			If a.IsInFaction(DialogueDoctorsFaction)
				a.RemoveFromFaction(DialogueDoctorsFaction)
				a.RemoveFromFaction(WorkshopVendorFactionClinic) ; DEPRECATED
				a.RemoveFromFaction(AssimilationDoctorVendorFaction)
				Doctors.RemoveRef(a)
				ASS_Util.Debug(GetName() + ": Removed Actor:" + a + " removed from DialogueDoctorsFaction")
				ASS_API.SDR(a)
			EndIf
		EndIf
	EndIf
EndFunction

Function ClearAllDoctors()
	Actor a
	Int i = 0
	Int n = Doctors.GetCount()
	ASS_Util.Debug(GetName() + ": Reverting " + n + " Actors added to DialogueDoctorsFaction")
	While i < n
		a = Doctors.GetAt(i) as Actor
		ClearDoctor(a)
		i += 1
	EndWhile
EndFunction

Bool Function IsNewDoctorAllowed()
	Actor d = GetPartner()
	If d == None || d.IsInFaction(DialogueDoctorsFaction) || d.IsInPowerArmor() || !AssimilationQuest.IsRunning() || !ASS_Faction.Assimilated()
		Return false  ; if actor not set or already doctor or in Power Armor or not assimilated do not allow doctor
	EndIf

	Location loc = d.GetCurrentLocation()
	If loc == None
		Return false  ; if location not set do not allow doctor
	EndIf

	If LocalBosses.Find(d) >= 0
		Return false  ; bosses cannot be doctors
	EndIf

	Actor a

	Bool bFound = false
	Int i = 0
	Int n = Doctors.GetCount()
	While i < n
		a = Doctors.GetAt(i) as Actor
		If a.GetCurrentLocation().IsSameLocation(loc)
			If !a.Is3dLoaded() || a.IsDisabled() || a.IsDead()
				ClearDoctor(a)
			Else
				bFound = true
			EndIf
		EndIf
		i += 1
	EndWhile
	If bFound
		Return false   ; if already a valid doctor created at this location then do not create another doctor
	EndIf

	EncounterZone z = loc.GetEncounterZone()
	If z == None || z.CountActors() < ASS_Util.IntSetting("iActorsForDoctor:Talk")
		Return false  ; if zone not set or too few actors do not allow doctor
	EndIf

	Actor[] arr = z.GetActors()
	i = 0
	n = arr.Length
	While i < n
		a = arr[i] as Actor
		If a.IsInFaction(DialogueDoctorsFaction)
			Return false  ; if aready doctor in the zone do not create a doctor
		EndIf
		i += 1
	EndWhile

	ASS_Util.Debug(GetName() + ": Actor:" + d + " is allowed to be added to DialogueDoctorsFaction")
	Return true
EndFunction

; ======================================== COMPANION

Function MakePartnerCompanion()
	Actor a = GetPartner()
	If a != None && CompanionAllowed
		ASS_AssimilationCompanion.StartCompanion(a)
	EndIf
	ASS_Util.Debug(GetName() + ": Companion Actor:" + a + " CompanionAllowed:" + CompanionAllowed)
EndFunction

; ======================================== CHAT

Function Chat()
	Actor a = GetPartner()
	If a == None
		ASS_Util.Debug(GetName() + ": Chat does not have a partner")
		Return
	EndIf

	a.ModValue(AssimilationInfoChatCountAV, 1)
	PlayerRef.ModValue(AssimilationInfoChatCountAV, 1)
	
	Bool bAssimilated = ASS_Faction.Assimilated()
	If bAssimilated && a.HasKeyword(AssimilationChat)
		ASS_Util.DetailedDebug(GetName() + ": Chat increases the assimilated player reputation")
		ASS_Faction.UpdateRepSupport()
		ASS_Message.Show(166)
	Else
		ASS_Util.DetailedDebug(GetName() + ": Chat does not increase the reputation Assimilated:" + bAssimilated + " AssimilationChat:" + a.HasKeyword(AssimilationChat))
	EndIf
EndFunction

; ======================================== HELP

Function HelpAny()
	ASS_Util.DetailedDebug(GetName() + ": Help Any")
	PickHelpQuest(0)
EndFunction

Function HelpFetch()
	ASS_Util.DetailedDebug(GetName() + ": Help Fetch")
	PickHelpQuest(1)
EndFunction

Function HelpDeliver()
	ASS_Util.DetailedDebug(GetName() + ": Help Deliver")
	PickHelpQuest(2)
EndFunction

Function HelpEliminate()
	ASS_Util.DetailedDebug(GetName() + ": Help Eliminate")
	PickHelpQuest(3)
EndFunction

Function StartHelpQuest()
	Actor a = GetPartner()
	If a == None
		ASS_Util.Debug("Talk: Help Quest does not have a partner")
		Return
	EndIf

	Int f = GetFactionEnum(a)
	String n = "Invalid"
	If f >= 0
		n = ASS_Enum.GetFactionName(f)
	EndIf
	String s = " Actor:" + a + " Faction:" + n + "(" + f + ") StartingHelp:" + StartingHelp + " AssimilationHelp:" + a.HasKeyword(AssimilationHelp)

	If HelpQuestPicked < 0
		kHelpQuest = HelpDefaultQuest
		ASS_Util.Debug(GetName() + ": Matching Help Quest was not found. Starting Default Quest." + s)
	Else
		HelpQuest h = kHelpQuests[HelpQuestPicked]
		kHelpQuest = Game.GetFormFromFile(h.pFormId, h.pFilename) as Quest
		ASS_Util.Debug(GetName() + ": Starting Help Pos:" + HelpQuestPicked + " Form:" + h.pFormId + " File:" + h.pFilename + " Name:[" + h.pName + "] Quest:" + kHelpQuest + s)
	EndIf

	If kHelpQuest != None
		Bool bStarted = kHelpQuest.Start()
		If bStarted
			ASS_Util.Debug(GetName() + ": ERROR: Help Quest Pos:" + HelpQuestPicked + " was started.")
		Else
			ASS_Util.Debug(GetName() + ": ERROR: Help Quest Pos:" + HelpQuestPicked + " could not be started.")
		EndIf
	Else
		ASS_Util.Debug(GetName() + ": ERROR: Help Quest Pos:" + HelpQuestPicked + " could not be loaded.")
	EndIf
EndFunction

Function WaitForHelpQuestToStart()
	Actor a = GetPartner()
	If a == None
		ASS_Util.Debug("Talk: Help Quest does not have a partner")
		Return
	EndIf
	Int f = GetFactionEnum(a)

	ASS_Util.DetailedDebug(GetName() + ": Waiting for Help Quest Name:[" + kHelpQuest.GetName() + "] to start")
	If kHelpQuest != None
		Int i = 0
		While i < HelpWaitCount
			If kHelpQuest.IsRunning()
				StartedHelp = true
				PlayerRef.ModValue(AssimilationInfoHelpStartedAV, 1)
				ASS_Faction.IncHelpStarted(f)
				ASS_API.SHB(kHelpQuest)
				Float fAmount = ASS_Util.BoundedFloatSetting("fHelpLockedGameHours:Talk", LockedMin, LockedMax)
				kHelpQuestInfo[HelpQuestPicked].pUnlockGameDays = GameDaysPassed.GetValue() + (fAmount / 24.0)
				ASS_Util.DetailedDebug(GetName() + ": Help Quest Name:[" + kHelpQuest.GetName() + "] running")
				Return
			EndIf
			Utility.Wait(HelpWaitTime)
			i += 1
		EndWhile
	EndIf

	ASS_Util.Debug(GetName() + ": ERROR: Help Quest did not start")
EndFunction

Function PickHelpQuest(Int t)
	StartingHelp = true

	Actor a = GetPartner()
	If a == None
		ASS_Util.Debug(GetName() + ": Help Quest does not have a partner")
		Return
	EndIf

	Int sex = ASS_Util.GetPlayerSex()
	Int lvl = PlayerRef.GetLevel()
	Bool rom = RomanceEnabled
	Bool ass = ASS_Faction.Assimilated()
	Float rep = ASS_Faction.GetAssimilatedRepPercent() * 100
	Int f = GetFactionEnum(a)
	Int[] idx = GetIndex(f)

	ASS_Util.Debug(GetName() + ": Help Evaluating " + idx.Length + " element database. Type:" + t + " Sex:" + sex + " Faction:" + ASS_Enum.GetFactionName(f) + "(" + f + ")")

	Int n = 0
	If !ASS_Util.BoolSetting("bForceHelpQuest:Debug")
		Int x = 0
		While x < idx.Length
			HelpQuest h = kHelpQuests[idx[x]]
			HelpQuestData d = kHelpQuestInfo[idx[x]]

			Bool p = true
			If h.pPlugins != ""
				p = ASS_Util.AllPluginsInstalled(h.pPlugins)
			EndIf
			Quest q = Game.GetFormFromFile(h.pFormId, h.pFilename) as Quest
			Bool r = False
			If q
				r = q.IsRunning()
			EndIf
			Bool u = GameDaysPassed.GetValue() > d.pUnlockGameDays

			String m
			If u && q != None && !r && p && (h.pSex == ASS_Enum.ESexBoth || h.pSex == sex) && (t <= 0 || h.pType <= 0 || h.pType == t) && (h.pLevel <= 0 || h.pLevel <= lvl) && (h.pRep <= 0 || !ass || h.pRep <= rep) && (!h.pRomance || rom)
				kMatches[n] = x
				n += 1
				m = "MATCH"
			Else
				m = "No Match"
			EndIf

			ASS_Util.DetailedDebug(GetName() + ": Help " + m + " for Pos:" + x + " Unlocked:" + u + " Type:" + h.pType + "=" + t + " Sex:" + h.pSex + "=" + sex + " Level:" + h.pLevel + "=" + lvl + " Romance:" + h.pRomance + "=" + rom + " Assimilated:" + ass + " Reputation:" + h.pRep + "=" + rep + " Plugin:" + p + " Quest:" + q + " Running:" + r)
			x += 1
		EndWhile
	EndIf

	If ASS_Util.BoolSetting("bForceHelpQuest:Debug")
		HelpQuestPicked = ASS_Util.IntSetting("iForceHelpQuestIndex:Debug")
		ASS_Util.Debug(GetName() + ": Help Forced HelpQuestPicked:" + HelpQuestPicked + " Name:[" + kHelpQuests[HelpQuestPicked].pName + "] StartingHelp:" + StartingHelp)
	ElseIf n == 0
		HelpQuestPicked = -1
		ASS_Util.Debug(GetName() + ": Help Found no matches.")
	Else
		HelpQuestPicked = idx[kMatches[Utility.RandomInt(0, n-1)]]
		ASS_Util.Debug(GetName() + ": Help Found " + n + " matches and HelpQuestPicked:" + HelpQuestPicked + " Name:[" + kHelpQuests[HelpQuestPicked].pName + "] was randomly picked. StartingHelp:" + StartingHelp)
	EndIf
EndFunction

Bool Function AnyHelpQuestsRunning()
	Int i = 0
	While i < kHelpQuests.Length
		HelpQuest h = kHelpQuests[i]
		Quest kQuest = Game.GetFormFromFile(h.pFormId, h.pFilename) as Quest
		If kQuest != None && kQuest.IsRunning()
			Return true
		EndIf
		i += 1
	EndWhile
	Return false
EndFunction

Function StopAllHelpQuests()
	Int f = GetFactionEnum(GetPartner())
	If HelpDefaultQuest.IsRunning()
		StopHelpQuest(HelpDefaultQuest, f)
	EndIf
	Int i = 0
	While i < kHelpQuests.Length
		HelpQuest h = kHelpQuests[i]
		Quest kQuest = Game.GetFormFromFile(h.pFormId, h.pFilename) as Quest
		If kQuest != None && kQuest.IsRunning()
			StopHelpQuest(kQuest, f)
		EndIf
		i += 1
	EndWhile
EndFunction

Function StopHelpQuest(Quest q, Int f)
	ASS_Util.DetailedDebug(GetName() + ": Stopping Help Quest:" + q.GetName())
	PlayerRef.ModValue(AssimilationInfoHelpFailureAV, 1)
	PlayerRef.ModValue(AssimilationInfoHelpFinishedAV, 1)
	If f >= 0
		ASS_Faction.IncHelpFailure(f)
		ASS_Faction.IncHelpFinished(f)
	EndIf
	ASS_API.SHEF(q)
	Utility.Wait(0.5)
	q.SetActive(false)
	q.FailAllObjectives()
	q.Stop()
EndFunction

Function FinishHelpQuestSuccess(Quest q, Actor a)
	ASS_Util.DetailedDebug(GetName() + ": Success Help Quest:" + q.GetName())
	PlayerRef.ModValue(AssimilationInfoHelpSuccessAV, 1)
	If a != None
		ASS_Faction.IncHelpSuccess(GetFactionEnum(a))
		Int i = ASS_Util.IntSetting("iHelpFinishAffect:Talk")
		If i == 0 || i == 2
			AffectActor(a)
		EndIf
	EndIf
	ASS_Faction.UpdateRepHelp(true)
	FinishHelpQuest(q, a, 1)
	If OverseerQuest.IsRunning()
		ASS_Overseer.CheckHelpSuccessGoal()
	EndIf
EndFunction

Function AffectActor(Actor a)
	ASS_Util.ActorKeyword(a, AssimilationPartner)
	ASS_Util.ActorKeyword(a, AssimilationHelp)
	Bool bRelocate = AssimilationRelocate.GetValue() as Bool
	Bool bTheft = AssimilationTheft.GetValue() as Bool
	Bool bOverseer = AssimilationOverseer.GetValue() as Bool
	Bool bDismiss = AssimilationDismiss.GetValue() as Bool
	Bool bReward = AssimilationReward.GetValue() as Bool
	ASS_Main.AffectActor(a, bRelocate, bTheft, bOverseer, bDismiss, bReward)
EndFunction

Function FinishHelpQuestFailure(Quest q, Actor a)
	ASS_Util.DetailedDebug(GetName() + ": Failed Help Quest:" + q.GetName())
	PlayerRef.ModValue(AssimilationInfoHelpFailureAV, 1)
	If a != None
		ASS_Faction.IncHelpFailure(GetFactionEnum(a))
		Int i = ASS_Util.IntSetting("iHelpFinishAffect:Talk")
		If i == 1 || i == 2
			AffectActor(a)
		EndIf
	EndIf
	ASS_Faction.UpdateRepHelp(false)
	FinishHelpQuest(q, a, 2)
EndFunction

Function FinishHelpQuest(Quest q, Actor a, Int aiStatus = 0)
	ASS_Util.DetailedDebug(GetName() + ": Finishing Help Quest:" + q.GetName())
	PlayerRef.ModValue(AssimilationInfoHelpFinishedAV, 1)
	If a != None
		ASS_Faction.IncHelpFinished(GetFactionEnum(a))
		ASS_Util.ActorKeyword(a, AssimilationPartner, true)
		ASS_Util.ActorKeyword(a, AssimilationHelp, true)
	EndIf
	If aiStatus == 0
		ASS_API.SHE(q)
	ElseIf aiStatus == 1
		ASS_API.SHES(q)
	ElseIf aiStatus == 2
		ASS_API.SHEF(q)
	EndIf
EndFunction

Int Function GetFactionEnum(Actor a)
	Int iFaction = -1
	If a != None
		iFaction = ASS_Util.DetermineFaction(a)
	EndIf
	Int iAssimilatedFaction = ASS_Faction.GetAssimilatedFactionEnum()
	If iAssimilatedFaction >= 0
		iFaction = iAssimilatedFaction
	EndIf
	Return iFaction
EndFunction

; ======================================== GIFT

Function FoodGift()
	Gifting = true
	CapsNeededMessage("food", ASS_Gift.FoodGift(GetPartner(), true, ASS_Gift.GetGiftCount()))
EndFunction

Function DrinkGift()
	Gifting = true
	CapsNeededMessage("drink", ASS_Gift.DrinkGift(GetPartner(), true, ASS_Gift.GetGiftCount()))
EndFunction

Function AidGift()
	Gifting = true
	CapsNeededMessage("aid", ASS_Gift.AidGift(GetPartner(), true, ASS_Gift.GetGiftCount()))
EndFunction

Function MiscGift()
	Gifting = true
	CapsNeededMessage("misc", ASS_Gift.MiscGift(GetPartner(), true, ASS_Gift.GetGiftCount()))
EndFunction

Function CapsNeededMessage(String s, Int i)
	If i > 0
		StartRepay = true
		iCapsNeeded = i
		ASS_Util.DetailedDebug(GetName() + ": " + i + " caps needed for " + s + " gift")
		ASS_Message.Show(163, i)
	EndIf
	Gifting = false
EndFunction

Bool Function WaitForGiftToFinish()
	Int i = 0
	While i < GiftWaitCount
		If !Gifting
			Return true
		EndIf
		Utility.Wait(GiftWaitTime)
		i += 1
	EndWhile
	Return false
EndFunction

Function RewindAssimilation()
	ASS_Assimilation.RewindPayback()
EndFunction

Function StealMostExpensiveInventoryItem()
	ASS_Theft.StealMostExpensiveInventoryItem()
EndFunction

Function RepayWithInventory()
	String s = GetName() + ": Inventory Repay: "
	If !TheftQuest.IsRunning()
		ASS_Util.DetailedDebug(s + "Theft Quest not running")
		iCapsNeeded = 0
		Return
	EndIf

	Form[] items = PlayerRef.GetInventoryItems()
	If items.Length == 0
		ASS_Util.DetailedDebug(s + "No inventory items")
		ASS_Message.Show(164)
		iCapsNeeded = 0
		Return
	EndIf

	Form[] sortedItems = ASS_Util.QuickSortGoldValue(items, 0, items.Length - 1)
	If sortedItems.Length == 0
		ASS_Util.DetailedDebug(s + "No sorted inventory items")
		ASS_Message.Show(164)
		iCapsNeeded = 0
		Return
	EndIf

	; repay from most to least expensive item
	ASS_Util.DetailedDebug(s + sortedItems.Length + " inventory items. CapsNeeded:" + iCapsNeeded)
	Int i = sortedItems.Length - 1
	While iCapsNeeded > 0 && i >= 0
		Int n = PlayerRef.GetItemCount(sortedItems[i])
		Int j = 0
		While iCapsNeeded > 0 && j < n
			iCapsNeeded -= sortedItems[i].GetGoldValue()
			ASS_Theft.MoveItemToContainer(PlayerRef, sortedItems[i], None, false)
			j += 1
		EndWhile
		i -= 1
	EndWhile
	If iCapsNeeded > 0
		ASS_Message.Show(164)
	EndIf
	iCapsNeeded = 0
EndFunction

; ======================================== ROMANCE

Actor[] Function GetActors(Int n)
	n = Math.Min(PartnerCount+1, Math.Min(MaxActors, Math.Max(MinActors, n))) as Int
	Actor[] arr = new Actor[0]
	AddActor(arr, n, PlayerRef)
	AddActor(arr, n, GetPartner())
	AddActor(arr, n, Alias_Partner2nd.GetActorRef())
	AddActor(arr, n, Alias_Partner3rd.GetActorRef())
	AddActor(arr, n, Alias_Partner4th.GetActorRef())
	AddActor(arr, n, Alias_Partner5th.GetActorRef())
	AddActor(arr, n, Alias_Partner6th.GetActorRef())
	AddActor(arr, n, Alias_Partner7th.GetActorRef())
	AddActor(arr, n, Alias_Partner8th.GetActorRef())
	AddActor(arr, n, Alias_Partner9th.GetActorRef())
	AddActor(arr, n, Alias_Partner10th.GetActorRef())
	ASS_Util.DetailedDebug(GetName() + ": Sex Actors:" + arr)
	Return arr
EndFunction

Function AddActor(Actor[] arr, Int n, Actor a)
	If arr.Length < n && !a.IsDead() && !ASS_Deps.IsActorBusy(a)
		arr.Add(a)
	EndIf
EndFunction

Actor[] Function RandomlySwap(Actor[] a)
	If Utility.RandomInt(0, 1) == 1
		Actor temp = a[1]
		a[1] = a[0]
		a[0] = temp
	EndIf
	Return a
EndFunction

Actor[] Function SwapActors(Int n)
	Return RandomlySwap(GetActors(n))
EndFunction

Function StartRomance()
	If StartingHug
		StartAnimation(SwapActors(2), 3)
	ElseIf StartingKiss
		StartAnimation(SwapActors(2), 2)
	ElseIf StartingPlease
		StartAnimation(GetActors(2), 1)
	ElseIf StartingSex
		StartAnimation(SwapActors(2), 0)
	ElseIf StartingThreesome
		StartAnimation(GetActors(3), 0)
	ElseIf StartingMultiple
		StartAnimation(GetActors(11), 5)  ; multiple partners possibly aggressive
	ElseIf StartingProstitution
		ProstitutionCharge()
		StartAnimation(SwapActors(2), 6)  ; prostitution possibly aggressive
	Else
		StartMasturbation()
	EndIf
EndFunction

Function StartMasturbation()
	StartAnimation(GetActors(1), 4)
EndFunction

Function ProstitutionCharge()
	Actor a = GetPartner()
	Int f = ASS_Util.DetermineFaction(a)
	Int b = ASS_Util.IntSetting("iSexProstitutionBase:Talk")
	Int r = (b * ASS_Faction.GetRepPercent(f)) as Int
	Int c = (b * (PlayerRef.GetValue(Game.GetCharismaAV()) / 10)) as Int
	Int x = PlayerRef.GetLevel() ; player level
	Int y = a.GetLevel() ; partner level
	Int lvl
	If x > y
		lvl = (b * (1 - (y / x))) as Int
	ElseIf x < y
		lvl = (0 - (b * (1 - (x / y)))) as Int
	Else
		lvl = 0
	EndIf
	Int t = Math.Max(0, DiscountMultiplier * (b + r + c + lvl)) as Int
	If t > 0
		Game.GivePlayerCaps(t)
	EndIf
EndFunction

Function NevermindPenalty()
	ASS_Faction.UpdateRepHelp(false)
EndFunction

Function StartAnimation(Actor[] akActors, Int aiType)
	Int d = ASS_Util.BoundedIntSetting("iSexDuration:Talk", SexDurationMin, SexDurationMax)
	Int r = ASS_Util.BoundedIntSetting("iSexFurnitureRadius:Talk", FurnitureRadiusMin, FurnitureRadiusMax)
	Bool f = ASS_Util.BoolSetting("bSexUseFurniture:Talk")
	ASS_Main.StartAnimation(akActors, aiType, d, r, f)
EndFunction