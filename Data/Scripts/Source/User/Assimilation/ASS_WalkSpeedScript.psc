Scriptname Assimilation:ASS_WalkSpeedScript extends activemagiceffect

Group ModAssets
	Perk Property AssimilationBodyObesePerk Auto Const Mandatory
	Perk Property AssimilationBodyFatPerk Auto Const Mandatory
	Perk Property AssimilationBodyChubbyPerk Auto Const Mandatory
EndGroup

Group GameAssets
	ActorValue Property Speedmult Auto Const Mandatory
		{the in-game speed multiplier}
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	If akTarget == PlayerRef
		If akTarget.HasPerk(AssimilationBodyObesePerk)
			akTarget.SetValue(Speedmult, 70)
		ElseIf akTarget.HasPerk(AssimilationBodyFatPerk)
			akTarget.SetValue(Speedmult, 80)
		ElseIf akTarget.HasPerk(AssimilationBodyChubbyPerk)
			akTarget.SetValue(Speedmult, 90)
		Else
			akTarget.SetValue(Speedmult, 100)
		EndIf
	EndIf
EndEvent