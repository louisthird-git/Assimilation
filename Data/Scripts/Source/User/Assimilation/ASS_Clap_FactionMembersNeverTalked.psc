Scriptname Assimilation:ASS_Clap_FactionMembersNeverTalked extends RefCollectionAlias

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
EndGroup

Event OnAliasInit()
	; reward if player claps near a faction member they've never talked to
	If GetCount() > 0
		ASS_Message.Show(166)
		ASS_Faction.UpdateRepSupport()
		If ASS_Util.BoolSetting("bEnableXp:General")
			Int xp = ASS_Util.IntSetting("iSupportXp:General")
			If xp > 0
				Game.RewardPlayerXP(xp)
			EndIf
		EndIf
	EndIf
EndEvent