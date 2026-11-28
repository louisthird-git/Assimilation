Scriptname Assimilation:ASS_Teleport extends Quest
	{Handles the teleport sequence for the Relay Prototype package. Activated by the MiscItem/quest.}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
EndGroup

Group TeleportAssets
	ReferenceAlias Property TeleportTargetRef Auto Const Mandatory
	Idle Property TeleportInIdle Auto Const Mandatory
	Idle Property TeleportOutIdle Auto Const Mandatory
	Idle Property StopOutIdle Auto Const Mandatory
	Idle Property StopInIdle Auto Const Mandatory
	Explosion Property TeleportOutPlayerFXExplosion Auto Const Mandatory
	Explosion Property TeleportInPlayerFXExplosion Auto Const Mandatory
	Message Property TeleportMessage Auto Const
	Message Property FailedTeleportMessage Auto Const
	Float Property ScriptTimeout Auto Const Mandatory
	Float Property FadeOutTime Auto Const Mandatory
	Float Property PreFadeOutDelayTime Auto Const Mandatory
	Float Property FadeInTime Auto Const Mandatory
	Float Property PreFadeInDelayTime Auto Const Mandatory
	Float Property DelayTime Auto Const Mandatory
EndGroup

Bool bInitialized = False
Bool bStopping = False

; ================================================== EVENTS

Event OnQuestInit()
	If bInitialized || bStopping
		Return
	EndIf
	bInitialized = True

	ASS_Util.DetailedDebug("ASS_Teleport: Quest started, executing teleport sequence")
	StartTimer(ScriptTimeout, 99) ; 99 = failsafe timer ID
	DoTeleport()
EndEvent

Event OnQuestShutdown()
	If bStopping
		Return
	EndIf
	bStopping = True
EndEvent

Event OnTimer(int aiTimerID)
	If aiTimerID == 99
		ASS_Util.Debug("ASS_Teleport: Failsafe timer triggered, stopping quest to prevent stuck state")
		Stop()
	EndIf
EndEvent

; ================================================== UTILITY

Function ShowTeleportMessage()
	If TeleportMessage
		TeleportMessage.Show()
	Else
		ASS_Util.DetailedDebug("ASS_Teleport: No teleport message assigned")
	EndIf
EndFunction

Function ShowFailedTeleportMessage()
	If FailedTeleportMessage
		FailedTeleportMessage.Show()
	Else
		ASS_Util.DetailedDebug("ASS_Teleport: No failed teleport message assigned")
	EndIf
EndFunction

Function DoTeleport()
	If bStopping
		ASS_Util.Debug("ASS_Teleport: Skipping teleport. Quest was already stopping.")
		Return
	EndIf

	If PlayerRef == None
		ASS_Util.Debug("ASS_Teleport: ERROR - PlayerRef is None, aborting teleport")
		ShowFailedTeleportMessage()
		Return
	EndIf

	If TeleportTargetRef == None || TeleportTargetRef.GetRef() == None
		ASS_Util.Debug("ASS_Teleport: ERROR - TeleportTargetRef is None, aborting teleport")
		ShowFailedTeleportMessage()
		Return
	EndIf

	ASS_Util.DetailedDebug("ASS_Teleport: Teleporting player to target")
	ShowTeleportMessage()

	; Play out idle
	If TeleportOutIdle
		PlayerRef.PlayIdle(TeleportOutIdle)
	EndIf

	; Play out explosion
	ObjectReference TeleportOutRef = None
	If TeleportOutPlayerFXExplosion
		TeleportOutRef = PlayerRef.PlaceAtMe(TeleportOutPlayerFXExplosion)
	EndIf

	; allow teleport out idle and explosion to play
	Utility.Wait(DelayTime)

	; Fade out
	Game.FadeOutGame(true, false, PreFadeOutDelayTime, FadeOutTime)

	; Stop out idle
	If StopOutIdle
		PlayerRef.PlayIdle(StopOutIdle)
	EndIf

	; Move player
	PlayerRef.MoveTo(TeleportTargetRef.GetRef())

	; Fade in
	Game.FadeOutGame(false, false, PreFadeInDelayTime, FadeInTime)

	; Play in idle
	If TeleportInIdle
		PlayerRef.PlayIdle(TeleportInIdle)
	EndIf

	; Play in explosion
	ObjectReference TeleportInRef = None
	If TeleportInPlayerFXExplosion
		TeleportInRef = PlayerRef.PlaceAtMe(TeleportInPlayerFXExplosion)
	EndIf

	; allow teleport in idle and explosion to play
	Utility.Wait(DelayTime)

	; Stop in idle
	If StopInIdle
		PlayerRef.PlayIdle(StopInIdle)
	EndIf

	ASS_Util.DetailedDebug("ASS_Teleport: Teleport complete")

	; cleanup the references
	If TeleportOutRef
		TeleportOutRef.Delete()
		TeleportOutRef = None
	EndIf
	If TeleportInRef
		TeleportInRef.Delete()
		TeleportInRef = None
	EndIf

	; Cancel the timer as script is stopping
	CancelTimer(99)

	; End quest since teleport is done
	Stop()
EndFunction