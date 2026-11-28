Scriptname Assimilation:ASS_Ending extends Quest Conditional
	{Endings Quest Script}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Dependencies script}
	Assimilation:ASS_Main Property ASS_Main Auto Const Mandatory
		{Main script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
		{Theft script}
	Assimilation:ASS_Behavior Property ASS_Behavior Auto Const Mandatory
		{Behavior script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
	Assimilation:ASS_Greeting Property ASS_Greeting Auto Const Mandatory
		{Force Greeting script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Group ModAssets
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{The partner}
	ReferenceAlias Property Alias_Partner2nd Auto Const Mandatory
		{2nd animation partner}
	ReferenceAlias Property Alias_Partner3rd Auto Const Mandatory
		{3rd animation partner}
	ReferenceAlias Property Alias_Partner4th Auto Const Mandatory
		{4th animation partner}
	ReferenceAlias Property Alias_Partner5th Auto Const Mandatory
		{5th animation partner}
	ReferenceAlias Property Alias_Partner6th Auto Const Mandatory
		{6th animation partner}
	ReferenceAlias Property Alias_Partner7th Auto Const Mandatory
		{7th animation partner}
	ReferenceAlias Property Alias_Partner8th Auto Const Mandatory
		{8th animation partner}
	ReferenceAlias Property Alias_Partner9th Auto Const Mandatory
		{9th animation partner}
	ReferenceAlias Property Alias_Partner10th Auto Const Mandatory
		{10th animation partner}

	Quest Property AssimilationTheftQuest Auto Const Mandatory
		{Theft Quest}
	Quest Property AssimilationBehaviorQuest Auto Const Mandatory
		{Behavior Quest}

	Int Property BehaviorAffectStage Auto Const Mandatory
		{Behavior affect stage}
	Int Property BehaviorWaitStage Auto Const Mandatory
		{Behavior wait stage}
	Int Property BehaviorEndingStage Auto Const Mandatory
		{Behavior ending stage}

	Float Property StealingDelay Auto Const Mandatory
		{the delay between checks if the Theft stealing is done}
	Int Property StealingWaitCount Auto Const Mandatory
		{the number of times to wait for stealing to finish}

	Int Property StartingStage Auto Const Mandatory
		{the quest starting stage}
	Int Property EndingStage Auto Const Mandatory
		{the quest ending stage}
	Int[] Property StuckStages Auto Const Mandatory
		{the stages where the quest is stuck}

	Int Property TooFarDistance Auto Const Mandatory
		{Distance where it is too far from player}

	Int Property MinActors Auto Const Mandatory
		{the minimum number of actors}
	Int Property MaxActors Auto Const Mandatory
		{the maximum number of actors}
EndGroup

Group ConditionalVariables
	Int Property PartnerCount Auto Conditional
		{DO NOT SET IN INIT AS ALIASES SET THIS: The count of partners available}

	Bool Property TheftRunning Auto Conditional
		{SET IN INIT: Is Theft Quest running?}
	Bool Property RomanceEnabled Auto Conditional
		{SET IN INIT: Is romance enabled?}
	Bool Property SexAttributes Auto Conditional
		{SET IN INIT: Is mod installed?}
	Bool Property PlayerDesperate Auto Conditional
		{SET IN INIT: Is player desperate?}
	Bool Property PlayerSlut Auto Conditional
		{SET IN INIT: Is player slut?}

	Bool Property StartingEnding Auto Conditional
		{Is an ending starting up?}
	Bool Property StartedEnding Auto Conditional
		{Is an ending started?}
	Int Property EndingPicked Auto Conditional
		{The ending that was picked or -1 if no ending matched}
EndGroup

Struct Ending
	String pName
		{the name of the ending}
	String pChance
		{The MCM setting with the chance setting for ending}
	Int pSex
		{required player sex 0=male, 1=female, 2=both}
	Int pLevel
		{minimum required player level 0=any}
	String pPlugins
		{comma separated list of plugins required to start the ending ""=no plugin requirements}
	Int pCount
		{the number of partners required 0=none required}
	Bool pRomance
		{if true then romance must be enabled}
EndStruct

Group EndingStaticGroup
	Ending[] Property kEndings Auto Const Mandatory
		{Ending Settings}
	Int[] Property kMatches Auto Mandatory
		{The ending IDs that matched. Array must be same size as kEndings.}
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

Actor kSavedPartner = None
Int iSavedFaction = -1
Bool bInitialized = false
Bool bStopping = false
Bool bStopAfterRomance = false

; Ending settings
Bool bSameAlwaysOccurs
Bool bEnable
Bool bEnableEndings
Int iDuration
Int iFurnitureRadius
Bool bUseFurniture

; ======================================== SETTINGS

Function ReadSettings()
	bSameAlwaysOccurs = ASS_Util.BoolSetting("bSameAlwaysOccurs:Endings")
	bEnable = ASS_Util.BoolSetting("bEnable:General")
	bEnableEndings = ASS_Util.BoolSetting("bEnable:Endings")
	iDuration = ASS_Util.IntSetting("iSexDuration:Endings")
	iFurnitureRadius = ASS_Util.IntSetting("iSexFurnitureRadius:Endings")
	bUseFurniture = ASS_Util.BoolSetting("bSexUseFurniture:Endings")
EndFunction

Function SettingChange(String id)
	If id == "bEnable:General" || id == "bEnable:Endings" || id == "bSameAlwaysOccurs:Endings" || id == "iSexDuration:Endings" || id == "iSexFurnitureRadius:Endings" || id == "bSexUseFurniture:Endings"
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

Function SetSavedPartner(Actor akActor)
	kSavedPartner = akActor
	iSavedFaction = ASS_Util.DetermineFaction(akActor)
EndFunction

Actor Function GetPartner()
	Actor kActor = Alias_Partner.GetActorRef()
	If kActor == None
		kActor = GetSavedPartner()
	EndIf
	Return kActor
EndFunction

Int Function GetSavedFaction()
	If iSavedFaction >=0
		Return iSavedFaction
	EndIf
	Actor kActor = GetPartner()
	If kActor
		iSavedFaction = ASS_Util.DetermineFaction(kActor)
		Return iSavedFaction
	EndIf
	Return -1
EndFunction

Function EvaluatePartnerPackage()
	Utility.Wait(0.1)
	Actor kActor = GetPartner()
	If kActor
		kActor.EvaluatePackage(true)
	EndIf
EndFunction	

; ======================================== EVENTS

Event Assimilation:ASS_API.OnRomanceEnd(Assimilation:ASS_API akSender, Var[] akArgs)
	ASS_Behavior.ResetWait()

	Int iFaction = akArgs[0] as Int
	Actor kActor = akArgs[1] as Actor
	Bool bSex = akArgs[2] as Bool
	Bool bHug = akArgs[4] as Bool
	Bool bKiss = akArgs[5] as Bool
	Bool bPose = akArgs[6] as Bool
	Bool bMasturbation = akArgs[7] as Bool
	Bool bSameFaction = kActor != None && akSender.SameAssimilatedFaction(kActor)

	akSender.DetailedDebug(GetName() + ": Received CustomEvent OnRomanceEnd Faction:" + iFaction + " Actor:" + kActor + " Sex:" + bSex + " Hug:" + bHug + " Kiss:" + bKiss + " Pose:" + bPose + " Masturbation:" + bMasturbation + " SameFaction:" + bSameFaction + " StopAfterRomance:" + bStopAfterRomance)

	; once romance is done stop this quest and behavior quest
	If bStopAfterRomance
		StopQuest()
	EndIf
EndEvent

Event Assimilation:ASS_Greeting.OnForceGreetTimeout(Assimilation:ASS_Greeting akSender, Var[] akArgs)
	ASS_Util.Debug(GetName() + ": ForceGreet timeout occurred")
	StopQuest()
EndEvent

Event OnQuestInit()
	If bInitialized || bStopping
		Return
	EndIf
	bInitialized = true

	StartingEnding = false
	StartedEnding = false
	EndingPicked = -1

	ReadSettings()
	InitMatchArray()
	ResetSpeechChallenges()

	TheftRunning = AssimilationTheftQuest.IsRunning()
	RomanceEnabled = ASS_Util.BoolSetting("bSexEnable:Endings")
	SexAttributes = ASS_Deps.IsSexAttributesAvailable()
	PlayerDesperate = ASS_Deps.IsDesperate(PlayerRef)
	PlayerSlut = ASS_Deps.IsSlut(PlayerRef)

	ASS_Util.DetailedDebug(GetName() + ": Init TheftRunning:" + TheftRunning + " RomanceEnabled:" + RomanceEnabled + " SexAttributes:" + SexAttributes + " Desperate:" + PlayerDesperate + " Slut:" + PlayerSlut)

	RegisterForRemoteEvent(PlayerRef, "OnLocationChange")
	RegisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")

	ASS_API.DetailedDebug(GetName() + ": Registering for CustomEvent OnRomanceEnd")
	RegisterForCustomEvent(ASS_API, "OnRomanceEnd")
EndEvent

Event OnQuestShutdown()
	If bStopping
		Return
	EndIf
	bStopping = true

	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
	UnregisterForRemoteEvent(PlayerRef, "OnLocationChange")
	UnregisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")

	ASS_API.DetailedDebug(GetName() + ": Unregistering for CustomEvent OnRomanceEnd")
	UnregisterForCustomEvent(ASS_API, "OnRomanceEnd")
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

Event Actor.OnLocationChange(Actor akSender, Location akOldLoc, Location akNewLoc)
	Actor kActor = GetPartner()
	If kActor && kActor.GetDistance(PlayerRef) > TooFarDistance
		StopOnTooFarAway()
	EndIf
EndEvent

; ======================================== UTILITY

Bool Function SameAlways(Int aiFaction)
	Return ASS_Faction.Assimilated() && aiFaction == ASS_Faction.GetAssimilatedFactionEnum() && bSameAlwaysOccurs
EndFunction

Bool Function StartEnding(Actor akActor)
	ASS_Util.Debug(GetName() + ": Entered StartEnding for Actor:" + akActor)
	Bool bRunning = IsRunning()
	If !bEnable || !bEnableEndings || bRunning || akActor == None
		ASS_Util.Debug(GetName() + ": Skip Ending due to settings. Enable:" + bEnable + " EnableEndings:" + bEnableEndings + " Running:" + bRunning + " Actor:" + akActor)
		StopQuest()
		Return False
	Else
		Int iFaction = ASS_Util.DetermineFaction(akActor)
		If SameAlways(iFaction) || ASS_Util.EndingFactionChancePasses(iFaction)
			ASS_Util.Debug(GetName() + ": Start Ending for Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ") Actor:" + akActor)
			Bool bStarted = Start()
			ASS_Util.Debug(GetName() + ": Attempted to start Ending quest, success? " + bStarted)
			If !ASS_Util.WaitForQuestToStart(Self)
				ASS_Util.Debug(GetName() + ": ERROR: Ending quest did not fully initialize.")
				StopQuest()
				Return False
			Else
				ASS_Util.DetailedDebug(GetName() + ": Ending quest was started.")
				Return True
			EndIf
		Else
			ASS_Util.Debug(GetName() + ": Ending faction chance setting failed for Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ") Actor:" + akActor)
			StopQuest()
			Return False
		EndIf
	EndIf
EndFunction

Bool Function WaitForStealing()
	Int i = 0
	Int n = StealingWaitCount

	Utility.Wait(StealingDelay)

	While ASS_Theft.IsStealing() && i < n
		Utility.Wait(StealingDelay)
		i += 1
	EndWhile

	If ASS_Theft.IsStealing()
		ASS_Util.Debug(GetName() + ": WaitForStealing() timed out")
		Return false
	EndIf

	Return true
EndFunction

Function StopQuest()
	ASS_Util.DetailedDebug(GetName() + ": Stopping Ending quest")

	If AssimilationBehaviorQuest.IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Behavior quest running")
		If AssimilationBehaviorQuest.GetStage() == BehaviorAffectStage
			AssimilationBehaviorQuest.SetStage(BehaviorWaitStage)
		Else
			AssimilationBehaviorQuest.SetStage(BehaviorEndingStage)
		EndIf
	Else
		ASS_Util.DetailedDebug(GetName() + ": Behavior quest not running")
	EndIf

	If IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Ending quest running")
		SetStage(EndingStage)
	Else
		ASS_Util.DetailedDebug(GetName() + ": Ending quest not running")
	EndIf
EndFunction

Function StopOnTooFarAway()
	ASS_Util.Debug(GetName() + ": Partner is too far away at Stage:" + GetStage())
	StopQuest()
EndFunction

Function StopOnStuckDialogue()
	Int iStage = GetStage()
	If StuckStages.Find(iStage) >= 0
		ASS_Util.Debug(GetName() + ": Partner dialogue is stuck at Stage:" + iStage)
		StopQuest()
	Else
		ASS_Util.DetailedDebug(GetName() + ": Partner dialogue is not at stuck Stage:" + iStage)
	EndIf
EndFunction

Function AddPartnerAsBehaviorCombatant()
	Actor a = GetPartner()
	If a
		If AssimilationBehaviorQuest.IsRunning()
			ASS_Behavior.AddCombatant(a)
		EndIf
		a.StopCombat()
		a.StopCombatAlarm()
	EndIf
EndFunction

Function UpdateForRomance()
	EndingPicked = 0
	AddPartnerAsBehaviorCombatant()
EndFunction

; ======================================== ENDINGS

Function InitMatchArray()
	If !kMatches
		kMatches = new Int[kEndings.Length]
		Int i = 0
		While i < kEndings.Length
			kMatches[i] = 0
			i += 1
		EndWhile
	EndIf
EndFunction

Function StartGoodEnding()
	StartingEnding = true
	EndingPicked = 0
	Actor kActor = GetPartner()

	Int iFaction = GetSavedFaction()

	ASS_API.SEB(iFaction, kActor, EndingPicked)

	bStopAfterRomance = true
	StartConsensual()

	StartedEnding = true

	ASS_API.SEE(iFaction, kActor, EndingPicked)
EndFunction

Function StartRapeEnding()
	StartBadEnding(0)
EndFunction

Function StartBadEnding(Int abEnding = -1)
	If bStopping
		Return
	EndIf

	If abEnding >= 0
		EndingPicked = abEnding
	EndIf

	If EndingPicked < 0
		ASS_Util.Debug(GetName() + ": Cannot start ending as none picked")
		StopQuest()
		Return
	EndIf

	StartingEnding = true
	ASS_Util.Debug(GetName() + ": Start bad ending " + EndingPicked)

	Actor kActor = GetPartner()
	Int iFaction = GetSavedFaction()

	ASS_API.SEB(iFaction, kActor, EndingPicked)

	If EndingPicked == 0
		bStopAfterRomance = true
		StartNonConsensual()
	ElseIf EndingPicked == 1
		If TheftRunning
			ASS_Theft.StealRepeat(kActor, iFaction)
			WaitForStealing()
		Else
			ASS_Theft.StealCapsPercent(kActor, 100.0)
		EndIf
		StopQuest()
	ElseIf EndingPicked == 2
		ASS_Deps.StartBoundInPublic()
		StopQuest()
	ElseIf EndingPicked == 3
		ASS_Deps.EquipPOTC(PlayerRef)
		StopQuest()
	ElseIf EndingPicked == 4
		ASS_Deps.EquipRealHandcuffs(PlayerRef, kActor)
		StopQuest()
	EndIf

	StartedEnding = true

	ASS_API.SEE(iFaction, kActor, EndingPicked)
EndFunction

Function PickBadEnding(Bool abForce = false)
	EndingPicked = -1

	If bStopping
		Return
	EndIf

	Actor kActor = GetPartner()
	If !kActor
		ASS_Util.Debug(GetName() + ": Ending does not have a partner")
		Return
	EndIf

	Int iFaction = GetSavedFaction()
	Int iSex = ASS_Util.GetPlayerSex()
	Int[] kIndex = GetIndex(iFaction)

	If kIndex == None
		Return
	EndIf

	ASS_Util.Debug(GetName() + ": Evaluating " + kIndex.Length + " element database. Sex:" + iSex + " Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ")")

	Int i = 0
	Int n = 0
	While i < kIndex.Length
		ASS_Behavior.ResetWait()

		Ending h = kEndings[kIndex[i]]

		Bool bPluginsMatch
		If h.pPlugins == ""
			bPluginsMatch = true
		Else
			bPluginsMatch = ASS_Util.AllPluginsInstalled(h.pPlugins)
		EndIf

		Bool bSexAttributesForce = h.pRomance && RomanceEnabled && SexAttributes && (PlayerDesperate || PlayerSlut)
		Bool bChance = ASS_Util.ChancePasses(h.pChance)
		String sMatch
		If (h.pSex == ASS_Enum.ESexBoth || iSex == h.pSex) && (h.pLevel <= 0 || PlayerRef.GetLevel() >= h.pLevel) && bPluginsMatch && (!h.pRomance || RomanceEnabled) && (bChance || abForce || bSexAttributesForce)
			kMatches[n] = i
			n += 1
			sMatch = "MATCH"
		Else
			sMatch = "No Match"
		EndIf

		ASS_Util.DetailedDebug(GetName() + ": " + sMatch + " for Pos:" + i + " Sex:" + h.pSex + "=" + iSex + " Level:" + h.pLevel + "=" + PlayerRef.GetLevel() + " Plugins:" + bPluginsMatch + " Romance:" + h.pRomance + "=" + RomanceEnabled + " Chance:" + bChance + " Force:" + abForce + " SexAttributesForce:" + bSexAttributesForce)

		i += 1
	EndWhile

	If n == 0
		EndingPicked = -1
		ASS_Util.Debug(GetName() + ": Found no matches.")
	Else
		EndingPicked = kIndex[kMatches[Utility.RandomInt(0, n-1)]]
		ASS_Util.Debug(GetName() + ": Found " + n + " matches and EndingPicked:" + EndingPicked + " Ending " + kEndings[EndingPicked].pName + " was randomly picked.")
	EndIf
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
	Return arr
EndFunction

Function AddActor(Actor[] arr, Int n, Actor a)
	If a && arr.Length < n && !a.IsDead() && !ASS_Deps.IsActorBusy(a)
		arr.Add(a)
	EndIf
EndFunction

Actor[] Function RandomlySwap(Actor[] akActors)
	If akActors.Length > 1 && Utility.RandomInt(0, 1) == 1
		Actor temp = akActors[1]
		akActors[1] = akActors[0]
		akActors[0] = temp
	EndIf
	Return akActors
EndFunction

Function StartConsensual()
	UpdateForRomance()
	If RomanceEnabled
		If PartnerCount > 2
			StartThreesome()
		ElseIf Utility.RandomInt(0, 1) == 1
			StartSex()
		Else
			StartPlease()
		EndIf
	EndIf
EndFunction

Function StartThreesome()
	UpdateForRomance()
	If RomanceEnabled
		StartAnimation(GetActors(3), 0)
	EndIf
EndFunction

Function StartSex()
	UpdateForRomance()
	If RomanceEnabled
		StartAnimation(RandomlySwap(GetActors(2)), 0)
	EndIf
EndFunction

Function StartPlease()
	UpdateForRomance()
	If RomanceEnabled
		StartAnimation(GetActors(2), 1)
	EndIf
EndFunction

Function StartNonConsensual()
	UpdateForRomance()
	If RomanceEnabled
		If PartnerCount > 2
			StartGangBang()
		Else
			StartRape()
		EndIf
	EndIf
EndFunction

Function StartGangBang()
	UpdateForRomance()
	If RomanceEnabled
		StartAnimation(GetActors(11), 5)
	EndIf
EndFunction

Function StartRape()
	UpdateForRomance()
	If RomanceEnabled
		StartAnimation(RandomlySwap(GetActors(2)), 5)
	EndIf
EndFunction

Function StartAnimation(Actor[] akActors, Int aiType)
	ASS_Util.DetailedDebug(GetName() + ": Sex Actors:" + akActors + " Type:" + aiType)
	UpdateForRomance()
	If RomanceEnabled
		ASS_Main.StartAnimation(akActors, aiType, iDuration, iFurnitureRadius, bUseFurniture)
	EndIf
EndFunction