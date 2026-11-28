Scriptname Assimilation:ASS_Greeting extends Quest
	{This script is attached to quests to help initiate the initial force greeting by the scene dialogue partner NPC}

Group ModScripts
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group GreetAssets
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{Partner Alias}
	Scene Property GreetingScene Auto Const Mandatory
		{Greeting Scene}
	Quest Property AssimilationPlayerDialogueQuest Auto Const Mandatory
		{Quest that checks if the player is in dialogue with another Actor}
	Int Property GreetingStage Auto Const Mandatory
		{the quest stage where greeting takes place}
EndGroup

Group GreetSettings
	Float Property WaitTime Auto Const Mandatory
		{the time waited before evaluating the partner AI package stack after verifying starting conditions, usually set to 0.1}
	Float Property RefreshInterval Auto Const Mandatory
		{the interval between verifying starting conditions, usually set to 0.1}
	Float Property TimeoutDuration Auto Const Mandatory
		{the timeout duration for the greeting, usually set to 30.0 or whatever makes sense for the scene}
	Float Property ForceGreetDistance Auto Const Mandatory
		{the minimum distance between the player and partner when the scene will ForceStart, should match the ForceGreetDistance in package}
	Bool Property DebugEnabled Auto Const Mandatory
		{is debugging enabled? set to true}
EndGroup

; ======================================== INTERNAL VARIABLES

Int iRefreshTimer = 1
Int iTimeoutTimer = 2
Bool bSceneStarted = False
Bool bTimeoutReached = False
Bool bInitialWait = False

; ======================================== CUSTOM EVENT

; USAGE:
; Assimilation:ASS_Greeting Property ASS_Greeting Auto Const Mandatory
; RegisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
; UnregisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
; Event Assimilation:ASS_Greeting.OnForceGreetTimeout(Assimilation:ASS_Greeting akSender, Var[] akArgs)
; EndEvent

CustomEvent OnForceGreetTimeout

Function SendTimeoutEvent()
	SendCustomEvent("OnForceGreetTimeout")
EndFunction

; ======================================== ENTRY POINT

Event OnQuestInit()
	Debug(GetName() + ": Starting Greeting Process")
	StartTimers()
EndEvent

; ======================================== TIMER CONTROL

Function StartTimers()
	StartRefreshTimer()
	StartTimeoutTimer()
EndFunction

Function CancelTimers()
	CancelRefreshTimer()
	CancelTimeoutTimer()
EndFunction

Function StartRefreshTimer()
	StartTimer(RefreshInterval, iRefreshTimer)
EndFunction

Function CancelRefreshTimer()
	CancelTimer(iRefreshTimer)
EndFunction

Function StartTimeoutTimer()
	StartTimer(TimeoutDuration, iTimeoutTimer)
EndFunction

Function CancelTimeoutTimer()
	CancelTimer(iTimeoutTimer)
EndFunction

; ======================================== TIMER EVENTS

Event OnTimer(Int aiTimerID)
	If aiTimerID == iRefreshTimer
		HandleRefresh()
	ElseIf aiTimerID == iTimeoutTimer
		HandleTimeout()
	EndIf
EndEvent

; ======================================== HANDLERS

Function HandleRefresh()
	If GetStage() != GreetingStage
		Debug(GetName() + ": Refresh stopped (not greeting stage)")
		CancelTimers()
		Return
	EndIf

	If bTimeoutReached
		Debug(GetName() + ": Refresh stopped (timeout reached)")
		CancelTimers()
		Return
	EndIf

	If GreetingScene.IsPlaying()
		bSceneStarted = true
	EndIf

	If bSceneStarted
		Debug(GetName() + ": Refresh stopped (scene started)")
		CancelTimers()
		Return
	EndIf

	Bool bReady = false
	Actor kActor = Alias_Partner.GetActorRef()

	If kActor == None
		Debug(GetName() + ": No partner found, waiting for next refresh")
	ElseIf kActor.IsInCombat()
		Debug(GetName() + ": Partner still in combat, skipping refresh")
		kActor.StopCombat()
		kActor.StopCombatAlarm()
		Weapon kWeapon = kActor.GetEquippedWeapon()
		If kWeapon
			kActor.UnequipItem(kWeapon)
		EndIf
	ElseIf IsPlayerInDialogue()
		Debug(GetName() + ": Player still in dialogue, skipping refresh")
	Else
		bReady = true
	EndIf

	If bReady
		If !bInitialWait
			bInitialWait = true
			Debug(GetName() + ": Partner ready, waiting initial time")
			Utility.Wait(WaitTime)
		EndIf

		Debug(GetName() + ": Player and Partner ready, evaluating greeting package")
		EvaluatePackage(kActor)
	EndIf

	StartRefreshTimer()
EndFunction

Function EvaluatePackage(Actor kActor)
	Package currentPackage = kActor.GetCurrentPackage()
	Debug(GetName() + ": Partner current package BEFORE EvaluatePackage: " + currentPackage)

	; try to clear the dialog camera before evaluation
	If Game.GetPlayer().GetDialogueTarget() != None
		Debug(GetName() + ": Clearing stuck dialogue camera to unblock force greet")
		Game.StopDialogueCamera()
	EndIf

	Utility.Wait(0.1)

	Debug(GetName() + ": Evaluating greeting package...")
	kActor.EvaluatePackage(True)

	Utility.Wait(0.1)

	; After evaluation diagnostics
	Package newPackage = kActor.GetCurrentPackage()
	Debug(GetName() + ": Current package AFTER evaluate: " + newPackage)
	If GreetingScene
		Debug(GetName() + ": AI state after eval - AIEnabled=" + kActor.IsAIEnabled() + " ScenePlaying=" + GreetingScene.IsPlaying())
	Else
		Debug(GetName() + ": WARNING: AI state after eval - AIEnabled=" + kActor.IsAIEnabled() + " ScenePlaying=None!")
	EndIf
	Debug(GetName() + ": Dialogue target: " + Game.GetPlayer().GetDialogueTarget())

	; force small AI reset if still idle
	If newPackage == currentPackage && GreetingScene && !GreetingScene.IsPlaying()
		Debug(GetName() + ": Package unchanged after evaluate, forcing small AI reset")
		kActor.SetRestrained(True)
		Utility.Wait(0.1)
		kActor.SetRestrained(False)
	EndIf

	If GreetingScene && !GreetingScene.IsPlaying() && Game.GetPlayer().GetDistance(kActor) <= ForceGreetDistance
		GreetingScene.ForceStart()
	EndIf
EndFunction

Function NudgeAI(Actor akActor)
	; Briefly reset AI state
	akActor.SetRestrained(True)
	Utility.Wait(0.1)
	akActor.SetRestrained(False)
EndFunction

Function NudgeCamera()
	Game.ForceFirstPerson()
	Utility.Wait(0.1)
	Game.ForceThirdPerson()
EndFunction

Function HandleTimeout()
	If bSceneStarted
		Debug(GetName() + ": Scene already started, ignoring timeout")
		Return
	EndIf
	bTimeoutReached = True
	Debug(GetName() + ": Force greet timeout reached after " + TimeoutDuration)
	CancelTimers()
	SendTimeoutEvent()
EndFunction

; ======================================== PLAYER DIALOGUE CHECK

Bool Function IsPlayerInDialogue()
	If AssimilationPlayerDialogueQuest
		Bool bTalking = AssimilationPlayerDialogueQuest.Start()
		AssimilationPlayerDialogueQuest.Stop()
		Debug(GetName() + ": Player in dialogue: " + bTalking)
		Return bTalking
	Else
		Debug(GetName() + ": Player NOT in dialogue")
		Return False
	EndIf
EndFunction

; ======================================== DEBUG UTILITY

Function Debug(String s)
	If DebugEnabled
		ASS_API.DetailedDebug(s)
	EndIf
EndFunction

; ======================================== EXTERNAL NOTIFY

Function NotifySceneStarted()
	Debug(GetName() + ": Scene started, stopping timers")
	bSceneStarted = True
	CancelTimers()
EndFunction