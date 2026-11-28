Scriptname Assimilation:ASS_Perk extends Quest

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Messages script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
EndGroup

Group PerksGroup
	PerkInfo[] Property kPerks Auto Const Mandatory
		{The list of perks to apply indexed by faction number}
EndGroup

Struct PerkInfo
	Int pFaction
		{the faction that the perk is associated with}
	Perk pPerk
		{the perk to apply}
	Int pMessage
		{the message to display about the perk}
EndStruct

; ========================================

PerkInfo Function GetPerkInfo(Int aiFaction)
	If aiFaction < 0
		Return None
	EndIf
	Int i = 0
	While i < kPerks.Length
		If kPerks[i].pFaction == aiFaction
			Return kPerks[i]
		EndIf
		i += 1
	EndWhile
	Return None
EndFunction

Function EnablePerk(Int aiFaction)
	If !ASS_Util.BoolSetting("bFactionPerk:Assimilation")
		Return
	EndIf
	PerkInfo info = GetPerkInfo(aiFaction)
	If info != None && info.pPerk != None && !PlayerRef.HasPerk(info.pPerk)
		ASS_Util.Log(GetName() + ": Adding Perk " + info.pPerk.GetName() + " for Faction:" + info.pFaction)
		PlayerRef.AddPerk(info.pPerk)
		ASS_Message.Show(53)
		ASS_Message.Show(info.pMessage)
	Else
		ASS_Util.Log(GetName() + ": Did not add Perk " + info.pPerk.GetName() + " for Faction:" + info.pFaction)
	EndIf
EndFunction

Function DisablePerk(Int aiFaction)
	PerkInfo info = GetPerkInfo(aiFaction)
	If info != None && info.pPerk != None && PlayerRef.HasPerk(info.pPerk)
		ASS_Util.Log(GetName() + ": Removing Perk " + info.pPerk.GetName() + " for Faction:" + info.pFaction)
		PlayerRef.RemovePerk(info.pPerk)
	Else
		ASS_Util.Log(GetName() + ": Did not remove Perk " + info.pPerk.GetName() + " for Faction:" + info.pFaction)
	EndIf
EndFunction