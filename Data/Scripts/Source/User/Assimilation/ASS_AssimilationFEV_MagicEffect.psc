Scriptname Assimilation:ASS_AssimilationFEV_MagicEffect extends activemagiceffect

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
EndGroup

Group ModAssets
	Int Property MagicEffectDuration Auto Const
		{The duration of the magic effect}
	EffectShader property MagicEffectShader Auto Const
		{The Effect Shader we want}
EndGroup

Float fOriginalScale = 1.0
Float fNewScale = 1.0

; ======================================== EVENTS

Event OnEffectStart(Actor Target, Actor Caster)
	ASS_Util.DetailedDebug("FEV: Scale & Color Magic Effect Start")
	MagicEffectShader.play(Target, MagicEffectDuration)
	fNewScale = ASS_Util.BoundedFloatSetting("fFEVBodyScale:Areas", 1.0, 1.5)
	If fNewScale > 1.0
		fOriginalScale = Target.GetScale()
		If fOriginalScale < fNewScale ; assure not already bigger than desired scale
			Target.SetScale(fNewScale)
		EndIf
	EndIf
EndEvent

Event OnEffectFinish(Actor Target, Actor Caster)
	ASS_Util.DetailedDebug("FEV: Scale & Color Magic Effect Stop")
	MagicEffectShader.stop(Target)
	If fNewScale > 1.0
		Float fCurrentScale = Target.GetScale()
		If fCurrentScale == fNewScale ; assure scale was not changed
			Target.SetScale(fOriginalScale)
		EndIf
	EndIf
EndEvent
