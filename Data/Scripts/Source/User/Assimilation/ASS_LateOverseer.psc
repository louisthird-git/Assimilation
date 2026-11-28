Scriptname Assimilation:ASS_LateOverseer extends Quest
	{This Quest spawns Actors that will pursue the Player and follow them back to the Overseer}

	; start a new quest that does the following:
	; spawns level-scaled number of actors of the assimilated faction away from player location
	; lead actor has travel package to player and the other actors follow
	; when lead actor in sight of player and out of force greet package range then shock the player
	; when in force greet package range then start scene with lead actor reminding player they are late
	; reminder group leads player to overseer and player must follow or is punished (shocked/theft)

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
		{Theft script}
	Assimilation:ASS_HitSquad Property ASS_HitSquad Auto Const Mandatory
		{Hit Squad script}
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
		{Overseer script}
	Assimilation:ASS_PlayerOverseer Property ASS_PlayerOverseer Auto Const Mandatory
		{Player for Overseer script}
	Assimilation:ASS_OverseerLate_Leader Property ASS_OverseerLate_Leader Auto Const Mandatory
		{Leader script}
	Assimilation:ASS_OverseerLate_FirstFollower Property ASS_OverseerLate_FirstFollower Auto Const Mandatory
		{First Follower script}
	Assimilation:ASS_OverseerLate_SecondFollower Property ASS_OverseerLate_SecondFollower Auto Const Mandatory
		{Second Follower script}
	Assimilation:ASS_OverseerLate_ThirdFollower Property ASS_OverseerLate_ThirdFollower Auto Const Mandatory
		{Third Follower script}
	Assimilation:ASS_OverseerLate_FourthFollower Property ASS_OverseerLate_FourthFollower Auto Const Mandatory
		{Fourth Follower script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Faction Property DLC04GangMinutemenEnemyFaction Auto Const Mandatory
		{for NukaWorld}
	Faction Property DLC04HubRaiderFaction Auto Const Mandatory
		{for NukaWorld}
	Race Property HumanRace Auto Mandatory
		{Humans}
	Race Property GhoulRace Auto Mandatory
		{Non-feral Ghouls}
	Race Property SuperMutantRace Auto Mandatory
		{Super Mutants not Hounds or Behemoths}
	Race Property SynthGen1Race Auto Mandatory
		{Gen1 Synths}
	Race Property SynthGen2Race Auto Mandatory
		{Gen 2 Synths}
EndGroup

Group ModAssets
	Quest Property AssimilationBehaviorQuest Auto Const Mandatory
		{Behavior Quest}
	Quest Property AssimilationTheftQuest Auto Const Mandatory
		{Theft Quest}
	ReferenceAlias Property Alias_SpawnMarker Auto Const Mandatory
		{the marker where actors spawn}
	ReferenceAlias Property Alias_Overseer Auto Const Mandatory
		{the Overseer}
	ReferenceAlias Property Alias_Leader Auto Const Mandatory
		{this actor is the scene conversationalist}
	ReferenceAlias Property Alias_FirstFollower Auto Const Mandatory
		{this actor follows the lead actor}
	ReferenceAlias Property Alias_SecondFollower Auto Const Mandatory
		{this actor follows the lead actor}
	ReferenceAlias Property Alias_ThirdFollower Auto Const Mandatory
		{this actor follows the lead actor or player during escort}
	ReferenceAlias Property Alias_FourthFollower Auto Const Mandatory
		{this actor follows the lead actor or player during escort}

	Keyword Property AssimilationLateOverseer Auto Const Mandatory
		{marks late overseer escort actors}
	Keyword Property AssimilationPunish Auto Const Mandatory
		{the player should be punished when possible}
	Keyword Property AssimilationPunishHard Auto Const Mandatory
		{the player should be punished hard when possible}

	Float Property PreSpawnWaitTime Auto Const Mandatory
		{the wait time before spawning actors}
	Float Property PostSpawnWaitTime Auto Const Mandatory
		{the wait time after spawning actors}
	Float Property SpawnMarkerWaitTime Auto Const Mandatory
		{amount of time to wait each iteration}
	Int Property SpawnMarkerWaitCount Auto Const Mandatory
		{number of times to wait for spawn marker}

	Float Property fMinSpawnDistance Auto Mandatory
		{How far away player must be before spawn}
	Float Property fStableTime Auto Const Mandatory
		{How long that distance must be stable before spawn}
	Float Property fSpawnTimeout Auto Const Mandatory
		{How long the spawn stablization distance check runs before timeout}

	Int Property SpawnQuestStage Auto Const Mandatory
		{the stage where actors are spawned}
	Int Property TrackQuestStage Auto Const Mandatory
		{the stage where actors are tracking player}
	Int Property LeadQuestStage Auto Const Mandatory
		{the stage where actors are leading/escorting player}
	Int Property DoneQuestStage Auto Const Mandatory
		{the done quest stage}

	FormList Property Assimilation_LateOverseer_RaiderNote_List Auto Mandatory
		{Raider Late Overseer Notes}
	FormList Property Assimilation_LateOverseer_GunnerNote_List Auto Mandatory
		{Gunner Late Overseer Notes}
	FormList Property Assimilation_LateOverseer_ChildrenOfAtomNote_List Auto Mandatory
		{Children of Atom Late Overseer Notes}
	FormList Property Assimilation_LateOverseer_AtomCatNote_List Auto Mandatory
		{Atom Cats Late Overseer Notes}
	FormList Property Assimilation_LateOverseer_BrotherhoodOfSteelNote_List Auto Mandatory
		{Brotherhood of Steel Late Overseer Notes}
	FormList Property Assimilation_LateOverseer_HubologistNote_List Auto Mandatory
		{Hubologist Late Overseer Notes}
	FormList Property Assimilation_LateOverseer_InstituteNote_List Auto Mandatory
		{Institute Late Overseer Notes}
	FormList Property Assimilation_LateOverseer_MinutemenNote_List Auto Mandatory
		{Minutemen Late Overseer Notes}
	FormList Property Assimilation_LateOverseer_RailroadNote_List Auto Mandatory
		{Railroad Late Overseer Notes}
	FormList Property Assimilation_LateOverseer_SuperMutantNote_List Auto Mandatory
		{Super Mutant Late Overseer Notes}
EndGroup

Struct ActorBaseFormListInfo
	FormList pLead
	FormList pFirstFollow
	FormList pSecondFollow
	FormList pThirdFollow
	FormList pFourthFollow
EndStruct

Group ActorBaseGroup
	ActorBaseFormListInfo[] Property kActorBase Auto Const Mandatory
EndGroup

Actor SavedLeader = None
Actor SavedFirstFollower = None
Actor SavedSecondFollower = None
Actor SavedThirdFollower = None
Actor SavedFourthFollower = None

; ======================================== REFERENCES

Actor Function GetLeader()
	If Alias_Leader != None && Alias_Leader.GetActorRef() != None
		Return Alias_Leader.GetActorRef()
	Else
		Return SavedLeader
	EndIf
EndFunction

Function EvaluateLeaderPackage()
	Utility.Wait(0.1)
	Actor kActor = GetLeader()
	If kActor
		kActor.EvaluatePackage(true)
	EndIf
EndFunction	

; ======================================== EVENTS

Event OnQuestInit()
	ASS_Util.DetailedDebug(GetName() + ": Init")
	StartSpawn()
EndEvent

Event OnQuestShutdown()
	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
	RemovePunishKeywords()
	ASS_Overseer.StopTorture()
	Alias_SpawnMarker.Clear()
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

; ======================================== SPAWNING

Function LogPos(String s, Actor a)
	String msg = GetName() + ": " + s + " Actor: " + a + " Position: " + a.GetPositionX() + ", " + a.GetPositionY() + ", " + a.GetPositionZ() + " PlayerDistance:" + PlayerRef.GetDistance(a)
	If Alias_Overseer != None && Alias_Overseer.GetActorRef() != None
		Actor o = Alias_Overseer.GetActorRef()
		msg += " OverseerPosition: " + o.GetPositionX() + ", " + o.GetPositionY() + ", " + o.GetPositionZ() + " OverseerDistance:" + o.GetDistance(a)
	EndIf
	ASS_Util.DetailedDebug(msg)
EndFunction	

Function StartSpawn()
	If !ASS_Faction.Assimilated()
		ASS_Util.DetailedDebug(GetName() + ": Will not spawn actors as not assimilated")
		SetStage(DoneQuestStage)
		Return
	EndIf

	WaitForSafeSpawn(Alias_SpawnMarker.GetRef())
	SpawnActors(ASS_Faction.GetAssimilatedFactionEnum())
	PauseHitSquad()
EndFunction

; when LateOverseer is running HitSquad AI packages pause but this tells them to evaluate and use the pause AI packages
Function PauseHitSquad()
	ASS_HitSquad.EvaluateAllActors()
EndFunction

Bool Function WaitForSafeSpawn(ObjectReference akMarker)
	Float elapsed = 0.0
	Float stable = 0.0

	While elapsed < fSpawnTimeout

		If akMarker == None
			ASS_Util.DetailedDebug("WaitForSafeSpawn: marker is None")
			Return False
		EndIf

		Float dist = PlayerRef.GetDistance(akMarker)
		Bool hasLOS = PlayerRef.HasDetectionLOS(akMarker)

		If dist >= fMinSpawnDistance && !hasLOS
			stable += 1.0
		Else
			stable = 0.0
		EndIf

		If stable >= fStableTime
			ASS_Util.DetailedDebug("WaitForSafeSpawn: SAFE spawn condition met (dist=" + dist + ")")
			Return True
		EndIf

		Utility.Wait(1.0)
		elapsed += 1.0

	EndWhile

	ASS_Util.DetailedDebug("WaitForSafeSpawn: Timeout reached")
	Return False
EndFunction

Function WaitForSpawnMarkerToFill()
	Int n = SpawnMarkerWaitCount
	Int i = 0
	While i < n && Alias_SpawnMarker.GetReference() == None
		Utility.Wait(SpawnMarkerWaitTime)
		i += 1
	EndWhile
EndFunction

Function SpawnActors(Int aiFaction)
	ASS_Util.DetailedDebug(GetName() + ": Spawning Actors for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")")

	WaitForSpawnMarkerToFill()

	ObjectReference spawnMarker = Alias_SpawnMarker.GetReference()
	If spawnMarker == None
		ASS_Util.DetailedDebug(GetName() + ": Stopping quest as spawn marker reference never filled")
		SetStage(DoneQuestStage)
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Spawn Marker: " + spawnMarker + " Position:" + spawnMarker.GetPositionX() + ", " + spawnMarker.GetPositionY() + ", " + spawnMarker.GetPositionZ())
	ASS_Util.DetailedDebug(GetName() + ": Player Position:" + PlayerRef.GetPositionX() + ", " + PlayerRef.GetPositionY() + ", " + PlayerRef.GetPositionZ())

	SetStage(SpawnQuestStage)

	Utility.Wait(PreSpawnWaitTime)

	SpawnLeadActor(spawnMarker, aiFaction)
	If GetStage() == DoneQuestStage
		Return
	EndIf

	SpawnFirstFollowActor(spawnMarker, aiFaction)
	SpawnSecondFollowActor(spawnMarker, aiFaction)
	SpawnThirdFollowActor(spawnMarker, aiFaction)
	SpawnFourthFollowActor(spawnMarker, aiFaction)

	AddNoteToActors(aiFaction)

	Utility.Wait(PostSpawnWaitTime)

	SetStage(TrackQuestStage)

	EnableActors()
EndFunction

Function FixupActor(Int aiFaction, Actor akActor)
	If aiFaction == ASS_Enum.EFactionOperator || aiFaction == ASS_Enum.EFactionPack || aiFaction == ASS_Enum.EFactionDisciple
		akActor.AddToFaction(DLC04GangMinutemenEnemyFaction)
		akActor.AddToFaction(DLC04HubRaiderFaction)
	EndIf
EndFunction

Function SpawnLeadActor(ObjectReference akSpawnMarker, Int aiFaction)
	FormList kLeadList = kActorBase[aiFaction].pLead
	If kLeadList == None || kLeadList.GetSize() == 0
		ASS_Util.DetailedDebug(GetName() + ": Could not get lead actor list")
		SetStage(DoneQuestStage)
		Return
	Endif
	Int i = Utility.RandomInt(0, kLeadList.GetSize()-1)
	ActorBase kLead = kLeadList.GetAt(i) as ActorBase
	Actor kActor = SpawnActor("lead", akSpawnMarker, kLead)
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": Stopping quest as could not spawn lead actor from Index:" + i + " ActorBase:" + kLead)
		SetStage(DoneQuestStage)
		Return
	Else
		LogPos("Spawned lead", kActor)
		FixupActor(aiFaction, kActor)
		Alias_Leader.ForceRefTo(kActor)
		ASS_OverseerLate_Leader.SetSavedActor(kActor)
		SavedLeader = kActor
	EndIf
EndFunction

Function SpawnFirstFollowActor(ObjectReference akSpawnMarker, Int aiFaction)
	FormList kFirstFollowList = kActorBase[aiFaction].pFirstFollow
	If kFirstFollowList == None || kFirstFollowList.GetSize() == 0
		ASS_Util.DetailedDebug(GetName() + ": Could not get first follow actor list")
		Return
	Endif
	Int i = Utility.RandomInt(0, kFirstFollowList.GetSize()-1)
	ActorBase kFirstFollow = kFirstFollowList.GetAt(i) as ActorBase
	Actor kActor = SpawnActor("first", akSpawnMarker, kFirstFollow)
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": Could not spawn first follow actor from Index:" + i + " ActorBase:" + kFirstFollow)
		Return
	Else
		LogPos("Spawned first follow", kActor)
		FixupActor(aiFaction, kActor)
		Alias_FirstFollower.ForceRefTo(kActor)
		ASS_OverseerLate_FirstFollower.SetSavedActor(kActor)
		SavedFirstFollower = kActor
	EndIf
EndFunction

Function SpawnSecondFollowActor(ObjectReference akSpawnMarker, Int aiFaction)
	FormList kSecondFollowList = kActorBase[aiFaction].pSecondFollow
	If kSecondFollowList == None || kSecondFollowList.GetSize() == 0
		ASS_Util.DetailedDebug(GetName() + ": Could not get second follow actor list")
		Return
	Endif
	Int i = Utility.RandomInt(0, kSecondFollowList.GetSize()-1)
	ActorBase kSecondFollow = kSecondFollowList.GetAt(i) as ActorBase
	Actor kActor = SpawnActor("second", akSpawnMarker, kSecondFollow)
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": Could not spawn second follow actor from Index:" + i + " ActorBase:" + kSecondFollow)
		Return
	Else
		LogPos("Spawned second follow", kActor)
		FixupActor(aiFaction, kActor)
		Alias_SecondFollower.ForceRefTo(kActor)
		ASS_OverseerLate_SecondFollower.SetSavedActor(kActor)
		SavedSecondFollower = kActor
	EndIf
EndFunction

Function SpawnThirdFollowActor(ObjectReference akSpawnMarker, Int aiFaction)
	FormList kThirdFollowList = kActorBase[aiFaction].pThirdFollow
	If kThirdFollowList == None || kThirdFollowList.GetSize() == 0
		ASS_Util.DetailedDebug(GetName() + ": Could not get third follow actor list")
		Return
	Endif
	Int i = Utility.RandomInt(0, kThirdFollowList.GetSize()-1)
	ActorBase kThirdFollow = kThirdFollowList.GetAt(i) as ActorBase
	Actor kActor = SpawnActor("third", akSpawnMarker, kThirdFollow)
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": Could not spawn third follow actor from Index:" + i + " ActorBase:" + kThirdFollow)
		Return
	Else
		LogPos("Spawned third follow", kActor)
		FixupActor(aiFaction, kActor)
		Alias_ThirdFollower.ForceRefTo(kActor)
		ASS_OverseerLate_ThirdFollower.SetSavedActor(kActor)
		SavedThirdFollower = kActor
	EndIf
EndFunction

Function SpawnFourthFollowActor(ObjectReference akSpawnMarker, Int aiFaction)
	FormList kFourthFollowList = kActorBase[aiFaction].pFourthFollow
	If kFourthFollowList == None || kFourthFollowList.GetSize() == 0
		ASS_Util.DetailedDebug(GetName() + ": Could not get fourth follow actor list")
		Return
	Endif
	Int i = Utility.RandomInt(0, kFourthFollowList.GetSize()-1)
	ActorBase kFourthFollow = kFourthFollowList.GetAt(i) as ActorBase
	Actor kActor = SpawnActor("fourth", akSpawnMarker, kFourthFollow)
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": Could not spawn fourth follow actor from Index:" + i + " ActorBase:" + kFourthFollow)
		Return
	Else
		LogPos("Spawned fourth follow", kActor)
		FixupActor(aiFaction, kActor)
		Alias_FourthFollower.ForceRefTo(kActor)
		ASS_OverseerLate_FourthFollower.SetSavedActor(kActor)
		SavedFourthFollower = kActor
	EndIf
EndFunction

Actor Function SpawnActor(String s, ObjectReference akRef, ActorBase akBaseForm)
	ObjectReference temp = PlayerRef.PlaceAtMe(akBaseForm, 1, true, true)
	Actor kActor = temp as Actor
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": " + s + " actor was not spawned and is none")
		Return None
	EndIf

	kActor.AddKeyword(AssimilationLateOverseer)
	kActor.Disable()
	kActor.SetPosition(akRef.GetPositionX(), akRef.GetPositionY(), akRef.GetPositionZ())
	kActor.MoveToNearestNavmeshLocation()
	Return kActor
EndFunction

Function AddNoteToActors(Int aiFaction)
	Form squadNote = GetRandomFactionNote(aiFaction)

	If SavedLeader
		AddNoteToActor(SavedLeader, squadNote)
	EndIf
	If SavedFirstFollower
		AddNoteToActor(SavedFirstFollower, squadNote)
	EndIf
	If SavedSecondFollower
		AddNoteToActor(SavedSecondFollower, squadNote)
	EndIf
	If SavedThirdFollower
		AddNoteToActor(SavedThirdFollower, squadNote)
	EndIf
	If SavedFourthFollower
		AddNoteToActor(SavedFourthFollower, squadNote)
	EndIf
EndFunction

Function EnableActors()
	If SavedLeader
		SavedLeader.Enable()
	EndIf
	If SavedFirstFollower
		SavedFirstFollower.Enable()
	EndIf
	If SavedSecondFollower
		SavedSecondFollower.Enable()
	EndIf
	If SavedThirdFollower
		SavedThirdFollower.Enable()
	EndIf
	If SavedFourthFollower
		SavedFourthFollower.Enable()
	EndIf
EndFunction

Function StartCombat(Actor akActor)
	If SavedLeader != None && !SavedLeader.IsDead()
		SavedLeader.StartCombat(akActor)
	EndIf
	If SavedFirstFollower != None && !SavedFirstFollower.IsDead()
		SavedFirstFollower.StartCombat(akActor)
	EndIf
	If SavedSecondFollower != None && !SavedSecondFollower.IsDead()
		SavedSecondFollower.StartCombat(akActor)
	EndIf
	If SavedThirdFollower != None && !SavedThirdFollower.IsDead()
		SavedThirdFollower.StartCombat(akActor)
	EndIf
	If SavedFourthFollower != None && !SavedFourthFollower.IsDead()
		SavedFourthFollower.StartCombat(akActor)
	EndIf
EndFunction

; ======================================== CONCEQUENCES

Function PunishPlayer()
	If MustPunishHard()
		If ASS_Overseer.TheftAllowed()
			PunishHard()
		Else
			PunishEasy()
		EndIf
	ElseIf MustPunishEasy()
		PunishEasy()
	EndIf
	RemovePunishKeywords()
EndFunction

Bool Function MustPunishHard()
	Return PlayerRef.HasKeyword(AssimilationPunishHard)
EndFunction

Bool Function MustPunishEasy()
	Return PlayerRef.HasKeyword(AssimilationPunish)
EndFunction

Function PunishEasy()
	If ASS_Overseer.HasCollar(PlayerRef)
		ASS_Util.DetailedDebug(GetName() + ": They are punishing easy")
		ASS_Overseer.Punish()
	EndIf
	ASS_Util.DetailedDebug(GetName() + ": They are stealing all caps")
	ASS_Overseer.StealAllCaps()
EndFunction

Function PunishHard()
	If ASS_Overseer.HasCollar(PlayerRef)
		ASS_Util.DetailedDebug(GetName() + ": They are punishing hard")
		ASS_Overseer.Punish()
	EndIf
	If ASS_Overseer.TheftAllowed()
		ASS_Util.DetailedDebug(GetName() + ": They are stealing the most expensive item")
		ASS_Overseer.StealMostExpensiveInventoryItem(SavedLeader)
		ASS_Overseer.WaitTillStealStart()
		ASS_Overseer.WaitTillStealFinish()
	EndIf
EndFunction

Function RemovePunishKeywords()
	If PlayerRef.HasKeyword(AssimilationPunishHard)
		PlayerRef.RemoveKeyword(AssimilationPunishHard)
	EndIf		
	If PlayerRef.HasKeyword(AssimilationPunish)
		PlayerRef.RemoveKeyword(AssimilationPunish)
	EndIf		
EndFunction

Function LockPlayer()
	ASS_Util.DetailedDebug(GetName() + ": Attempting to lock player to a shock collar")
	ASS_Overseer.SetCollarFlags(PlayerRef)
	If ASS_Overseer.Collar && !ASS_Overseer.HasCollar(PlayerRef)
		ObjectReference kCollar = None
		If ASS_Overseer.RealHandcuffsCollar
			kCollar = ASS_Deps.EquipShockCollar(PlayerRef, ASS_Theft.GetContainer())
			If kCollar && Alias_Leader.GetActorRef() != None
				ASS_Deps.GiveShockCollarRemote(Alias_Leader.GetActorRef())
				ASS_Overseer.RealHandcuffsRemote = true
			EndIf
			If kCollar && Alias_Overseer.GetActorRef() != None
				ASS_Deps.GiveShockCollarRemote(Alias_Overseer.GetActorRef())
				ASS_Overseer.RealHandcuffsRemote = true
			EndIf
		ElseIf !ASS_Overseer.HasDeviousDevicesCollar(PlayerRef) && !ASS_Overseer.HasBaseGameCollar(PlayerRef)
			kCollar = ASS_Overseer.EquipBaseGameShockCollar(PlayerRef)
		EndIf
		If kCollar != None
			ASS_PlayerOverseer.SetShockCollar(kCollar)
			ASS_Message.Show(190)
		EndIf
	EndIf
EndFunction

Function RewindAssimilation()
	ASS_Assimilation.RewindPayback()
EndFunction

Function StartTorture(Actor a)
	ASS_Overseer.StartTorture(a)
EndFunction

Function StopTorture()
	ASS_Overseer.StopTorture()
	RemovePunishKeywords()
EndFunction

Form Function GetRandomFactionNote(Int aiFaction)
	FormList noteList = None

	If aiFaction == ASS_Enum.EFactionRaider || aiFaction == ASS_Enum.EFactionTriggermen || aiFaction == ASS_Enum.EFactionForged || aiFaction == ASS_Enum.EFactionRustDevil || aiFaction == ASS_Enum.EFactionTrapper || aiFaction == ASS_Enum.EFactionOperator || aiFaction == ASS_Enum.EFactionPack || aiFaction == ASS_Enum.EFactionDisciple
		noteList = Assimilation_LateOverseer_RaiderNote_List
	ElseIf aiFaction == ASS_Enum.EFactionGunner
		noteList = Assimilation_LateOverseer_GunnerNote_List
	ElseIf aiFaction == ASS_Enum.EFactionChildrenOfAtom
		noteList = Assimilation_LateOverseer_ChildrenOfAtomNote_List
	ElseIf aiFaction == ASS_Enum.EFactionAtomCat
		noteList = Assimilation_LateOverseer_AtomCatNote_List
	ElseIf aiFaction == ASS_Enum.EFactionBrotherhoodOfSteel
		noteList = Assimilation_LateOverseer_BrotherhoodOfSteelNote_List
	ElseIf aiFaction == ASS_Enum.EFactionHubologist
		noteList = Assimilation_LateOverseer_HubologistNote_List
	ElseIf aiFaction == ASS_Enum.EFactionInstitute
		noteList = Assimilation_LateOverseer_InstituteNote_List
	ElseIf aiFaction == ASS_Enum.EFactionMinutemen
		noteList = Assimilation_LateOverseer_MinutemenNote_List
	ElseIf aiFaction == ASS_Enum.EFactionRailroad
		noteList = Assimilation_LateOverseer_RailroadNote_List
	ElseIf aiFaction == ASS_Enum.EFactionMutant
		noteList = Assimilation_LateOverseer_SuperMutantNote_List
	EndIf

	If noteList == None
		Return None
	EndIf

	Int noteCount = noteList.GetSize()

	If noteCount <= 0
		Return None
	EndIf

	Int randomIndex = Utility.RandomInt(0, noteCount - 1)

	Return noteList.GetAt(randomIndex)
EndFunction

Function AddNoteToActor(Actor akActor, Form akNote)
	If akActor == None || akNote == None
		Return
	EndIf

	If !IsEligibleNoteCarrier(akActor)
		Return
	EndIf

	akActor.AddItem(akNote, 1, True)
EndFunction

Bool Function IsEligibleNoteCarrier(Actor akActor)
	If akActor == None
		Return False
	EndIf

	Race actorRace = akActor.GetRace()

	; Allow humans, non-feral ghouls, super mutants, and synths
	If actorRace == HumanRace || actorRace == GhoulRace || actorRace == SuperMutantRace || actorRace == SynthGen1Race || actorRace == SynthGen2Race
		Return True
	EndIf

	Return False
EndFunction

