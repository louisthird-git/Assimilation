Scriptname Assimilation:ASS_Predator extends Quest Conditional
	{This quest will spawn predators that will track down a target}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utility script}
EndGroup

Group Aliases
	ReferenceAlias Property Alias_Parcel Auto Const Mandatory
		{the parcel alias in the mail quest}
	ReferenceAlias Property PredatorTarget Auto Const Mandatory
		{the predator target alias the predators move toward in this predator quest}
	RefCollectionAlias Property PredatorCollection Auto Const Mandatory
		{the collection alias of predators in this predator quest}
EndGroup

Group Assets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	FormList Property PredatorSpawnList Auto Const Mandatory
		{list of possible predator types}
	Float Property RespawnCooldown Auto Const Mandatory
		{seconds until new wave}
	Float Property CleanupCheckInterval Auto Const Mandatory
		{seconds between cleanup checks}
	Int Property MaxPerWave Auto Const Mandatory
		{max enemies per wave}

	; outward search timing
	Float Property OutwardSearchStepInterval Auto Const Mandatory
		{seconds between outward search tier steps}
	Int Property MaxOutwardTier Auto Const Mandatory
		{max outward search tier index (e.g., 2 for close/med/far)}

	; spawn placement controls
	Float Property ScatterMinDistance Auto Const Mandatory
		{max distance from player to scatter predators}
	Float Property SpawnMinDistance Auto Const Mandatory
		{min distance from PredatorTarget to spawn predators}
	Float Property SpawnMaxDistance Auto Const Mandatory
		{max distance from PredatorTarget to spawn predators}
	Float Property SpawnMinPlayerDistance Auto Const Mandatory
		{min distance from Player to spawn predators}
	Int Property SpawnLOSAttempts Auto Const Mandatory
		{attempts to find a spawn position outside player LOS}
	Float Property SpawnMinViewAngle Auto Const Mandatory
		{How wide the player's vision cone is (degrees each side of forward)}
EndGroup

Group ConditionalProperties
	Int Property PredatorState = 0 Auto Hidden Conditional
		{PredatorState: 0 = Searching, 1 = Engaged, 2 = Outward Search, 3 = Scattering}
	Int Property OutwardSearchTier = 0 Auto Hidden Conditional
		{OutwardSearchTier: 0 = close, 1 = medium, 2 = far}
EndGroup

Bool bOutwardTimerActive = False

; ======================================== EVENTS

Event OnQuestInit()
	; If the parcel already exists, force the alias now
	If Alias_Parcel.GetRef() != None
		PredatorTarget.ForceRefTo(Alias_Parcel.GetRef())
		ASS_Util.DetailedDebug("PredatorQuest: Parcel found, spawning predators")
		SpawnPredators()
	Else
		ASS_Util.DetailedDebug("PredatorQuest: No parcel found, cleaning up and stopping quest")
		CleanupAllPredators()
		Stop()
	EndIf
EndEvent

Event OnTimer(Int aiTimerID)
	If aiTimerID == 1 ; cleanup loop
		ASS_Util.DetailedDebug("PredatorQuest: Running cleanup check")
		CheckPredatorsForCleanup()
		If PredatorCollection.GetCount() == 0
			ASS_Util.DetailedDebug("PredatorQuest: No predators remain, cleaning up and stopping quest")
			CleanupAllPredators()
			Stop()
		Else
			StartTimer(CleanupCheckInterval, 1)
		EndIf
	ElseIf aiTimerID == 2 ; respawn cooldown
		ASS_Util.DetailedDebug("PredatorQuest: Respawn cooldown expired, spawning new wave")
		SpawnPredators()
	ElseIf aiTimerID == 3 ; outward search tier step
		ASS_Util.DetailedDebug("PredatorQuest: Advancing outward search tier")
		AdvanceOutwardSearch()
		If PredatorState == 2
			StartTimer(OutwardSearchStepInterval, 3)
		Else
			bOutwardTimerActive = False
		EndIf
	EndIf
EndEvent

; Called by the engine when the quest is being shut down (safety net)
Event OnQuestShutdown()
	ASS_Util.DetailedDebug("PredatorQuest: OnQuestShutdown called — performing final scatter & cleanup")
	; attempt to scatter gracefully first
	ScatterPredators()
	; force final cleanup to avoid stray actors
	CleanupAllPredators()
EndEvent

; ======================================== QUEST STOP LOGIC

Function RequestStop()
	ASS_Util.DetailedDebug("PredatorQuest: RequestStop() called, scattering predators")
	ScatterPredators()
EndFunction

; ======================================== OUTWARD SEARCH TIER LOGIC

Function StartOutwardSearch(Int aiTier = 0)
	ASS_Util.DetailedDebug("PredatorQuest: Starting outward search at tier " + aiTier)
	If PredatorState != 2
		PredatorState = 2
	EndIf
	OutwardSearchTier = aiTier
	ForcePredatorAIEval()
	If !bOutwardTimerActive
		bOutwardTimerActive = True
		StartTimer(OutwardSearchStepInterval, 3)
	EndIf
EndFunction

Function AdvanceOutwardSearch()
	If PredatorState == 2
		If OutwardSearchTier < MaxOutwardTier
			OutwardSearchTier += 1
			ASS_Util.DetailedDebug("PredatorQuest: Outward search advanced to tier " + OutwardSearchTier)
			ForcePredatorAIEval()
		Else
			ASS_Util.DetailedDebug("PredatorQuest: Outward search reset to baseline")
			PredatorState = 0
			OutwardSearchTier = 0
			ForcePredatorAIEval()
		EndIf
	EndIf
EndFunction

; ======================================== UTILITY

Int Function GetPredatorsPerWave()
	Int result = Math.Min(Math.Max((PlayerRef.GetLevel() / 10), 1), MaxPerWave) as Int
	ASS_Util.DetailedDebug("PredatorQuest: Calculated " + result + " predators per wave")
	Return result
EndFunction

Function SpawnPredators()
	PredatorState = 0
	OutwardSearchTier = 0
	bOutwardTimerActive = False

	If PredatorCollection && PredatorSpawnList && PredatorTarget && PredatorTarget.GetRef()
		ObjectReference target = PredatorTarget.GetRef()
		Int count = GetPredatorsPerWave()
		ASS_Util.DetailedDebug("PredatorQuest: Spawning " + count + " predators near target " + target)
		Int index = Utility.RandomInt(0, PredatorSpawnList.GetSize() - 1)
		ActorBase predatorType = PredatorSpawnList.GetAt(index) as ActorBase
		While count > 0
			; spawn disabled so we can position them safely
			Actor predator = target.PlaceAtMe(predatorType, 1, False, True, True) as Actor
			If predator
				Int tries = SpawnLOSAttempts
				Bool found = False
				While tries > 0 && !found
					Float angle = Utility.RandomFloat(0.0, 360.0)
					Float dist = Utility.RandomFloat(SpawnMinDistance, SpawnMaxDistance)
					Float xOff = dist * Math.Cos(angle)
					Float yOff = dist * Math.Sin(angle)
					predator.MoveTo(target, xOff, yOff, 0.0, True)

					Float distanceFromPlayer = PlayerRef.GetDistance(predator)
					Float headingAngle = PlayerRef.GetHeadingAngle(predator)

					; require distance and not directly in player's forward view
					Bool farFromPlayer = (distanceFromPlayer >= SpawnMinPlayerDistance)
					Bool behindPlayer = (Math.Abs(headingAngle) > SpawnMinViewAngle)

					If farFromPlayer && behindPlayer
						found = True
					EndIf
					tries -= 1
				EndWhile

				; now safely enable and start AI
				predator.Enable()
				PredatorCollection.AddRef(predator)
				predator.EvaluatePackage()
				ASS_Util.DetailedDebug("PredatorQuest: Spawned predator " + predator + " of type " + predatorType)
			EndIf
			count -= 1
		EndWhile
	Else
		ASS_Util.DetailedDebug("PredatorQuest: Missing setup data, cleaning up and stopping quest")
		CleanupAllPredators()
		Stop()
	EndIf
EndFunction

Function ScatterPredators()
	If PredatorCollection
		PredatorState = 3
		OutwardSearchTier = 0
		bOutwardTimerActive = False
		ASS_Util.DetailedDebug("PredatorQuest: Scattering " + PredatorCollection.GetCount() + " predators")
		Int count = PredatorCollection.GetCount()
		Int i = 0
		While i < count
			Actor predator = PredatorCollection.GetAt(i) as Actor
			If predator
				If !predator.IsDead()
					predator.EvaluatePackage()
				Else
					PredatorCollection.RemoveRef(predator)
				EndIf
			EndIf
			i += 1
		EndWhile
		StartTimer(CleanupCheckInterval, 1)
	Else
		ASS_Util.DetailedDebug("PredatorQuest: Scatter called but no PredatorCollection, cleaning up and stopping quest")
		CleanupAllPredators()
		Stop()
	EndIf
EndFunction

Function CheckPredatorsForCleanup()
	If PredatorCollection
		Int alive = 0
		Int count = PredatorCollection.GetCount()
		Int i = 0
		While i < count
			Actor predator = PredatorCollection.GetAt(i) as Actor
			If predator
				If predator.IsDead()
					ASS_Util.DetailedDebug("PredatorQuest: Cleaning up dead predator " + predator)
					PredatorCollection.RemoveRef(predator)
				ElseIf PredatorState == 3
					If PlayerRef.GetDistance(predator) > ScatterMinDistance && !PlayerRef.HasDetectionLOS(predator)
						ASS_Util.DetailedDebug("PredatorQuest: Deleting scattered predator " + predator)
						predator.Disable()
						predator.Delete()
						PredatorCollection.RemoveRef(predator)
					EndIf
				Else
					alive += 1
				EndIf
			EndIf
			i += 1
		EndWhile
		If PredatorState < 3 && alive == 0
			ASS_Util.DetailedDebug("PredatorQuest: All predators cleared, scheduling respawn")
			StartTimer(RespawnCooldown, 2)
		EndIf
	Else
		ASS_Util.DetailedDebug("PredatorQuest: Cleanup called but no PredatorCollection, cleaning up and stopping quest")
		CleanupAllPredators()
		Stop()
	EndIf
EndFunction

Function ForcePredatorAIEval()
	If PredatorCollection
		ASS_Util.DetailedDebug("PredatorQuest: Forcing AI evaluation on all predators")
		Int count = PredatorCollection.GetCount()
		Int i = 0
		While i < count
			Actor predator = PredatorCollection.GetAt(i) as Actor
			If predator
				predator.EvaluatePackage()
			EndIf
			i += 1
		EndWhile
	Else
		ASS_Util.DetailedDebug("PredatorQuest: AI eval requested but no PredatorCollection, cleaning up and stopping quest")
		CleanupAllPredators()
		Stop()
	EndIf
EndFunction

; ======================================== CLEANUP (fail-safe)

Function CleanupAllPredators()
	ASS_Util.DetailedDebug("PredatorQuest: Performing final cleanup of all predators")
	If PredatorCollection
		While PredatorCollection.GetCount() > 0
			Actor predator = PredatorCollection.GetAt(0) as Actor
			If predator
				ASS_Util.DetailedDebug("PredatorQuest: Disabling and deleting predator " + predator)
				predator.Disable()
				predator.Delete()
			EndIf
			PredatorCollection.RemoveRef(predator)
		EndWhile
	EndIf
EndFunction