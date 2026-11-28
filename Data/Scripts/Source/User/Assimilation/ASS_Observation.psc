Scriptname Assimilation:ASS_Observation extends Quest
	{This script will have 1-3 actors from their Assimilated faction follow the player around to make the player nervous}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
EndGroup

Bool bInitialized = False
Bool bStopping = False

Int iObservationTimerId = 1 Const

; ======================================== EVENTS

Event OnQuestInit()
	If bInitialized || bStopping
		Return
	EndIf

	bInitialized = True
	ASS_Util.Debug(GetName() + ": Init -- Stopping:" + bStopping)
EndEvent

Event OnQuestShutdown()
	If bStopping
		Return
	EndIf

	bStopping = True
EndEvent

; ======================================== START LOGIC

Function StartObservationQuest()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip start. Quest is stopping.")
		Return
	EndIf

	Bool bEnable = ASS_Util.BoolSetting("bEnable:General")
	Bool bRunning = IsRunning()
	Float fHours = ASS_Util.FloatSetting("fObservationHours:Retribution")

	If !bEnable || bRunning || fHours <= 0.0
		ASS_Util.Debug(GetName() + ": Skip Observation due to settings. Enable:" + bEnable + " Running:" + bRunning + " Hours:" + fHours)
		Return
	EndIf

	Bool bStarted = Start()
	ASS_Util.Debug(GetName() + ": Attempted to start Observation quest, success? " + bStarted)

	If !ASS_Util.WaitForQuestToStart(Self)
		ASS_Util.Debug(GetName() + ": ERROR: Observation quest did not fully initialize.")
	Else
		ASS_Util.DetailedDebug(GetName() + ": Observation quest was started.")
	EndIf
EndFunction

; ======================================== OBSERVATION TIMER

Function Observe()
	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Skip observe. Quest is stopping.")
		Return
	EndIf

	Float fHours = ASS_Util.FloatSetting("fObservationHours:Retribution")

	If fHours > 0.0
		ASS_Util.DetailedDebug(GetName() + ": Starting GameTime timer for " + fHours + " hours.")
		StartTimerGameTime(fHours, iObservationTimerId)
	Else
		StopQuest()
	EndIf
EndFunction

Event OnTimerGameTime(Int aiTimerID)
	If aiTimerID != iObservationTimerId
		Return
	EndIf

	If bStopping
		ASS_Util.DetailedDebug(GetName() + ": Timer fired but quest is stopping.")
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Observation timer complete.")
	StopQuest()
EndEvent

; ======================================== STOP

Function StopQuest()
	SetStage(100)
EndFunction
