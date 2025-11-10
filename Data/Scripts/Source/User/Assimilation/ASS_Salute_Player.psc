Scriptname Assimilation:ASS_Salute_Player extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Idle Property BOS_Salute Auto Const Mandatory
		{the salute animation}
	Idle Property RaiderSheath Auto Const Mandatory
		{the weapon sheath animation}
	Idle Property IdleStop Auto Const Mandatory
		{the idle stop animation}
EndGroup

Event OnAliasInit()
	Bool bSneaking = PlayerRef.IsSneaking()
	If bSneaking
		PlayerRef.StartSneaking()   ; StartSneaking() is a toggle
	EndIf

	Bool bWeaponDrawn = PlayerRef.IsWeaponDrawn()
	Weapon equippedWeapon
	If bWeaponDrawn
		equippedWeapon = PlayerRef.GetEquippedWeapon()
		PlayerRef.PlayIdle(RaiderSheath)
		PlayerRef.UnequipItem(equippedWeapon, false, true)
	EndIf

	PlayerRef.PlayIdle(IdleStop)
	PlayerRef.PlayIdle(BOS_Salute)

	Utility.Wait(2.0)

	PlayerRef.PlayIdle(IdleStop)

	If bWeaponDrawn
		PlayerRef.EquipItem(equippedWeapon, false, true)
		PlayerRef.DrawWeapon()
	EndIf

	If bSneaking && !PlayerRef.IsSneaking()
		PlayerRef.StartSneaking()   ; StartSneaking() is a toggle
	EndIf
EndEvent


