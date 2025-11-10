Scriptname Assimilation:ASS_NoiseScript extends activemagiceffect

Group GameAssets
	Actor Property PlayerRef Auto Const
		{the player}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	PlayerRef.CreateDetectionEvent(PlayerRef, 1000000000)
EndEvent

