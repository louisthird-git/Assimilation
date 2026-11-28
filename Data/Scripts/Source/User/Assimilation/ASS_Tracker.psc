Scriptname Assimilation:ASS_Tracker extends Quest Conditional
	{This quest will spawn NPCs that will track down a target}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utility helper script for logging, settings, etc}
EndGroup

Group Aliases
	ReferenceAlias Property Alias_Parcel Auto Const Mandatory
		{the parcel alias from the parent quest}
	ReferenceAlias Property TrackerTarget Auto Const Mandatory
		{the target reference NPCs track toward}
	RefCollectionAlias Property TrackerCollection Auto Const Mandatory
		{runtime collection of active trackers}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{player reference}
	Explosion Property TeleportFXExplosion Auto Const
		{optional effect played if actors teleport in}
	Explosion Property TeleportOutFXExplosion Auto Const
		{optional effect played if actors teleport out}
	Weather Property OverridingWeather Auto Const
		{optional override with this weather}
	FormList Property ExteriorSpawnList Auto Const
		{possible actors for exterior spawns}
	FormList Property InteriorSpawnList Auto Const
		{possible actors for interior spawns}
EndGroup

Group ModAssets
	Float Property RespawnCooldown Auto Const Mandatory
		{delay before a new wave spawns after cycle ends}
	Float Property CleanupCheckInterval Auto Const Mandatory
		{timer interval for cleanup and stuck evaluation loop}
	Int Property MaxPerWave Auto Const Mandatory
		{maximum trackers per wave}
	Float Property OutwardSearchStepInterval Auto Const Mandatory
		{time between outward search expansion steps}
	Int Property MaxOutwardTier Auto Const Mandatory
		{maximum outward search radius tier}
	Int Property MaxOutwardTierBehavior Auto Const Mandatory
		{the behavior at the highest search tier: 0 = Remain, 1 = Reduce}
	Int Property TierDespawnCount Auto Const Mandatory
		{the count of tier bumps when actors will despawn; 0 = Never}
	Int Property MaxScatterCleanupCycles Auto Const Mandatory
		{maximum cleanup loops before forced despawn}
	Float Property ScatterMinDistance Auto Const Mandatory
		{minimum distance required before deleting scattered trackers}
	Float Property SpawnMinDistance Auto Const Mandatory
		{minimum spawn radius from target}
	Float Property SpawnMaxDistance Auto Const Mandatory
		{maximum spawn radius from target}
	Float Property SpawnMinPlayerDistance Auto Const Mandatory
		{minimum distance from player when spawning}
	Int Property SpawnLOSAttempts Auto Const Mandatory
		{number of attempts to avoid player LOS during spawn placement}
	Float Property SpawnMinViewAngle Auto Const Mandatory
		{player forward view cone used for spawn avoidance}
	Int Property SpawnInBehavior Auto Const Mandatory
		{0 = Standard, 1 = Teleport}
	Float Property SpawnInDelayMin Auto Const Mandatory
		{min delay between spawn in}
	Float Property SpawnInDelayMax Auto Const Mandatory
		{max delay between spawn in}
	Int Property SpawnOutBehavior Auto Const Mandatory
		{0 = Standard, 1 = Teleport}
	Float Property SpawnOutDelayMin Auto Const Mandatory
		{min delay between spawn out}
	Float Property SpawnOutDelayMax Auto Const Mandatory
		{max delay between spawn out}
	Float Property OverridingWeatherDelay Auto Const Mandatory
		{delay before spawn after weather override}
EndGroup

Group ConditionalProperties
	Int Property TrackerState = 0 Auto Hidden Conditional
		{0 = Searching, 1 = Engaged, 2 = Outward Search, 3 = Scattering}
	Int Property OutwardSearchTier = 0 Auto Hidden Conditional
		{current outward search expansion tier}
EndGroup

Bool bInitialized = False
Bool bStopping = False
Bool bWeatherApplied = False

Int iSearchDirection = 1
Int iTierBumpCount = 0
Int iScatterCleanupCycles = 0

; =========================================================
; EVENTS
; =========================================================

Event OnQuestInit()
	If bInitialized || bStopping
		Return
	EndIf

	bInitialized = True

	If Alias_Parcel.GetRef() != None
		TrackerTarget.ForceRefTo(Alias_Parcel.GetRef())
		Spawn()
	Else
		CleanupAll()
		Stop()
	EndIf
EndEvent

Event OnTimer(Int aiTimerID)

	If aiTimerID == 1

		CleanupCheck()

		If TrackerCollection.GetCount() == 0
			CleanupAll()
			If bStopping
				Stop()
			Else
				StartRespawnTimer()
			EndIf
		Else
			StartCleanupTimer()
		EndIf

	ElseIf aiTimerID == 2

		ASS_Util.DetailedDebug(GetName() + ": Starting encounter cycle")
		Spawn()

	ElseIf aiTimerID == 3

		AdvanceOutwardSearch()

		If TrackerState == 2
			StartOutwardSearchTimer()
		EndIf

	EndIf
EndEvent

Event OnQuestShutdown()
	StopAllTimers()
	CleanupAll()
	ReleaseWeather()
	bStopping = False
	bInitialized = False
EndEvent

; =========================================================
; CYCLE CONTROL (NEW CORE BEHAVIOR)
; =========================================================

Function ReleaseWeather()
	If OverridingWeather && bWeatherApplied
		Weather.ReleaseOverride()
		bWeatherApplied = False
	EndIf
EndFunction

Function StartCleanupTimer()
	StopCleanupTimer()
	StartTimer(CleanupCheckInterval, 1)
EndFunction

Function StopCleanupTimer()
	CancelTimer(1)
EndFunction

Function StartRespawnTimer()
	If bStopping
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Cycle cooldown started (" + RespawnCooldown + ")")

	StopRespawnTimer()
	StartTimer(RespawnCooldown, 2)
EndFunction

Function StopRespawnTimer()
	CancelTimer(2)
EndFunction

Function StartOutwardSearchTimer()
	StopOutwardSearchTimer()
	StartTimer(OutwardSearchStepInterval, 3)
EndFunction

Function StopOutwardSearchTimer()
	CancelTimer(3)
EndFunction

Function StopAllTimers()
	StopCleanupTimer()
	StopRespawnTimer()
	StopOutwardSearchTimer()
EndFunction

; =========================================================
; SPAWN LOGIC
; =========================================================

Bool Function Spawn()
	If bStopping
		Return False
	EndIf

	TrackerState = 0
	OutwardSearchTier = 0
	iSearchDirection = 1
	iTierBumpCount = 0

	ObjectReference target = TrackerTarget.GetRef()
	Bool bDeleted = False
	If target
		bDeleted = target.IsDeleted()
	EndIf
	
	If TrackerCollection == None || target == None || bDeleted
		ASS_Util.DetailedDebug(GetName() + ": No collection or target. Collection:" + TrackerCollection + " Target:" + target + " Deleted:" + bDeleted)
		CleanupAll()
		Stop()
		Return False
	EndIf

	Int count = GetTrackersPerWave()

	FormList spawnList

	If PlayerRef.IsInInterior()
		spawnList = InteriorSpawnList
	Else
		spawnList = ExteriorSpawnList
	EndIf

	If spawnList == None || spawnList.GetSize() <= 0
		ASS_Util.DetailedDebug(GetName() + ": No spawn list available")
		CleanupAll()
		Stop()
		Return False
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Starting encounter cycle")

	If OverridingWeather
		OverridingWeather.ForceActive(True)
		bWeatherApplied = True
		If OverridingWeatherDelay > 0.0
			Utility.Wait(OverridingWeatherDelay)
		EndIf
	EndIf

	While count > 0

		ActorBase type = spawnList.GetAt(Utility.RandomInt(0, spawnList.GetSize() - 1)) as ActorBase
		Actor a = None
		If type
			a = target.PlaceAtMe(type, 1, False, True, True) as Actor
		EndIf

		If a
			Int tries = SpawnLOSAttempts
			Bool placed = False

			While tries > 0 && !placed

				Float angle = Utility.RandomFloat(0.0, 360.0)
				Float dist = Utility.RandomFloat(SpawnMinDistance, SpawnMaxDistance)

				Float xOff = dist * Math.Cos(angle)
				Float yOff = dist * Math.Sin(angle)

				a.MoveTo(target, xOff, yOff, 0.0, True)
				a.MoveToNearestNavmeshLocation()

				Float dPlayer = PlayerRef.GetDistance(a)
				Float heading = PlayerRef.GetHeadingAngle(a)

				If dPlayer >= SpawnMinPlayerDistance && Math.Abs(heading) > SpawnMinViewAngle
					placed = True
				EndIf

				tries -= 1
			EndWhile

			If !placed
				ASS_Util.DetailedDebug(GetName() + ": Failed spawn placement for Count:" + count + " Type:" + type)

				a.Disable()
				a.DeleteWhenAble()
			Else
				If SpawnActor(a)
					TrackerCollection.AddRef(a)
					a.EvaluatePackage()
				Else
					a.Disable()
					a.DeleteWhenAble()
				EndIf
			EndIf
		EndIf

		count -= 1
	EndWhile

	ReleaseWeather()

	If TrackerCollection.GetCount() > 0
		StartCleanupTimer()
		Return True
	Else
		StartRespawnTimer()
		Return False
	EndIf
EndFunction

; =========================================================
; ACTOR FX SPAWN / DESPAWN
; =========================================================

Bool Function SpawnActor(Actor a)
	If a == None
		Return False
	EndIf

	Float delay = Utility.RandomFloat(SpawnInDelayMin, SpawnInDelayMax)
	If delay > 0.0
		Utility.Wait(delay)
	EndIf

	If SpawnInBehavior == 1 && TeleportFXExplosion
		ASS_Util.DetailedDebug(GetName() + ": Teleport spawn FX")
		a.PlaceAtMe(TeleportFXExplosion)
		Utility.Wait(0.2)
	EndIf

	If a == None || a.IsDeleted()
		Return False
	EndIf

	a.Enable()
	Return True
EndFunction

Bool Function DespawnActor(Actor a)
	If a == None
		Return False
	EndIf

	Float delay = Utility.RandomFloat(SpawnOutDelayMin, SpawnOutDelayMax)
	If delay > 0.0
		Utility.Wait(delay)
	EndIf

	If SpawnOutBehavior == 1 && TeleportOutFXExplosion
		ASS_Util.DetailedDebug(GetName() + ": Teleport despawn FX")
		a.PlaceAtMe(TeleportOutFXExplosion)
		Utility.Wait(0.2)
	EndIf

	If a == None || a.IsDeleted()
		Return False
	EndIf

	a.Disable()
	a.DeleteWhenAble()
	Return True
EndFunction

; =========================================================
; CLEANUP / LOOP CONTROL
; =========================================================

Function CleanupCheck()
	If bStopping
		iScatterCleanupCycles += 1
		If iScatterCleanupCycles >= MaxScatterCleanupCycles
			ASS_Util.DetailedDebug(GetName() + ": Max scatter cleanup cycles reached")
			CleanupAll()
			Stop()
			Return
		EndIf
	EndIf

	If TrackerCollection == None
		Return
	EndIf

	Int i = TrackerCollection.GetCount() - 1

	While i >= 0

		Actor a = TrackerCollection.GetAt(i) as Actor

		If a

			If a.IsDead()
				TrackerCollection.RemoveRef(a)
				DespawnActor(a)

			ElseIf TrackerState == 3

				If !a.IsInCombat()

					Float dPlayer = PlayerRef.GetDistance(a)

					If dPlayer >= ScatterMinDistance
						TrackerCollection.RemoveRef(a)
						DespawnActor(a)
					EndIf

				EndIf

			EndIf
		EndIf

		i -= 1
	EndWhile
EndFunction

Function CleanupAll()
	If TrackerCollection == None
		Return
	EndIf

	StopAllTimers()

	Int i = TrackerCollection.GetCount() - 1
	While i >= 0
		ObjectReference a = TrackerCollection.GetAt(i)
		If a
			TrackerCollection.RemoveRef(a)
		EndIf
		DespawnActor(a as Actor)
		i -= 1
	EndWhile
EndFunction

; =========================================================
; OUTWARD SEARCH (UNCHANGED LOGIC)
; =========================================================

Function StartOutwardSearch(Int aiTier = 0)
	If bStopping
		Return
	EndIf

	TrackerState = 2
	OutwardSearchTier = aiTier

	iSearchDirection = 1
	iTierBumpCount = 0

	ForceAIEval()

	StartOutwardSearchTimer()
EndFunction

Function AdvanceOutwardSearch()
	If bStopping
		Return
	EndIf

	If TrackerState != 2
		Return
	EndIf

	If TierDespawnCount > 0 && iTierBumpCount >= TierDespawnCount
		ASS_Util.DetailedDebug(GetName() + ": Tier despawn count reached")
		Scatter()
		Return
	EndIf

	If iSearchDirection > 0

		If OutwardSearchTier < MaxOutwardTier
			OutwardSearchTier += 1
			iTierBumpCount += 1

		Else
			If MaxOutwardTierBehavior == 1
				iSearchDirection = -1

				If OutwardSearchTier > 0
					OutwardSearchTier -= 1
					iTierBumpCount += 1
				EndIf
			EndIf
		EndIf

	Else

		If OutwardSearchTier > 0
			OutwardSearchTier -= 1
			iTierBumpCount += 1

		Else
			iSearchDirection = 1

			If MaxOutwardTier > 0
				OutwardSearchTier += 1
				iTierBumpCount += 1
			EndIf
		EndIf

	EndIf

	ForceAIEval()
EndFunction

Function ForceAIEval()
	If TrackerCollection == None
		Return
	EndIf

	Int i = 0

	While i < TrackerCollection.GetCount()
		Actor a = TrackerCollection.GetAt(i) as Actor
		If a
			a.EvaluatePackage()
		EndIf
		i += 1
	EndWhile
EndFunction

; =========================================================
; UTIL
; =========================================================

Int Function GetTrackersPerWave()
	Float lvl = PlayerRef.GetLevel() as Float
	Float val = lvl / 10.0

	If val < 1.0
		val = 1.0
	EndIf

	If val > MaxPerWave
		val = MaxPerWave as Float
	EndIf

	Return val as Int
EndFunction

; =========================================================
; START AND STOP LOGIC
; =========================================================

Bool Function RequestStart()
	Bool bRunning = IsRunning()

	If bRunning || bStopping
		ASS_Util.Debug(GetName() + ": Skip start due to settings. Running:" + bRunning + " Stopping:" + bStopping)
		Return False
	EndIf

	Bool bStarted = Start()

	ASS_Util.Debug(GetName() + ": Attempted to start quest, success? " + bStarted)

	If !ASS_Util.WaitForQuestToStart(Self)
		ASS_Util.Debug(GetName() + ": ERROR: quest did not fully initialize.")
		bStopping = False
		bInitialized = False
		Return False
	Else
		ASS_Util.DetailedDebug(GetName() + ": quest was started.")
		Return True
	EndIf
EndFunction

Function RequestStop()
	If bStopping
		Return
	EndIf

	bStopping = True

	StopAllTimers()

	Scatter()
EndFunction

Function Scatter()
	TrackerState = 3
	OutwardSearchTier = 0
	iScatterCleanupCycles = 0

	ForceAIEval()

	StartCleanupTimer()
EndFunction
