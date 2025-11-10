Scriptname Assimilation:ASS_SkinHealScript extends activemagiceffect
	{Heal skin damage}

Group ModScripts
	Assimilation:ASS_Skin Property ASS_Skin Auto Const Mandatory
		{Skin script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	If akTarget == PlayerRef
		ASS_Skin.HealDamage(1)
	EndIf
EndEvent