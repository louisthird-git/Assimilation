Scriptname Assimilation:ASS_FaceHealScript extends activemagiceffect
	{Heal face damage}

Group ModScripts
	Assimilation:ASS_Face Property ASS_Face Auto Const Mandatory
		{Face script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	If akTarget == PlayerRef
		ASS_Face.HealDamage(1)
	EndIf
EndEvent