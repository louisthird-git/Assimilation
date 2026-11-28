Scriptname Assimilation:ASS_ClosestBoss extends Quest
	{This quest will track the closest bosses and which ones are killed by the player then trigger retribution for them}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
		{Retribution script}
EndGroup

Group ModAssets
	RefCollectionAlias Property LocationBossAlias Auto Const Mandatory
		{Bosses from current player location}
	RefCollectionAlias Property ClosestBossAlias Auto Const Mandatory
		{Closest bosses to player}
	RefCollectionAlias Property ClosestEnemyAlias Auto Const Mandatory
		{Closest enemies to player}
	Int Property fPendingStopInterval Auto Const Mandatory
		{the interval for stopping the quest}
	Int Property iPendingStableRequired Auto Const Mandatory
		{the number of combat stops needed for stopping the quest}
EndGroup

Int iPendingStopTimerId = 3
Int iPendingStableCount
Bool bProcessed
Bool bPendingStop

Actor[] DeadList

; ======================================== EVENTS

Event OnQuestInit()
	ASS_Util.DetailedDebug(GetName() + ": Init")
	bProcessed = False
	DeadList = new Actor[0]
	ASS_Util.DetailedDebug(GetName() + ": DeadList initialized")
	DumpAliasCounts()
EndEvent

Event OnQuestShutdown()
	ASS_Util.DetailedDebug(GetName() + ": Shutdown, processing the dead.")
	ProcessDead()
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

Event OnTimer(Int aiTimerId)
	If aiTimerId == iPendingStopTimerId

		If Game.GetPlayer().IsInCombat()
			iPendingStableCount = 0
			ASS_Util.DetailedDebug(GetName() + ": Pending stop delayed, still in combat.")
			StartTimer(fPendingStopInterval, iPendingStopTimerId)
			Return
		EndIf

		iPendingStableCount += 1

		If iPendingStableCount < iPendingStableRequired
			ASS_Util.DetailedDebug(GetName() + ": Pending stop stabilizing (" + iPendingStableCount + "/" + iPendingStableRequired + ")")
			StartTimer(fPendingStopInterval, iPendingStopTimerId)
			Return
		EndIf

		ASS_Util.DetailedDebug(GetName() + ": Pending stop confirmed, stopping tracking.")

		iPendingStableCount = 0
		bPendingStop = False

		If IsRunning()
			Stop()
		EndIf

	EndIf
EndEvent

; ======================================== TIMER

Function StartPendingTimer()
	If bPendingStop
		ASS_Util.DetailedDebug(GetName() + ": StartPendingTimer skipped, already pending.")
		Return
	EndIf

	bPendingStop = True
	ASS_Util.DetailedDebug(GetName() + ": Starting pending stop timer.")

	CancelTimer(iPendingStopTimerId)
	StartTimer(fPendingStopInterval, iPendingStopTimerId)
EndFunction

Function StopPendingTimer()
	If !bPendingStop
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Stopping pending stop timer.")

	bPendingStop = False
	CancelTimer(iPendingStopTimerId)
EndFunction

; ======================================== TRACKING

Bool Function StartTracking()
	If IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": StartTracking skipped, already active.")
		Return False
	EndIf

	StopPendingTimer()

	Bool bStarted = Start()
	ASS_Util.DetailedDebug(GetName() + ": Attempted to start quest, success? " + bStarted)
	Return bStarted
EndFunction

Function StopTracking()
	StartPendingTimer()
EndFunction

Function DumpAliasCounts()
	ASS_Util.Debug(GetName() + ": Alias Counts: LocationBoss:" + LocationBossAlias.GetCount() + " ClosestBoss:" + ClosestBossAlias.GetCount() + " ClosestEnemy:" + ClosestEnemyAlias.GetCount())
EndFunction

Function ProcessDead()
	If bProcessed
		Return
	EndIf
	bProcessed = True

	Int n = DeadList.Length
	If n <= 0
		ASS_Util.DetailedDebug(GetName() + ": No dead, skipping processing.")
	Else
		ASS_Util.DetailedDebug(GetName() + ": Processing " + n + " dead.")
		Int i = 0
		While i < n
			Actor b = DeadList[i]
			If b != None
				ASS_Util.DetailedDebug(GetName() + ": Applying retribution for Actor:" + b)
				ASS_Retribution.StartRetribution(b)
			EndIf
			i += 1
		EndWhile
	EndIf
EndFunction

Function RegisterKill(Actor akVictim)
	If akVictim == None
		ASS_Util.DetailedDebug(GetName() + ": No Actor to register as kill")
		Return
	EndIf

	If DeadList == None
		DeadList = new Actor[0]
	Else
		If DeadList.Find(akVictim) >= 0
			ASS_Util.DetailedDebug(GetName() + ": Actor is already in list as kill")
			Return
		EndIf
	EndIf

	DeadList.Add(akVictim)
	ASS_Util.DetailedDebug(GetName() + ": Actor registered as killed: " + akVictim)
EndFunction
