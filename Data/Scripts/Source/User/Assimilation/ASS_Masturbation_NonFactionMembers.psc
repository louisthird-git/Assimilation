Scriptname Assimilation:ASS_Masturbation_NonFactionMembers extends RefCollectionAlias

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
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
	; reward if hidden player masturbates near a non-faction member
	If !PlayerRef.IsInCombat() && GetCount() > 0
		ASS_Message.Show(166)
		ASS_Faction.UpdateRepSex(true)
	EndIf
EndEvent