Scriptname Assimilation:ASS_HelpMail_RadiationPackageScript extends ObjectReference

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Group ModAssets
	EffectShader Property RadiationShader Auto Const
		{green shader on the irradiated item when in the world}
	Hazard Property RadiationHazard Auto Const
		{Hazard that radiates when rock is dropped}
	Perk Property RadiationPerk Auto Const
		{Hidden perk that applies Rads in inventory}
EndGroup

ObjectReference placedHazard

; ======================================== EVENTS

Event OnContainerChanged(ObjectReference akNewContainer, ObjectReference akOldContainer)
	; === Picked up by Player ===
	If akNewContainer == PlayerRef
		ASS_Util.DetailedDebug("Irradiated rock picked up by player.")
		RadiationShader.Stop(self)
		If !PlayerRef.HasPerk(RadiationPerk)
			PlayerRef.AddPerk(RadiationPerk)
		EndIf
		; remove hazard if one exists
		If placedHazard
			placedHazard.DisableNoWait()
			placedHazard.Delete()
			placedHazard = None
		EndIf

	; === Dropped into World ===
	ElseIf akOldContainer == PlayerRef && akNewContainer == None
		ASS_Util.DetailedDebug("Irradiated rock dropped into world.")
		RadiationShader.Play(self)
		If PlayerRef.HasPerk(RadiationPerk)
			PlayerRef.RemovePerk(RadiationPerk)
		EndIf
		If placedHazard == None
			; spawn hazard in world at rock’s position
			placedHazard = PlaceAtMe(RadiationHazard, 1, True, True)
			If placedHazard
				Float posX = GetPositionX()
				Float posY = GetPositionY()
				Float posZ = GetPositionZ() + 5.0 ; raise slightly for VFX
				placedHazard.MoveTo(None, posX, posY, posZ)
				placedHazard.SetMotionType(0, False) ; lock hazard in place
			EndIf
		Else
			; hazard already exists — move it to the rock
			ASS_Util.DetailedDebug("Hazard already exists, moving it to the rock.")
			placedHazard.MoveTo(self)
			placedHazard.SetMotionType(0, False)
		EndIf

	; === Given away or removed entirely ===
	ElseIf akOldContainer == PlayerRef
		ASS_Util.DetailedDebug("Irradiated rock removed from player, maybe given to an NPC or put in container.")
		If PlayerRef.HasPerk(RadiationPerk)
			PlayerRef.RemovePerk(RadiationPerk)
		EndIf
	EndIf
EndEvent

Event OnCellAttach()
	; Only act if the rock is in the world (not in inventory)
	If !IsInInventory()
		; Check if the placedHazard reference is valid and still exists in the world
		If placedHazard == None || !placedHazard.Is3DLoaded()
			ASS_Util.DetailedDebug("Irradiated rock loaded in world, spawning hazard.")
			placedHazard = PlaceAtMe(RadiationHazard, 1, True, True)
			If placedHazard
				; Position hazard slightly above the rock for VFX
				Float posX = GetPositionX()
				Float posY = GetPositionY()
				Float posZ = GetPositionZ() + 5.0
				placedHazard.MoveTo(None, posX, posY, posZ)
				placedHazard.SetMotionType(0, False) ; lock hazard in place
			EndIf
		Else
			; Hazard already exists and is valid, move it to the rock to ensure alignment
			ASS_Util.DetailedDebug("Hazard already exists on rock, repositioning if needed.")
			placedHazard.MoveTo(self)
			placedHazard.SetMotionType(0, False)
		EndIf
	EndIf
EndEvent

Event OnUnload()
	; clean up hazard when cell unloads
	If placedHazard
		ASS_Util.DetailedDebug("Irradiated rock cell unload: cleaning up hazard.")
		placedHazard.DisableNoWait()
		placedHazard.Delete()
		placedHazard = None
	EndIf
EndEvent

Bool Function IsInInventory()
	; check if the rock is currently in the player's inventory
	Return PlayerRef.GetItemCount(self) > 0
EndFunction