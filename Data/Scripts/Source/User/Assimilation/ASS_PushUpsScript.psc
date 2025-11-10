Scriptname Assimilation:ASS_PushUpsScript extends activemagiceffect
	{Creates a push ups furniture marker reference and has player use it}

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	Furniture Property FurnitureStatic Auto Const Mandatory
		{The furniture}
	Idle Property IdleStop Auto Const
		{Idle animation flavor}
EndGroup

ObjectReference FurnitureRef

Event OnEffectStart(Actor akTarget, Actor akCaster)
	If akTarget == PlayerRef
		AddFurniture()
	EndIf
EndEvent

Event OnEffectFinish(Actor akTarget, Actor akCaster)
	If akTarget == PlayerRef
		If FurnitureRef
			RemoveFurniture()
		EndIf

		PlayerRef.PlayIdle(IdleStop)
	EndIf
EndEvent

Event Actor.OnGetUp(Actor akTarget, ObjectReference akFurniture)
	If akTarget == PlayerRef && akFurniture == FurnitureRef
		RemoveFurniture()
		UnregisterForRemoteEvent(PlayerRef, "OnGetUp")
	EndIf
EndEvent

Function AddFurniture()
	FurnitureRef = PlayerRef.PlaceAtMe(FurnitureStatic)
	If FurnitureRef
		If !Utility.IsInMenuMode() && PlayerRef.GetAnimationVariableBool("IsFirstPerson")
			Game.ForceThirdPerson()
		EndIf
		Utility.Wait(0.1)

		PlayerRef.PlayIdle(IdleStop)
		PlayerRef.MoveTo(FurnitureRef)

		RegisterForRemoteEvent(PlayerRef, "OnGetUp")
	EndIf
EndFunction

Function RemoveFurniture()
	If FurnitureRef
		Utility.Wait(0.1)
		FurnitureRef.Disable()
		FurnitureRef.Delete()
		FurnitureRef = None
	EndIf
EndFunction