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
	FormList Property Assimilation_TalkKeywords Auto Const Mandatory
		{keywords to be removed for Talk}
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
	Keyword Property AssimilationPlease Auto Const
		{the player is getting pleased}
	Keyword Property AssimilationKiss Auto Const
		{the player is getting kissed}
	Keyword Property AssimilationHug Auto Const
		{the player is getting hugged}
	Keyword Property AssimilationMasturbation Auto Const
		{the player is doing oanism}
	Keyword Property AssimilationRape Auto Const
		{the player is doing non-consensual sex}

	Int Property RefStartDistance Auto Const Mandatory
		{the reference starting distance to player}
	Int Property FinishedStage Auto Const Mandatory
		{the finished stage}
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

	; Remove talk related keywords
	RemoveTalkKeywords()

	Int iFaction = ASS_Util.DetermineFaction(kActor)
	Float fSexChance = GetSexChance(iFaction)
	Float fProstitutionChance = GetProstitutionChance(fSexChance)

	; Add talk related keywords based on chance rolls
	Bool bPartnerChat = ChatPasses()
	Bool bPartnerGift = GiftPasses(iFaction)
	Bool bPartnerHelp = HelpPasses(iFaction)
	Bool bPartnerSex = SexPasses(kActor, iFaction, fSexChance)
	Bool bPartnerProstitution = ProstitutionPasses(kActor, iFaction, fProstitutionChance)

	ASS_Util.DetailedDebug(s + "Partner Actor:" + kActor + " DisplayName:" + kActor.GetDisplayName() + " Faction:" + iFaction + " Chat:" + bPartnerChat + " Gift:" + bPartnerGift + " Help:" + bPartnerHelp + " Sex:" + bPartnerSex + " Prostitution:" + bPartnerProstitution)

	ASS_Util.ConditionalActorKeyword(bPartnerChat, kActor, AssimilationChat)
	ASS_Util.ConditionalActorKeyword(bPartnerGift, kActor, AssimilationGiftorTalk)
	ASS_Util.ConditionalActorKeyword(bPartnerHelp, kActor, AssimilationHelp)
	ASS_Util.ConditionalActorKeyword(bPartnerSex, kActor, AssimilationSex)
	ASS_Util.ConditionalActorKeyword(bPartnerProstitution, kActor, AssimilationProstitution)

	ASS_Util.MoveActorToActor(kActor, PlayerRef, RefStartDistance)
EndEvent

Event OnAliasShutdown()
	RemoveTalkKeywords()
	ASS_Talk.SetSavedPartner(None)
EndEvent

Event OnDeath(Actor akKiller)
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Partner:" + GetActorRef() + " was killed by Actor:" + akKiller)
	If GetOwningQuest().GetStage() < FinishedStage
		GetOwningQuest().SetStage(FinishedStage)
	EndIf
EndEvent

; ======================================== UTILITY

Function SetupSexKeywords(Int aiSexType)
	Actor a = GetPartner()
	If a == None
		Return
	EndIf

	; Remove talk related keywords
	RemoveTalkKeywords(a)

	; Add base keyword
	ASS_Util.ActorKeyword(a, AssimilationSex)

	; Sex type keyword
	If aiSexType == 1 ; Please
		ASS_Util.ActorKeyword(a, AssimilationPlease)
	ElseIf aiSexType == 2 ; Kiss
		ASS_Util.ActorKeyword(a, AssimilationKiss)
	ElseIf aiSexType == 3 ; Hug
		ASS_Util.ActorKeyword(a, AssimilationHug)
	ElseIf aiSexType == 4 ; Masturbation
		ASS_Util.ActorKeyword(a, AssimilationMasturbation)
	ElseIf aiSexType == 5 ; Multiple
		ASS_Util.ActorKeyword(a, AssimilationRape)
	ElseIf aiSexType == 6 ; Prostitution
		ASS_Util.ActorKeyword(a, AssimilationProstitution)
	EndIf
EndFunction

Function SetupHelpKeywords(Int aiHelpQuestPicked)
	Actor a = GetPartner()
	If a == None
		Return
	EndIf

	; Remove talk related keywords
	RemoveTalkKeywords(a)

	; Add base keyword
	ASS_Util.ActorKeyword(a, AssimilationHelp)
EndFunction

Bool Function SkipKeyword(Keyword akKeyword, Keyword[] akSkipped = None)
	Return akSkipped != None && akSkipped.Find(akKeyword) >= 0
EndFunction

Function RemoveTalkKeywords(Actor akActor = None, Keyword[] akSkipped = None)
	If akActor == None
		akActor = GetPartner()
	EndIf
	ASS_Util.Debug(GetOwningQuest().GetName() + ": Removing keywords")
	Int i = 0
	While i < Assimilation_TalkKeywords.GetSize()
		Keyword k = Assimilation_TalkKeywords.GetAt(i) as Keyword
		ASS_Util.ConditionalActorKeyword(!SkipKeyword(k, akSkipped), akActor, k, true)
		i += 1
	EndWhile
EndFunction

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
	ASS_Util.Debug(GetOwningQuest().GetName() + ": Prostitution Penalty:" + fPenalty + " Chance:" + afChance + " Total:" + fTotal)
	Return fTotal
EndFunction

Bool Function ProstitutionPasses(Actor akActor, Int aiFaction, Float afChance)
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Checking Prostitution Actor:" + akActor + " in Faction:" + aiFaction + " Chance:" + afChance)
	Return SexPasses(akActor, aiFaction, afChance)
EndFunction

Bool Function SameAlways(Int aiFaction, String asSetting)
	Return ASS_Faction.Assimilated() && aiFaction == ASS_Faction.GetAssimilatedFactionEnum() && ASS_Util.BoolSetting(asSetting)
EndFunction