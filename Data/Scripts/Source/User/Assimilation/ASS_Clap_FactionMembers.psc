Scriptname Assimilation:ASS_Clap_FactionMembers extends RefCollectionAlias

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Dependencies script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
EndGroup

Group ModAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Event OnAliasInit()
	; reward if player claps near a member busy with sex or one they've never talked to
	Int n = GetCount()
	Bool bDone = false
	Int i = 0
	Actor a
	While !bDone && i < n
		a = GetAt(i) as Actor
		If ASS_Deps.IsActorBusy(a)
			ASS_Message.Show(166)
			ASS_Faction.UpdateRepSupport()
			If ASS_Util.BoolSetting("bEnableXp:General")
				Int xp = ASS_Util.IntSetting("iSupportXp:General")
				If xp > 0
					Game.RewardPlayerXP(xp)
				EndIf
			EndIf
			bDone = true
		EndIf
		i += 1
	EndWhile
EndEvent