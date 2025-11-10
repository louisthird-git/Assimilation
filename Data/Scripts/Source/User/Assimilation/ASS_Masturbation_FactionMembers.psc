Scriptname Assimilation:ASS_Masturbation_FactionMembers extends RefCollectionAlias

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
EndGroup

Event OnAliasInit()
	; reward if player masturbates near a faction member busy with sex
	Bool bDone = false
	Int n = GetCount()
	Int i = 0
	Actor a
	While !bDone && i < n
		a = GetAt(i) as Actor
		If ASS_Deps.IsActorBusy(a)
			ASS_Message.Show(166)
			ASS_Faction.UpdateRepSex(true)
			bDone = true
		EndIf
		i += 1
	EndWhile
EndEvent