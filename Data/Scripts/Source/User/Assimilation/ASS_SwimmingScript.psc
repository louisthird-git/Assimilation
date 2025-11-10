Scriptname Assimilation:ASS_SwimmingScript extends activemagiceffect

Group ModScripts
	Assimilation:ASS_Body Property ASS_Body Auto Const Mandatory
		{Body script}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	ASS_Body.ThinSwim(akTarget)
EndEvent