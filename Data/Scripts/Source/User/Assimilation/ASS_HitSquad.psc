Scriptname Assimilation:ASS_HitSquad extends Quest
	{This script will spawn a hit squad that will pursue then attack the player}

; ========================================
; AI PACKAGE STACK
; ========================================
; AssimilationHitSquadFleeVisible - stage 200, not combat, player LOS - flee player
; AssimilationHitSquadFleeHidden - stage 200, not combat, no player LOS - flee player, despawn
; AssimilationHitSquadHuntPlayer - stage 100, not combat, no player LOS - travel to player
; AssimilationHitSquadAttackPlayer - stage 100, not combat, player LOS - travel to player, start combat

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Messages script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
		{Retribution script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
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
		{Behavior quest - we do not want reminders when it is running}
	Quest Property AssimilationOverseerLateQuest Auto Const Mandatory
		{Late Overseer quest - we do not want to start Hit Squad when it is running}
	RefCollectionAlias Property HitSquadAlias Auto Const Mandatory
		{the collection of hit squad members}
	Faction Property AssimilationCharmedFaction Auto Const Mandatory
		{the faction that makes the actor friendly}
	Keyword Property AssimilationHitSquad Auto Const Mandatory
		{keyword tagged to indicate Hit Squad actors}

	FormList Property Assimilation_HitSquad_RaiderNote_List Auto Mandatory
		{Raider Hit Squad Notes}
	FormList Property Assimilation_HitSquad_GunnerNote_List Auto Mandatory
		{Gunner Hit Squad Notes}
	FormList Property Assimilation_HitSquad_ChildrenOfAtomNote_List Auto Mandatory
		{Children of Atom Hit Squad Notes}
	FormList Property Assimilation_HitSquad_AtomCatNote_List Auto Mandatory
		{Atom Cats Hit Squad Notes}
	FormList Property Assimilation_HitSquad_BrotherhoodOfSteelNote_List Auto Mandatory
		{Brotherhood of Steel Hit Squad Notes}
	FormList Property Assimilation_HitSquad_HubologistNote_List Auto Mandatory
		{Hubologist Hit Squad Notes}
	FormList Property Assimilation_HitSquad_InstituteNote_List Auto Mandatory
		{Institute Hit Squad Notes}
	FormList Property Assimilation_HitSquad_MinutemenNote_List Auto Mandatory
		{Minutemen Hit Squad Notes}
	FormList Property Assimilation_HitSquad_RailroadNote_List Auto Mandatory
		{Railroad Hit Squad Notes}
	FormList Property Assimilation_HitSquad_SuperMutantNote_List Auto Mandatory
		{Super Mutant Hit Squad Notes}
EndGroup

Group ModSettings
	Int Property StartStage Auto Const Mandatory
		{the stage where the hit squad is being spawned}
	Int Property HuntStage Auto Const Mandatory
		{the stage where the hit squad starts hunt}
	Int Property FleeStage Auto Const Mandatory
		{the stage where things start cleanup}
	Int Property DoneStage Auto Const Mandatory
		{the final stage}
	Float[] Property SpawnAngles Auto Const Mandatory
		{the spawn angles}
	Float Property SpawnDistance Auto Const Mandatory
		{the distance where actors spawn}
	Float Property StuckTime Auto Const Mandatory
		{the amount for the stuck timer}
	Float Property MaxStuckTime Auto Const Mandatory
		{the max amount of time where an actor has not moved to consider them stuck}
	Float Property NudgeDistancePercent Auto Const Mandatory
		{the percent of distance to player to nudge stuck actors}
	Float Property NudgeDistanceThreshold Auto Const Mandatory
		{the threshold distance under which actors have not moved where they are considered stuck}
EndGroup

Struct ActorBaseFormListInfo
	FormList pLead
		{the list of lead actor choices for this faction}
	FormList pFirstFollow
		{the list of first following actor choices for this faction}
	FormList pSecondFollow
		{the list of second following actor choices for this faction}
EndStruct

Struct ActorInfo
	Actor pActor
		{the actor of the with the info}
	Float pLastPosX
		{the last X position of the actor}
	Float pLastPosY
		{the last Y position of the actor}
	Float pLastPosZ
		{the last Z position of the actor}
	Float pLastPlayerDistance
		{the last distance from actor to player}
	Float pStuckTime
		{the amount of time the actor is stuck}
	Int pRecoveryCount
		{the number of stuck recoveries attempted}
EndStruct

Group ActorBaseGroup
	ActorBaseFormListInfo[] Property kActorBase Auto Const Mandatory
		{the actor lists to choose hit squad members}
EndGroup

Int iStuckTimerId = 1
Int iReminderTimerId = 2

ActorInfo[] kActors   ; info about the hit squad actors
Int HitSquadFaction = -1
Int HitSquadTriads = 0
Bool bInitialized = False
Bool bStopping = False

; Hit Squad settings
Bool bHitSquadKill
Bool bHitSquadKillCount
Bool bHitSquadStart
Bool bHitSquadStartCount
Int iHitSquadReminder
Bool bHitSquadReminderCount

; ======================================== SETTINGS

Function ReadSettings()
	bHitSquadKill = ASS_Util.BoolSetting("bHitSquadKill:Retribution")
	bHitSquadKillCount = ASS_Util.BoolSetting("bHitSquadKillCount:Retribution")
	bHitSquadStart = ASS_Util.BoolSetting("bHitSquadStart:Retribution")
	bHitSquadStartCount = ASS_Util.BoolSetting("bHitSquadStartCount:Retribution")
	iHitSquadReminder= ASS_Util.IntSetting("iHitSquadReminder:Retribution")
	bHitSquadReminderCount= ASS_Util.BoolSetting("bHitSquadReminderCount:Retribution")
EndFunction

Function SettingChange(String id)
	If id == "bHitSquadKill:Retribution" || id == "bHitSquadKillCount:Retribution" || id == "bHitSquadStart:Retribution" || id == "bHitSquadStartCount:Retribution" || id == "bHitSquadReminderCount:Retribution"
		ReadSettings()
	ElseIf id == "iHitSquadReminder:Retribution"
		ReadSettings()
		StartReminder(GetReminder())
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
	StartReminder(GetReminder())
EndFunction

; ======================================== UTILITY

Int Function GetHitSquadFaction()
	If !IsRunning()
		Return -1
	EndIf
	Return HitSquadFaction
EndFunction

Int Function GetHitSquadTriads()
	Return HitSquadTriads
EndFunction

; ======================================== EVENTS

Event OnQuestInit()
	If bInitialized || bStopping
		Return
	EndIf
	bInitialized = True

	ASS_Util.Debug(GetName() + ": Init -- Stopping:" + bStopping)

	ReadSettings()
	InitActorInfo()

	SpawnHitSquad()
	StartStuckTimer()
	StartReminder(GetReminder())
EndEvent

Event OnQuestShutdown()
	If bStopping
		Return
	EndIf
	bStopping = True

	ASS_Util.Debug(GetName() + ": Shutdown")

	StopReminder()
	StopStuckTimer()
	DespawnHitSquad()
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

Event OnTimer(int aiTimerId)
	If aiTimerId == iStuckTimerId
		ProcessStuckActors()
	EndIf
EndEvent

Event OnTimerGameTime(Int aiTimerId)
	If aiTimerId == iReminderTimerId
		Remind()
	EndIf
EndEvent

Function Remind()
	Int i = GetReminder()
	If i <= 0
		Return
	EndIf

	If !AssimilationBehaviorQuest.IsRunning()
		Int iCount = HitSquadAlias.GetCount()
		If iCount > 0
			If bHitSquadReminderCount
				ASS_Message.Show(240, iCount)
			Else
				ASS_Message.Show(239)
			EndIf
		Else
			If IsRunning() && !bStopping
				FinishHitSquad()
			EndIf
		EndIf
	EndIf

	StartReminder(i)
EndFunction

Int Function GetReminder()
	Return Math.Max(0, iHitSquadReminder) as Int
EndFunction

Function StartReminder(Int i)
	CancelTimerGameTime(iReminderTimerId)
	If i > 0 && HitSquadAlias.GetCount() > 0 && !bStopping
		StartTimerGameTime(i, iReminderTimerId)
	EndIf
EndFunction

Function StopReminder()
	StartReminder(0)
EndFunction

; ======================================== STUCK ACTORS

Function InitActorInfo()
	kActors = new ActorInfo[0]
EndFunction

Function RegisterHitSquadActor(Actor akActor)
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip register actor. Hit Squad quest was stopping")
		Return
	EndIf

	If akActor == None
		Return
	EndIf

	ActorInfo info = new ActorInfo
	info.pActor = akActor
	info.pLastPosX = akActor.GetPositionX()
	info.pLastPosY = akActor.GetPositionY()
	info.pLastPosZ = akActor.GetPositionZ()
	info.pLastPlayerDistance = akActor.GetDistance(PlayerRef)
	info.pStuckTime = 0.0
	info.pRecoveryCount = 0

	kActors.Add(info)
	HitSquadAlias.AddRef(akActor)
	ASS_Util.DetailedDebug(GetName() + ": Added Hit Squad Actor:" + akActor)
EndFunction

Function RemoveHitSquadActor(Actor akActor, Bool abKilled = False)
	If akActor == None
		Return
	EndIf

	; remove actor from tracking array
	Int len = kActors.Length
	Int i = 0
	Int iFoundIndex = -1
	While i < len && iFoundIndex == -1
		If kActors[i].pActor == akActor
			iFoundIndex = i
		EndIf
		i += 1
	EndWhile
	If iFoundIndex != -1
		kActors.Remove(iFoundIndex)
	EndIf

	; remove actor from reference collection
	HitSquadAlias.RemoveRef(akActor)

	; if actor is still alive then disable and delete them
	If !akActor.IsDead()
		akActor.Disable()
		akActor.DeleteWhenAble()
	EndIf

	Int iCount = HitSquadAlias.GetCount()

	ASS_Util.DetailedDebug(GetName() + ": Removed Hit Squad Actor:" + akActor + " Killed:" + abKilled + " Dead:" + akActor.IsDead() + " Loaded:" + akActor.Is3DLoaded() + " Disabled:" + akActor.IsDisabled() + " RemainingCount:" + iCount)

	If abKilled
		If bHitSquadKill
			If bHitSquadKillCount
				If iCount <= 0
					ASS_Message.Show(220)
				Else	
					ASS_Message.Show(219, iCount)
				EndIf
			Else
				ASS_Message.Show(218)
			EndIf
		EndIf
	EndIf

	If iCount <= 0
		ASS_Util.DetailedDebug(GetName() + ": All actors have been removed. Stopping Hit Squad Quest.")
		SetStage(DoneStage)
	Else
		ASS_Util.DetailedDebug(GetName() + ": " + iCount + " Hit Squad actors remain.")
	EndIf
EndFunction

Function StartStuckTimer()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip starting stuck timer. Hit Squad quest was stopping")
		Return
	EndIf

	If kActors.Length <= 0
		ASS_Util.DetailedDebug(GetName() + ": Skip starting stuck timer. No more actors. Setting done stage.")
		SetStage(DoneStage)
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Starting stuck timer.")
	CancelTimer(iStuckTimerId)
	StartTimer(StuckTime, iStuckTimerId)
EndFunction

Function StopStuckTimer()
	ASS_Util.DetailedDebug(GetName() + ": Stopping stuck timer.")
	CancelTimer(iStuckTimerId)
EndFunction

Function ProcessStuckActors()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip processing stuck actors. Hit Squad quest was stopping")
		Return
	EndIf

	Int len = kActors.Length
	Actor[] deadActorList = new Actor[len]
	Int iDeadActorCount = 0
	Int i = 0

	Int stage = GetStage()

	While i < len
		ActorInfo info = kActors[i]
		Actor a = info.pActor

		If a && a.IsDead() && !a.IsDisabled()
			deadActorList[iDeadActorCount] = a
			iDeadActorCount += 1
		EndIf

		If a && !a.IsDead()

			Float currentPlayerDistance = a.GetDistance(PlayerRef)

			; initialize for upgraded saves / existing actors
			If info.pLastPlayerDistance <= 0.0
				info.pLastPlayerDistance = currentPlayerDistance
			EndIf

			; ========================================
			; Detect lack of meaningful progress
			; ========================================

			Float playerDistanceDelta = info.pLastPlayerDistance - currentPlayerDistance

			Bool bStuck = False

			; actor failed to significantly reduce distance to player
			If playerDistanceDelta < NudgeDistanceThreshold
				bStuck = True
			EndIf

			; actor is extremely far away and likely lost
			If currentPlayerDistance > 20000.0
				ASS_Util.Debug(GetName() + ": Actor extremely far from player. Forcing stuck state Actor=" + a + " Distance=" + currentPlayerDistance)
				bStuck = True
				info.pStuckTime = MaxStuckTime
			EndIf

			If bStuck

				info.pStuckTime += StuckTime

				If info.pStuckTime >= MaxStuckTime

					info.pRecoveryCount += 1

					Float x = a.GetPositionX()
					Float y = a.GetPositionY()

					Float px = PlayerRef.GetPositionX()
					Float py = PlayerRef.GetPositionY()

					Float nx = x
					Float ny = y

					; =============================
					;	Recovery escalation
					; =============================

					; unloaded actors are already detached from pursuit
					; skip directly to hard relocation
					If !a.Is3DLoaded()
						info.pRecoveryCount = 3
					EndIf

					If info.pRecoveryCount == 1

						ASS_Util.Debug(GetName() + ": Re-evaluating package for stuck Actor=" + a)

						a.EvaluatePackage()

					ElseIf info.pRecoveryCount == 2

						If stage == HuntStage

							ASS_Util.Debug(GetName() + ": Nudging toward the player stuck Actor=" + a)

							nx = x + ((px - x) * NudgeDistancePercent)
							ny = y + ((py - y) * NudgeDistancePercent)

						ElseIf stage == FleeStage

							ASS_Util.Debug(GetName() + ": Nudging away from player stuck Actor=" + a)

							nx = x - ((px - x) * NudgeDistancePercent)
							ny = y - ((py - y) * NudgeDistancePercent)

						EndIf

						; Move relative to player instead of raw SetPosition()
						a.MoveTo(PlayerRef, nx - px, ny - py, 0.0)
						a.EvaluatePackage()

					Else

						ASS_Util.Debug(GetName() + ": Hard relocating stuck Actor=" + a)

						Float angle = Utility.RandomFloat(0.0, 360.0)
						Float radians = angle * 0.01745329

						Float offset = 1500.0

						Float tx = offset * Math.Cos(radians)
						Float ty = offset * Math.Sin(radians)

						a.MoveTo(PlayerRef, tx, ty, 0.0)
						a.EvaluatePackage()

						; prevent infinite escalation spam
						info.pRecoveryCount = 2

					EndIf

					; reset stuck timer
					info.pStuckTime = 0.0
				EndIf

			Else

				; actor is progressing correctly
				info.pStuckTime = 0.0
				info.pRecoveryCount = 0

			EndIf

			; update tracking
			info.pLastPosX = a.GetPositionX()
			info.pLastPosY = a.GetPositionY()
			info.pLastPosZ = a.GetPositionZ()
			info.pLastPlayerDistance = currentPlayerDistance

			; IMPORTANT: ActorInfo is a struct (copy). Must reassign back into array.
			kActors[i] = info
		EndIf

		i += 1
	EndWhile

	Int j = 0
	While j < iDeadActorCount
		RemoveHitSquadActor(deadActorList[j])
		j += 1
	EndWhile

	If bStopping || GetStage() == DoneStage
		Return
	EndIf

	StartStuckTimer()
EndFunction

; ======================================== STAGES

Bool Function HitSquadActive()
	Return IsRunning()
EndFunction

Function BeginHunt()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip begin hunt. Hit Squad quest was stopping")
		Return
	EndIf

	If IsRunning() && GetStage() == StartStage
		ASS_Util.DetailedDebug(GetName() + ": Hit Squad beginning hunt")
		If bHitSquadStart
			If bHitSquadStartCount
				Int iCount = 0
				If HitSquadTriads > 0
					iCount = HitSquadTriads * 3
				EndIf
				ASS_Message.Show(217, iCount)
			Else
				ASS_Message.Show(216)
			EndIf
		EndIf
		SetStage(HuntStage)
	Else
		SetStage(DoneStage)
	EndIf
EndFunction

Function BeginFlee()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip begin flee. Hit Squad quest was stopping")
		Return
	EndIf

	StartReminder(0)

	Int iCount = HitSquadAlias.GetCount()
	If IsRunning() && GetStage() == HuntStage && iCount > 0
		ASS_Util.DetailedDebug(GetName() + ": Beginning flee")
		SetStage(FleeStage)
	Else
		ASS_Util.DetailedDebug(GetName() + ": Skip begin flee as Running:" + IsRunning() + " Stage:" + GetStage() + " Count:" + iCount + " Stop instead.")
		SetStage(DoneStage)
	EndIf
EndFunction

Function BeginFleeVisible(Actor akActor)
	akActor.AddToFaction(AssimilationCharmedFaction)
EndFunction

Function BeginFleeHidden(Actor akActor)
	akActor.AddToFaction(AssimilationCharmedFaction)
	RemoveHitSquadActor(akActor)
EndFunction

Bool Function StartHitSquad()
	; Correct stale stopping state
	If bStopping && !IsRunning()
		ASS_Util.Debug(GetName() + ": Correcting stale stopping state.")
		bStopping = False
	EndIf

	; Wait if quest is transitioning
	If bStopping || IsRunning()
		Int iDelay = Utility.RandomInt(5, 30)

		If bStopping
			ASS_Util.DetailedDebug(GetName() + ": Wait " + iDelay + " as Hit Squad quest is stopping")
		Else
			ASS_Util.DetailedDebug(GetName() + ": Wait " + iDelay + " as Hit Squad quest is still running")
		EndIf

		Utility.Wait(iDelay)

		; Re-check after wait
		If bStopping
			ASS_Util.DetailedDebug(GetName() + ": Skip start. Hit Squad quest was still stopping")
			Return False
		EndIf

		If IsRunning()
			ASS_Util.DetailedDebug(GetName() + ": Skip start. Hit Squad quest was still running")
			Return False
		EndIf
	EndIf

	If PlayerRef.IsInInterior()
		ASS_Util.Debug(GetName() + ": Skip start. Player is in Interior")
		Return False
	EndIf

	If AssimilationOverseerLateQuest.IsRunning()
		ASS_Util.Debug(GetName() + ": Skip start. Late Overseer escort quest is running")
		Return False
	EndIf

	Bool bStarted = Start()

	ASS_Util.Debug(GetName() + ": Attempted to start Hit Squad quest, success? " + bStarted)

	If !bStarted
		Return False
	EndIf

	If !ASS_Util.WaitForQuestToStart(Self)
		ASS_Util.Debug(GetName() + ": ERROR: Hit Squad quest did not fully initialize")
		Return False
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Hit Squad quest was started")

	Return True
EndFunction

Function FinishHitSquad()
	BeginFlee()
EndFunction

; ======================================== SPAWN

Function EvaluateAllActors()
	Int i = kActors.Length - 1
	While i >= 0
		Actor a = kActors[i].pActor
		If a
			a.EvaluatePackage()
		EndIf
		i -= 1
	EndWhile
EndFunction

Function DespawnAllActors()
	Int i = kActors.Length - 1
	While i >= 0
		Actor a = kActors[i].pActor
		If a
			RemoveHitSquadActor(a)
		EndIf
		i -= 1
	EndWhile
EndFunction

Function DespawnHitSquad()
	ASS_API.SHSE(HitSquadFaction, HitSquadTriads)

	HitSquadFaction = -1
	HitSquadTriads = 0

	DespawnAllActors()
EndFunction

Function SpawnHitSquad()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip spawn squad. Hit Squad quest was stopping")
		Return
	EndIf

	; Determine faction sending squad
	HitSquadFaction = ASS_Retribution.GetRandomFactionIndex()

	; Determine number of triads
	HitSquadTriads = ASS_Retribution.CalculateTriadCount(HitSquadFaction)

	ASS_Util.DetailedDebug(GetName() + ": Spawning " + HitSquadTriads + " triads for Faction:" + ASS_Enum.FN(HitSquadFaction) + "(" + HitSquadFaction + ")")

	ASS_API.SHSB(HitSquadFaction, HitSquadTriads)

	Int angleCount = SpawnAngles.Length
	If angleCount <= 0
		Return
	EndIf

	Form squadNote = GetRandomFactionNote(HitSquadFaction)

	; pick random starting angle
	Int startIndex = Utility.RandomInt(0, angleCount - 1)
	Int used = 0

	While used < HitSquadTriads
		Int angleIndex = (startIndex + used) % angleCount
		Float angle = SpawnAngles[angleIndex]

		SpawnTriad(PlayerRef, angle, HitSquadFaction, squadNote)
		used += 1
	EndWhile

	; Now that they’re all spawned and in the alias set stage to 100 hunt
	BeginHunt()
EndFunction

Function SpawnTriad(Actor player, float angleInDegrees, int aiFaction, Form squadNote)
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip spawn triad. Hit Squad quest was stopping")
		Return
	EndIf

	; Step 1: Compute spawn position from angle
	Float px = player.GetPositionX()
	Float py = player.GetPositionY()
	Float pz = player.GetPositionZ()

	; radians = angleInDegrees * (PI/180)
	Float radians = angleInDegrees * (0.01745329)
	Float sx = px + (SpawnDistance * Math.Cos(radians))
	Float sy = py + (SpawnDistance * Math.Sin(radians))
	Float sz = pz

	; Step 2: Place disabled actors from the triad lists
	Actor lead = SpawnActor(sx, sy, sz+100, aiFaction, 0)
	Actor firstFollow = SpawnActor(sx+30, sy+30, sz+100, aiFaction, 1)
	Actor secondFollow = SpawnActor(sx-30, sy-30, sz+100, aiFaction, 2)

	AddNoteToActor(lead, squadNote)
	AddNoteToActor(firstFollow, squadNote)
	AddNoteToActor(secondFollow, squadNote)

	; Step 3: Enable actors
	EnableActor(lead)
	EnableActor(firstFollow)
	EnableActor(secondFollow)
EndFunction

Function EnableActor(Actor akActor)
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip enable actor. Hit Squad quest was stopping")
		Return
	EndIf

	If akActor != None
		akActor.Enable()
		RegisterHitSquadActor(akActor)
	EndIf
EndFunction

Actor Function SpawnActor(float x, float y, float z, int aiFaction, int role)
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip spawn actor. Hit Squad quest was stopping")
		Return None
	EndIf

	FormList actorList = GetActorList(aiFaction, role)
	If actorList == None
		Return None
	EndIf

	Int size = actorList.GetSize()
	If size <= 0
		Return None
	EndIf

	Form baseForm = actorList.GetAt(Utility.RandomInt(0, size - 1))
	
	ObjectReference temp = PlayerRef.PlaceAtMe(baseForm, 1, true, true)
	Actor kActor = temp as Actor
	If kActor == None
		Return None
	EndIf

	kActor.AddKeyword(AssimilationHitSquad)
	kActor.Disable()
	kActor.SetPosition(x, y, z)
	kActor.MoveToNearestNavmeshLocation()
	Return kActor
EndFunction

FormList Function GetActorList(Int aiFaction, Int role)
	If aiFaction < 0 || aiFaction >= kActorBase.Length
		ASS_Util.Debug("ERROR: Invalid faction index " + aiFaction)
		Return None
	EndIf

	FormList list
	If role == 0
		list = kActorBase[aiFaction].pLead
	ElseIf role == 1
		list = kActorBase[aiFaction].pFirstFollow
	ElseIf role == 2
		list = kActorBase[aiFaction].pSecondFollow
	Else
		list = None
	EndIf
	If list == None || list.GetSize() <= 0
		ASS_Util.Debug("ERROR: Empty FormList for Faction:" + aiFaction + " Role:" + role)
		Return None
	EndIf
	Return list
EndFunction

Form Function GetRandomFactionNote(Int aiFaction)
	FormList noteList = None

	If aiFaction == ASS_Enum.EFactionRaider || aiFaction == ASS_Enum.EFactionTriggermen || aiFaction == ASS_Enum.EFactionForged || aiFaction == ASS_Enum.EFactionRustDevil || aiFaction == ASS_Enum.EFactionTrapper || aiFaction == ASS_Enum.EFactionOperator || aiFaction == ASS_Enum.EFactionPack || aiFaction == ASS_Enum.EFactionDisciple
		noteList = Assimilation_HitSquad_RaiderNote_List
	ElseIf aiFaction == ASS_Enum.EFactionGunner
		noteList = Assimilation_HitSquad_GunnerNote_List
	ElseIf aiFaction == ASS_Enum.EFactionChildrenOfAtom
		noteList = Assimilation_HitSquad_ChildrenOfAtomNote_List
	ElseIf aiFaction == ASS_Enum.EFactionAtomCat
		noteList = Assimilation_HitSquad_AtomCatNote_List
	ElseIf aiFaction == ASS_Enum.EFactionBrotherhoodOfSteel
		noteList = Assimilation_HitSquad_BrotherhoodOfSteelNote_List
	ElseIf aiFaction == ASS_Enum.EFactionHubologist
		noteList = Assimilation_HitSquad_HubologistNote_List
	ElseIf aiFaction == ASS_Enum.EFactionInstitute
		noteList = Assimilation_HitSquad_InstituteNote_List
	ElseIf aiFaction == ASS_Enum.EFactionMinutemen
		noteList = Assimilation_HitSquad_MinutemenNote_List
	ElseIf aiFaction == ASS_Enum.EFactionRailroad
		noteList = Assimilation_HitSquad_RailroadNote_List
	ElseIf aiFaction == ASS_Enum.EFactionMutant
		noteList = Assimilation_HitSquad_SuperMutantNote_List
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
