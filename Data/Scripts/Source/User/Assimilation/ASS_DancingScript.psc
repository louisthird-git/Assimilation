Scriptname Assimilation:ASS_DancingScript extends activemagiceffect
	{Has player use dancing idle}

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	Idle Property IdleMagnoliaSong05 Auto Const Mandatory
		{The dancing idle}
	Idle Property IdleStop Auto Const Mandatory
		{The stop idle}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	If akTarget == PlayerRef
		PlayerRef.PlayIdle(IdleStop)
		PlayerRef.PlayIdle(IdleMagnoliaSong05)
	EndIf
EndEvent

Event OnEffectFinish(Actor akTarget, Actor akCaster)
	If akTarget == PlayerRef
		PlayerRef.PlayIdle(IdleStop)
	EndIf
EndEvent
