Scriptname Assimilation:ASS_LateOverseer extends Quest
	{This Quest spawns Actors that will pursue the Player and lead them back to the Overseer}

	; start a new quest that does the following:
	; spawns level-scaled number of actors of the assimilated faction away from player location
	; lead actor has travel package to player and the other actors follow that actor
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
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Faction Property DLC04GangMinutemenEnemyFaction Auto Const Mandatory
		{for NukaWorld}
	Faction Property DLC04HubRaiderFaction Auto Const Mandatory
		{for NukaWorld}
EndGroup

Group ModAssets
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

	Keyword Property AssimilationPunish Auto Const Mandatory
		{the player should be punished when possible}
	Keyword Property AssimilationPunishHard Auto Const Mandatory
		{the player should be punished hard when possible}

	Float Property SpawnMarkerWaitTime Auto Const Mandatory
		{amount of time to wait each iteration}
	Int Property SpawnMarkerWaitCount Auto Const Mandatory
		{number of times to wait for spawn marker}

	Int Property EasyLevelCutoff Auto Const Mandatory
		{below or equal to this level is easy, above is medium}
	Int Property MediumLevelCutoff Auto Const Mandatory
		{below or equal to this level is medium, above is hard}

	Int Property SpawnQuestStage Auto Const Mandatory
		{the stage where actors are spawned}
	Int Property TrackQuestStage Auto Const Mandatory
		{the stage where actors are tracking player}
	Int Property DoneQuestStage Auto Const Mandatory
		{the done quest stage}
EndGroup

Struct ActorBaseFormListInfo
	FormList pLead
	FormList pFirstFollow
	FormList pSecondFollow
EndStruct

Group ActorBaseGroup
	ActorBaseFormListInfo[] Property kActorBase Auto Const Mandatory
EndGroup

Actor SavedLeader = None
Actor SavedFirstFollower = None
Actor SavedSecondFollower = None

; ======================================== EVENTS

Event OnQuestInit()
	ASS_Util.DetailedDebug(GetName() + ": Init")

	If !ASS_Faction.Assimilated()
		ASS_Util.DetailedDebug(GetName() + ": Will not spawn actors when not assimilated")
		SetStage(DoneQuestStage)
		Return
	EndIf

	SpawnActors(ASS_Faction.GetAssimilatedFactionEnum())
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

Function SpawnActors(Int aiFaction)
	ASS_Util.DetailedDebug(GetName() + ": Spawning Actors for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")")

	WaitForSpawnMarkerToFill()
	If Alias_SpawnMarker.GetReference() == None
		ASS_Util.DetailedDebug(GetName() + ": Stopping quest as spawn marker reference never filled")
		SetStage(DoneQuestStage)
		Return
	Else
		ASS_Util.DetailedDebug(GetName() + ": spawn marker reference: " + Alias_SpawnMarker.GetReference())
	EndIf

	SetStage(SpawnQuestStage)

	Int d = GetDifficulty()
	SpawnLeadActor(aiFaction, d)
	SpawnFirstFollowActor(aiFaction, d)
	SpawnSecondFollowActor(aiFaction, d)

	SetStage(TrackQuestStage)
EndFunction

Int Function GetDifficulty()
	Int iLevel = PlayerRef.GetLevel()
	If iLevel <= EasyLevelCutoff
		Return 0
	ElseIf iLevel <= MediumLevelCutoff
		Return 1
	Else
		Return 2
	EndIf
EndFunction

Function FixupActor(Int aiFaction, Actor akActor)
	If aiFaction == ASS_Enum.EFactionOperator || aiFaction == ASS_Enum.EFactionPack || aiFaction == ASS_Enum.EFactionDisciple
		akActor.AddToFaction(DLC04GangMinutemenEnemyFaction)
		akActor.AddToFaction(DLC04HubRaiderFaction)
	EndIf
EndFunction

Function SpawnLeadActor(Int aiFaction, Int aiDifficulty)
	FormList kLeadList = kActorBase[aiFaction].pLead
	If kLeadList == None || kLeadList.GetSize() == 0
		ASS_Util.DetailedDebug(GetName() + ": Could not get lead actor list")
		SetStage(DoneQuestStage)
		Return
	Endif
	Int i = Utility.RandomInt(0, kLeadList.GetSize()-1)
	ActorBase kLead = kLeadList.GetAt(i) as ActorBase
	Actor kActor = Alias_SpawnMarker.GetReference().PlaceActorAtMe(kLead, aiDifficulty)
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": Stopping quest as could not spawn Difficulty:" + aiDifficulty + " lead actor from Index:" + i + " ActorBase:" + kLead)
		SetStage(DoneQuestStage)
		Return
	Else
		ASS_Util.DetailedDebug(GetName() + ": Spawned lead actor: " + kActor)
		FixupActor(aiFaction, kActor)
		Alias_Leader.ForceRefTo(kActor)
		ASS_OverseerLate_Leader.SetSavedActor(kActor)
		SavedLeader = kActor
	EndIf
EndFunction

Function SpawnFirstFollowActor(Int aiFaction, Int aiDifficulty)
	FormList kFirstFollowList = kActorBase[aiFaction].pFirstFollow
	If kFirstFollowList == None || kFirstFollowList.GetSize() == 0
		ASS_Util.DetailedDebug(GetName() + ": Could not get first follow actor list")
		Return
	Endif
	Int i = Utility.RandomInt(0, kFirstFollowList.GetSize()-1)
	ActorBase kFirstFollow = kFirstFollowList.GetAt(i) as ActorBase
	Actor kActor = Alias_SpawnMarker.GetReference().PlaceActorAtMe(kFirstFollow, aiDifficulty)
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": Could not spawn Difficulty:" + aiDifficulty + " first follow actor from Index:" + i + " ActorBase:" + kFirstFollow)
		Return
	Else
		ASS_Util.DetailedDebug(GetName() + ": Spawned first follow actor: " + kActor)
		FixupActor(aiFaction, kActor)
		Alias_FirstFollower.ForceRefTo(kActor)
		ASS_OverseerLate_FirstFollower.SetSavedActor(kActor)
		SavedFirstFollower = kActor
	EndIf
EndFunction

Function SpawnSecondFollowActor(Int aiFaction, Int aiDifficulty)
	FormList kSecondFollowList = kActorBase[aiFaction].pSecondFollow
	If kSecondFollowList == None || kSecondFollowList.GetSize() == 0
		ASS_Util.DetailedDebug(GetName() + ": Could not get second follow actor list")
		Return
	Endif
	Int i = Utility.RandomInt(0, kSecondFollowList.GetSize()-1)
	ActorBase kSecondFollow = kSecondFollowList.GetAt(i) as ActorBase
	Actor kActor = Alias_SpawnMarker.GetReference().PlaceActorAtMe(kSecondFollow, aiDifficulty)
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": Could not spawn Difficulty:" + aiDifficulty + " second follow actor from Index:" + i + " ActorBase:" + kSecondFollow)
		Return
	Else
		ASS_Util.DetailedDebug(GetName() + ": Spawned second follow actor: " + kActor)
		FixupActor(aiFaction, kActor)
		Alias_SecondFollower.ForceRefTo(kActor)
		ASS_OverseerLate_SecondFollower.SetSavedActor(kActor)
		SavedSecondFollower = kActor
	EndIf
EndFunction

Function WaitForSpawnMarkerToFill()
	Int n = SpawnMarkerWaitCount
	Int i = 0
	While i < n && Alias_SpawnMarker.GetReference() == None
		Utility.Wait(SpawnMarkerWaitTime)
		i += 1
	EndWhile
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

Function RemovePunishKeywords()
	If PlayerRef.HasKeyword(AssimilationPunishHard)
		PlayerRef.RemoveKeyword(AssimilationPunishHard)
	EndIf		
	If PlayerRef.HasKeyword(AssimilationPunish)
		PlayerRef.RemoveKeyword(AssimilationPunish)
	EndIf		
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
		ASS_Overseer.StealMostExpensiveInventoryItem()
		ASS_Overseer.WaitTillStealStart()
		ASS_Overseer.WaitTillStealFinish()
	EndIf
EndFunction

Function LockPlayer()
	ASS_Util.DetailedDebug(GetName() + ": Attempting to lock player to a shock collar")
	ASS_Overseer.SetCollarFlags(PlayerRef)
	If ASS_Overseer.Collar && !ASS_Overseer.HasCollar(PlayerRef)
		ObjectReference kCollar = None
		If ASS_Overseer.RealHandcuffsCollar
			kCollar = ASS_Deps.EquipShockCollar(PlayerRef, ASS_Theft.GetContainer())
			If Alias_Leader.GetActorRef() != None
				ASS_Deps.GiveShockCollarRemote(Alias_Leader.GetActorRef())
			EndIf
			If Alias_Overseer.GetActorRef() != None
				ASS_Deps.GiveShockCollarRemote(Alias_Overseer.GetActorRef())
			EndIf
			ASS_Overseer.RealHandcuffsRemote = true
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
EndFunction
