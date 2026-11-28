Scriptname Assimilation:ASS_FEV extends Quest
	{Forced Evolutionary Virus change script}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Messages script}
	Assimilation:ASS_Body Property ASS_Body Auto Const Mandatory
		{Body script}
	Assimilation:ASS_HotKeys Property ASS_HotKeys Auto Const Mandatory
		{HotKeys script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
EndGroup

Group ModAssets
	Perk Property AssimilationFEVPerk Auto Const Mandatory
		{FEV Perk}
EndGroup

Int iFEVTimerId = 24601

; ======================================== EVENTS

Event OnTimer(int aiTimerID)
	If aiTimerID == iFEVTimerId
		ASS_Util.DetailedDebug("FEV: Removing FEV Perk")
		PlayerRef.RemovePerk(AssimilationFEVPerk)
	EndIf
EndEvent

; ======================================== AFFECT

Function Update()
	; nothing to do for now
EndFunction

Function AffectFaction(Int aiFaction, Actor akActor)
	If ASS_Util.InvalidFaction(aiFaction, "FEV.AffectFaction")
		Return
	EndIf

	If akActor != None && akActor.IsDead()
		ASS_Util.DetailedDebug("FEV: Skip affecting player as actor is dead")
		Return
	EndIf

	If ASS_Util.BoolSetting("bFEVBodyMuscular:Areas")
		ASS_Util.DetailedDebug("FEV: Making Actor body muscular")
		ASS_Body.FEVBody(PlayerRef)
	Else
		ASS_Util.DetailedDebug("FEV: Player selected not to make the Actor body muscular")
	EndIf

	ASS_Util.DetailedDebug("FEV: Morphing Actor muscular sliders")
	Float fBodyPercent = (ASS_Util.BoundedIntSetting("iFEVBodyPercent:Areas", 100, 200) as Float) / 100.0
	ASS_Body.FEVMorph(PlayerRef, fBodyPercent)

	; give player a perk to make them more powerful and remove it later via Timer
	If !PlayerRef.HasPerk(AssimilationFEVPerk)
		Int i = ASS_Util.BoundedIntSetting("iFEVDuration:Areas", 0, 60)
		If i > 0
			ASS_Util.DetailedDebug("FEV: Adding FEV Perk")
			PlayerRef.AddPerk(AssimilationFEVPerk)
			StartTimer(i * 60, iFEVTimerId)
		EndIf
	Else
		ASS_Util.DetailedDebug("FEV: Actor already has FEV Perk")
	EndIf

	ASS_API.SFEVC(aiFaction, akActor)

	If ASS_Util.BoolSetting("bAreaNotifications:General")
		ASS_Message.Show(114)
	EndIf
EndFunction
