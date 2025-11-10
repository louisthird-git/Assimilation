Scriptname Assimilation:ASS_HelpMail_TeleportPackageScript extends ObjectReference
	{Script attached to the Relay Prototype MiscItem, triggers daily teleport quest}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_HelpMail Property ASS_HelpMail Auto Const Mandatory
		{Help Mail script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Quest Property TeleportHelperQuest Auto Const Mandatory
		{the quest that actually performs the teleport}
EndGroup

Group ScriptSettings
	Float Property TeleportCooldown Auto Const Mandatory
		{Cooldown in in-game days between teleport activations, default 1.0}
	Float Property TeleportInterval Auto Const Mandatory
		{check for teleport activations, default 60.0}
EndGroup

Float LastTeleportTime = -1.0
Bool TimerActive = False

; ================================================== EVENTS

Event OnContainerChanged(ObjectReference akNewContainer, ObjectReference akOldContainer)
	If akNewContainer == PlayerRef
		ASS_Util.DetailedDebug("Teleport device picked up by player.")
		StartTeleportTimer()
	ElseIf akOldContainer == PlayerRef
		ASS_Util.DetailedDebug("Teleport device removed from player inventory.")
		StopTeleportTimer()
	EndIf
EndEvent

Event OnTimer(int aiTimerID)
	If aiTimerID == 1
		CheckTeleportTrigger()
	EndIf
EndEvent

; ================================================== FUNCTIONS

Function StartTeleportTimer()
	If !TimerActive
		StartTimer(TeleportInterval, 1)
		TimerActive = True
	EndIf
EndFunction

Function StopTeleportTimer()
	If TimerActive
		CancelTimer(1)
		TimerActive = False
	EndIf
EndFunction

Function CheckTeleportTrigger()
	If !TimerActive
		ASS_Util.DetailedDebug("Teleport timer is not active.")
		Return
	EndIf
	If PlayerRef.GetItemCount(Self) <= 0
		ASS_Util.DetailedDebug("Teleport device is not in inventory.")
		Return
	EndIf
	Float currentTime = Utility.GetCurrentGameTime()
	If LastTeleportTime < 0.0 || (currentTime - LastTeleportTime) >= TeleportCooldown
		ASS_Util.DetailedDebug("Teleport device activating teleport quest.")
		TeleportHelperQuest.Start()
		LastTeleportTime = currentTime
	EndIf
EndFunction
