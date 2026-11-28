Scriptname Assimilation:ASS_HelpMail_AlarmPackageScript extends ObjectReference

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utility script}
EndGroup

Group ConfigurableVariables
	Actor Property PlayerRef Mandatory Const Auto
		{The player}
	Sound Property AlarmSound Mandatory Const Auto
		{Sound Descriptor (looping alarm)}
	Float Property DetectionInterval Mandatory Const Auto
		{Time between detection events (seconds) default 10.0}
	Int Property DetectionStrength Mandatory Const Auto
		{Detection strength default 1000000}
	Int Property DetectionDistance Mandatory Const Auto
		{Detection strength distance default 4096}
	Quest Property AssimilationHelpMailQuest Mandatory Const Auto
		{Reference to the Help Mail quest}
EndGroup

; ======================================== STATE VARIABLES

Bool isOutOfRange = False
Int soundID = 0
Int timerID = 1
Bool bInitialized = False

; ======================================== EVENTS

Event OnInit()
	If bInitialized
		ASS_Util.Debug(GetName() + ": ERROR: OnInit() was already called. Aborting.")
		Return
	EndIf
	bInitialized = True
	If PlayerRef == None || AssimilationHelpMailQuest == None || !AssimilationHelpMailQuest.IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Mail quest is not running. Aborting alarm.")
		Return
	EndIf
	ASS_Util.DetailedDebug(GetName() + ": Package initialized. Starting alarm.")
	AlarmStart()
	StartTimer(DetectionInterval, timerID)
EndEvent

Event OnTimer(Int aiTimerID)
	if aiTimerID != timerID
		return
	endif
	If !AssimilationHelpMailQuest.IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Help Mail quest stopped. Stopping alarm.")
		AlarmStop()
		Return
	EndIf
	AlarmDetection()
	If soundID != 0
		StartTimer(DetectionInterval, timerID)
	EndIf
EndEvent

Event OnContainerChanged(ObjectReference akNewContainer, ObjectReference akOldContainer)
	If akNewContainer == PlayerRef
		ASS_Util.DetailedDebug(GetName() + ": Package added to player inventory.")
	ElseIf akOldContainer == PlayerRef
		ASS_Util.DetailedDebug(GetName() + ": Package removed from player inventory.")
	EndIf
EndEvent

Event OnUnload()
	ASS_Util.DetailedDebug(GetName() + ": Alarm package unloaded. Stopping alarm.")
	AlarmStop()
EndEvent

; ======================================== UTILITY

Function AlarmStart()
	If AlarmSound != None && soundID == 0
		soundID = AlarmSound.Play(self)
		If soundID != 0
			ASS_Util.DetailedDebug(GetName() + ": Alarm sound started with ID: " + soundID)
		Else
			ASS_Util.DetailedDebug(GetName() + ": Alarm sound failed to play")
		EndIf
	Else
		ASS_Util.DetailedDebug(GetName() + ": AlarmSound not assigned.")
	EndIf
EndFunction

Function AlarmStop()
	If soundID != 0
		ASS_Util.DetailedDebug(GetName() + ": Stopping alarm.")
		Sound.StopInstance(soundID)  ; stops the sound with the given soundID
		soundID = 0
		CancelTimer(timerID)
	EndIf
EndFunction

Function AlarmDetection()
	If soundID == 0
		ASS_Util.DetailedDebug(GetName() + ": Alarm sound not playing so not triggering detection.")
		Return
	EndIf
	If PlayerWithinRangeOfPackage() || PlayerHasPackage()
		If isOutOfRange
			ASS_Util.DetailedDebug(GetName() + ": Player came back into range. Resuming detection.")
			isOutOfRange = false
		EndIf
		ASS_Util.DetailedDebug(GetName() + ": Triggering detection event.")
		self.CreateDetectionEvent(PlayerRef, DetectionStrength)
	Else
		If !isOutOfRange
			ASS_Util.DetailedDebug(GetName() + ": Player out of range. Pausing detection.")
			isOutOfRange = true
		EndIf
	EndIf
EndFunction

Bool Function PlayerWithinRangeOfPackage()
	Return PlayerRef.GetDistance(self) < DetectionDistance
EndFunction

Bool Function PlayerHasPackage()
	Return PlayerRef.GetItemCount(self) > 0  ; player will only ever have one package
EndFunction
