Scriptname Assimilation:ASS_TrackerItem extends ObjectReference Const
	{This script will control starting and stopping of a Tracker quest as this item comes in and out of the player possesion. 
	 It also handles enabling when dropped into the world and disabling while in containers.}

Group ModScripts
	Assimilation:ASS_Tracker Property ASS_Tracker Auto Const Mandatory
		{Tracker script}
EndGroup

Group ModAssets
	Float Property SameCellDistance Auto Const Mandatory
		{the distance where the item is considered near the player usually 2000.0}
EndGroup

; ======================================== EVENTS

Event OnContainerChanged(ObjectReference akNewContainer, ObjectReference akOldContainer)
	If akNewContainer == Game.GetPlayer()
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
	Actor akActor = Game.GetPlayer()
	; Only activate if in player’s inventory, or dropped close to the player
	If GetContainer() == akActor
		Self.DisableNoWait()
		StartQuest()
	ElseIf (GetContainer() == None) && (IsNearActor(akActor))
		Self.Enable()
		StartQuest()
	EndIf
EndEvent

Event OnUnload()
	; stop if unloaded and not in player inventory
	If GetContainer() != Game.GetPlayer()
		StopQuest()
	EndIf
EndEvent

; ======================================== UTILITY

Bool Function IsNearActor(Actor akActor)
	; True if in the same parent cell, or within ~2000 units (~20m) of the player
	If GetParentCell() == akActor.GetParentCell()
		Return True
	EndIf
	If GetDistance(akActor) <= SameCellDistance
		Return True
	EndIf
	Return False
EndFunction

Function StartQuest()
	ASS_Tracker.RequestStart()
EndFunction

Function StopQuest()
	ASS_Tracker.RequestStop()
EndFunction
