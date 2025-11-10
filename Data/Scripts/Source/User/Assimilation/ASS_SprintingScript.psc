Scriptname Assimilation:ASS_SprintingScript extends activemagiceffect

Group ModScripts
	Assimilation:ASS_Body Property ASS_Body Auto Const Mandatory
		{Body script}
EndGroup

Event OnEffectStart(Actor akTarget, Actor akCaster)
	ASS_Body.ThinSprint(akTarget)
EndEvent