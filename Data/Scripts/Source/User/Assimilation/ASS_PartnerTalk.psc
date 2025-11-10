Scriptname Assimilation:ASS_PartnerTalk extends ReferenceAlias

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_Talk Property ASS_Talk Auto Const Mandatory
		{Talk script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Faction Property CurrentCompanionFaction Auto Const Mandatory
		{current companions have this}
EndGroup

Group ModAssets
	Keyword Property AssimilationCompanion Auto Const
		{companion from assimilation}
	Keyword Property AssimilationChat Auto Const
		{the player will gain reputation if chatting with the partner}
	Keyword Property AssimilationGiftorTalk Auto Const
		{the player can get a gift}
	Keyword Property AssimilationHelp Auto Const
		{the player can help the partner}
	Keyword Property AssimilationSex Auto Const
		{the player can get sex}
	Keyword Property AssimilationProstitution Auto Const
		{the player can get prostitution}

	Int Property RefStartDistance Auto Const Mandatory
		{the reference starting distance to player}
EndGroup

; ======================================== EVENTS

Event OnAliasInit()
	String s = GetOwningQuest().GetName() + ": AliasInit: "

	Actor kActor = GetActorRef()
	If ASS_Util.CheckDebug(kActor == None, s + "Partner Actor is not set") || ASS_Util.CheckDebug(ASS_Deps.IsActorBusy(kActor), s + "Partner Actor cannot be busy") || ASS_Util.CheckDebug(IsCompanion(kActor), s + "Partner actor cannot be companion")
		GetOwningQuest().Stop()
		Return
	EndIf

	ASS_Talk.SetSavedPartner(kActor)
	ASS_Talk.PartnerCount += 1

	ASS_Util.DetailedDebug(s + "Partner Actor:" + kActor + " DisplayName:" + kActor.GetDisplayName())

	Int iFaction = ASS_Util.DetermineFaction(kActor)
	Float fSexChance = GetSexChance(iFaction)
	Float fProstitutionChance = GetProstitutionChance(fSexChance)

	ASS_Talk.RemoveKeywords()
	ASS_Util.ConditionalActorKeyword(ChatPasses(), kActor, AssimilationChat)
	ASS_Util.ConditionalActorKeyword(GiftPasses(iFaction), kActor, AssimilationGiftorTalk)
	ASS_Util.ConditionalActorKeyword(HelpPasses(iFaction), kActor, AssimilationHelp)
	ASS_Util.ConditionalActorKeyword(SexPasses(kActor, iFaction, fSexChance), kActor, AssimilationSex)
	ASS_Util.ConditionalActorKeyword(ProstitutionPasses(kActor, iFaction, fProstitutionChance), kActor, AssimilationProstitution)

	ASS_Util.MoveActorToActor(kActor, PlayerRef, RefStartDistance)
EndEvent

Event OnAliasShutdown()
	ASS_Talk.SetSavedPartner(None)
EndEvent

Event OnDying(Actor akKiller)
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Partner:" + GetActorRef() + " was killed by Actor:" + akKiller)
	GetOwningQuest().Stop()
EndEvent

; ======================================== UTILITY

Bool Function IsCompanion(Actor akActor)
	Return (akActor.IsPlayerTeammate() || akActor.IsInFaction(CurrentCompanionFaction)) && !akActor.HasKeyword(AssimilationCompanion)
EndFunction

Actor Function GetPartner()
	Actor kActor = GetActorRef()
	If kActor == None
		kActor = ASS_Talk.GetSavedPartner()
	EndIf
	Return kActor
EndFunction

Bool Function ChatPasses()
	Return ASS_Util.BoolSetting("bEnable:General") && ASS_Util.BoolSetting("bEnable:Talk") && ASS_Util.ChancePasses("iChatRepGainChance:Talk")
EndFunction

Bool Function GiftPasses(Int aiFaction)
	Return ASS_Util.BoolSetting("bEnable:General") && ASS_Util.BoolSetting("bEnable:Talk") && ASS_Util.BoolSetting("bEnable:Gift") && (SameAlways(aiFaction, "bSameAlwaysOccurs:Gift") || ASS_Util.ChancePasses("iTalk:Gift"))
EndFunction

Bool Function HelpPasses(Int aiFaction)
	Return ASS_Util.BoolSetting("bEnable:General") && ASS_Util.BoolSetting("bEnable:Talk") && ASS_Util.BoolSetting("bHelpEnable:Talk") && (ASS_Util.BoolSetting("bForceHelpQuest:Debug") || SameAlways(aiFaction, "bHelpSameAlwaysAffected:Talk") || ASS_Util.HelpFactionChancePasses(aiFaction))
EndFunction

Float Function GetSexChance(Int aiFaction)
	If aiFaction < 0
		Return 0.0
	EndIf
	Float fFaction = ASS_Util.GetSexFactionChance(aiFaction) as Float   ; Range: 0.0 to 100.0
	Float fRep = ASS_Faction.GetRepPercent(aiFaction) * 10.0    ; Range: 0.0 to 10.0
	Float fCharisma = PlayerRef.GetValue(Game.GetCharismaAV())   ; Range: 0.0 to 10.0
	Float fTotal = fFaction + fRep + fCharisma   ; Range: 0.0 to 100.0
	Float fChance = Math.Min(100.0, Math.Max(0.0, fTotal))   ; Range: 0.0 to 100.0
	ASS_Util.Debug(GetOwningQuest().GetName() + ": Sex Faction:" + fFaction + " Rep:" + fRep + " Charisma:" + fCharisma + " Total:" + fTotal + " Chance:" + fChance)
	Return fChance
EndFunction

Bool Function SexPasses(Actor akActor, Int aiFaction, Float afChance)
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Checking Sex Actor:" + akActor + " in Faction:" + aiFaction + " Chance:" + afChance)

	If akActor == None || aiFaction < 0 || !ASS_Util.BoolSetting("bEnable:General") || !ASS_Util.BoolSetting("bEnable:Talk") || !ASS_Util.BoolSetting("bSexEnable:Talk")
		Return false
	EndIf

	If SameAlways(aiFaction, "bSexSameAlwaysAffected:Talk")
		ASS_Util.Debug(GetOwningQuest().GetName() + ": Sex Always for Same Faction Actor:" + akActor + " Faction:" + aiFaction)
		Return true
	EndIf

	Int iAffected = ASS_Util.IntSetting("iSexAffected:Talk")
	If iAffected == 2
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Sex Chance setting passes for Actor:" + akActor + " in Faction:" + aiFaction + " due to always selection")
		Return true
	ElseIf iAffected == 1
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Sex Chance setting fails for Actor:" + akActor + " in Faction:" + aiFaction + " due to never selection")
		Return false
	EndIf

	Bool bPasses = ASS_Util.PercentPasses(afChance)
	ASS_Util.Debug(GetOwningQuest().GetName() + ": Sex Actor:" + akActor + " Faction:" + aiFaction + " Passes:" + bPasses)
	Return bPasses
EndFunction

Float Function GetProstitutionChance(Float afChance)
	Float fPenalty = ASS_Util.IntSetting("iSexProstitutionPenalty:Talk") as Float
	Float fTotal = Math.Min(100.0, Math.Max(0.0, afChance - fPenalty))   ; Range: 0.0 to 100.0
	ASS_Util.Debug(GetOwningQuest().GetName() + ": Prostitution Penalty:" + fPenalty + " Chance:" + afChance + " Total:" + fTotal + " Total:" + fTotal)
	Return fTotal
EndFunction

Bool Function ProstitutionPasses(Actor akActor, Int aiFaction, Float afChance)
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Checking Prostitution Actor:" + akActor + " in Faction:" + aiFaction + " Chance:" + afChance)
	Return SexPasses(akActor, aiFaction, afChance)
EndFunction

Bool Function SameAlways(Int aiFaction, String asSetting)
	Return ASS_Faction.Assimilated() && aiFaction == ASS_Faction.GetAssimilatedFactionEnum() && ASS_Util.BoolSetting(asSetting)
EndFunction