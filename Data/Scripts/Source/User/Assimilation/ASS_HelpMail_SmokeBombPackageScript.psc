Scriptname Assimilation:ASS_HelpMail_SmokeBombPackageScript extends ObjectReference

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utility script}
EndGroup

Group ConfigurationVariables
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Explosion Property SmokeExplosion Auto Const Mandatory
		{Explosion object to spawn for smoke}
	Float Property SmokeInterval Auto Const Mandatory
		{Seconds between smoke puffs}
	Float Property MaxSmokeDuration Auto Const Mandatory
		{Total smoke duration before auto-stop (0 = unlimited)}
EndGroup

Bool IsSmoking = False
Float SmokeElapsed = 0.0

; ==================================== EVENTS

Event OnInit()
	ASS_Util.DetailedDebug("ASS_BadItem_SmokeScript.OnInit() called for " + Self)

	ObjectReference currentContainer = GetContainer()
	If currentContainer == PlayerRef
		ASS_Util.DetailedDebug("Item initialized in player inventory -> StartSmokingAtPlayer()")
		StartSmokingAtPlayer()
	ElseIf currentContainer == None
		ASS_Util.DetailedDebug("Item initialized in world -> StartSmokingAtSelf()")
		StartSmokingAtSelf()
	Else
		ASS_Util.DetailedDebug("Item initialized in non-player container -> no smoke")
		StopSmoking()
	EndIf
EndEvent

Event OnContainerChanged(ObjectReference akNewContainer, ObjectReference akOldContainer)
	ASS_Util.DetailedDebug("ASS_BadItem_SmokeScript.OnContainerChanged() from " + akOldContainer + " to " + akNewContainer)

	StopSmoking()

	If akNewContainer == PlayerRef
		ASS_Util.DetailedDebug("Now in player inventory -> StartSmokingAtPlayer()")
		StartSmokingAtPlayer()
	ElseIf akNewContainer == None
		ASS_Util.DetailedDebug("Now dropped into world -> StartSmokingAtSelf()")
		StartSmokingAtSelf()
	Else
		ASS_Util.DetailedDebug("Now in non-player container -> no smoke")
		StopSmoking()
	EndIf
EndEvent

Event OnTimer(Int aiTimerID)
	If !IsSmoking
		Return
	EndIf

	SmokeElapsed += SmokeInterval
	If MaxSmokeDuration > 0.0 && SmokeElapsed >= MaxSmokeDuration
		ASS_Util.DetailedDebug("MaxSmokeDuration reached -> StopSmoking()")
		StopSmoking()
		Return
	EndIf

	If aiTimerID == 1
		PlayerRef.PlaceAtMe(SmokeExplosion)
		ASS_Util.DetailedDebug("Placed smoke at player position")
		StartTimer(SmokeInterval, 1)

	ElseIf aiTimerID == 2
		Self.PlaceAtMe(SmokeExplosion)
		ASS_Util.DetailedDebug("Placed smoke at item position")
		StartTimer(SmokeInterval, 2)
	EndIf
EndEvent

; ======================================== SMOKE CONTROL

Function StartSmokingAtPlayer()
	If !IsSmoking
		IsSmoking = True
		SmokeElapsed = 0.0
		StartTimer(SmokeInterval, 1)
		ASS_Util.DetailedDebug("Started smoking (Player)")
	EndIf
EndFunction

Function StartSmokingAtSelf()
	If !IsSmoking
		IsSmoking = True
		SmokeElapsed = 0.0
		StartTimer(SmokeInterval, 2)
		ASS_Util.DetailedDebug("Started smoking (World)")
	EndIf
EndFunction

Function StopSmoking()
	If IsSmoking
		IsSmoking = False
		ASS_Util.DetailedDebug("Stopped smoking")
	EndIf
EndFunction
