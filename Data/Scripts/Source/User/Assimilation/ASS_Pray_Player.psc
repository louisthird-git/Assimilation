Scriptname Assimilation:ASS_Pray_Player extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Idle Property DLC03CoAGenericPraise Auto Const Mandatory
		{the pray animation}
	Idle Property DLC03CoAConfessorPraise Auto Const Mandatory
		{the confessor pray animation}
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
	If Utility.RandomInt(0,1) == 0
		PlayerRef.PlayIdle(DLC03CoAGenericPraise)
	Else
		PlayerRef.PlayIdle(DLC03CoAConfessorPraise)
	EndIf		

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



