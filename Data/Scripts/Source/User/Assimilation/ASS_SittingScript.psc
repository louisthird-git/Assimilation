Scriptname Assimilation:ASS_SittingScript extends activemagiceffect
	{Creates a sitting furniture marker reference and has player use it}

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	Furniture Property FurnitureStatic Auto Const Mandatory
		{The furniture}
	Idle Property IdleStop Auto Const
		{Idle animation flavor}
EndGroup

ObjectReference FurnitureRef
ObjectReference GetUpRef

Event OnEffectStart(Actor akTarget, Actor akCaster)
	If akTarget == PlayerRef
		AddFurniture()
	EndIf
EndEvent

Event OnEffectFinish(Actor akTarget, Actor akCaster)
	If akTarget == PlayerRef

		PlayerRef.PlayIdle(IdleStop)

		RemoveFurniture()
	EndIf
EndEvent

Event OnPlayerWaitStart(Float afWaitStartTime, Float afDesiredWaitEndTime)
	GetUpRef = PlayerRef.PlaceAtMe(FurnitureStatic)
	If GetUpRef
		Utility.Wait(0.1)
		PlayerRef.MoveTo(GetUpRef)
		RemoveFurniture()
		FurnitureRef = GetUpRef
		GetUpRef = None
	EndIf
EndEvent

Event Actor.OnGetUp(Actor akTarget, ObjectReference akFurniture)
	If akTarget == PlayerRef && akFurniture == FurnitureRef
		RemoveFurniture()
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
		RegisterForPlayerWait()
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