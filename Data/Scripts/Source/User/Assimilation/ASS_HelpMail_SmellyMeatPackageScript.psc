Scriptname Assimilation:ASS_HelpMail_SmellyMeatPackageScript extends ObjectReference Const
	{This script will control starting and stopping of the predator quest as it comes in and out of the player possesion. 
	 It also handles enabling when dropped into the world and disabling while in containers.}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utility script}
	Assimilation:ASS_Predator Property ASS_Predator Auto Const Mandatory
		{predator script}
EndGroup

Group ModAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Quest Property PredatorQuest Auto Const Mandatory
		{the predator quest}
	Float Property SameCellDistance Auto Const Mandatory
		{the distance where the item is considered near the player usually 2000.0}
EndGroup

; ======================================== EVENTS

Event OnContainerChanged(ObjectReference akNewContainer, ObjectReference akOldContainer)
	If akNewContainer == PlayerRef
		; in player inventory -- keep hidden
		Self.DisableNoWait()
		StartQuest()
	ElseIf akNewContainer == None
		; dropped in the world -- make visible
		Self.Enable()
		StartQuest()
	Else
		; in some other container -- hide and stop
		Self.DisableNoWait()
		StopQuest()
	EndIf
EndEvent

Event OnLoad()
	; Only activate if in player’s inventory, or dropped close to the player
	If GetContainer() == PlayerRef
		Self.DisableNoWait()
		StartQuest()
	ElseIf (GetContainer() == None) && (IsNearPlayer())
		Self.Enable()
		StartQuest()
	EndIf
EndEvent

Event OnUnload()
	; stop if unloaded and not in player inventory
	If GetContainer() != PlayerRef
		StopQuest()
	EndIf
EndEvent

; ======================================== UTILITY

Bool Function IsNearPlayer()
	; True if in the same parent cell, or within ~2000 units (~20m) of the player
	If GetParentCell() == PlayerRef.GetParentCell()
		Return True
	EndIf
	If GetDistance(PlayerRef) <= SameCellDistance
		Return True
	EndIf
	Return False
EndFunction

Function StartQuest()
	If PredatorQuest && !PredatorQuest.IsRunning()
		ASS_Util.DetailedDebug("SmellyMeat MiscItem: Starting AssimilationPredatorQuest")
		PredatorQuest.Start()
	EndIf
EndFunction

Function StopQuest()
	If PredatorQuest && PredatorQuest.IsRunning()
		ASS_Util.DetailedDebug("SmellyMeat MiscItem: Stopping AssimilationPredatorQuest")
		If ASS_Predator
			ASS_Predator.RequestStop()
		ElseIf PredatorQuest
			PredatorQuest.Stop()
		EndIf
	EndIf
EndFunction