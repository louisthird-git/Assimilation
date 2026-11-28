Scriptname Assimilation:ASS_AssimilationGift extends Quest
	{Assimilation Gift Quest}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
EndGroup

Group ModAssets
	Quest Property AssimilationGiftQuest Auto Const Mandatory
		{Gift Quest}
	Keyword Property AssimilationGiftorInitial Auto Const Mandatory
		{initial gift}
	Keyword Property AssimilationGiftorCombat Auto Const Mandatory
		{gift after combat}
	Keyword Property AssimilationGiftorSex Auto Const Mandatory
		{gift after sex}
	Keyword Property AssimilationGiftorHelp Auto Const Mandatory
		{gift after helping}
EndGroup

; ==================================================

Bool Function RewardPlayer(ASS_Assimilation:AssimilationInfo info)
	String s = GetName() + ": Gift: "
	String t = " chance failed"

	If !ASS_Util.BoolSetting("bEnable:General") || !ASS_Util.BoolSetting("bEnable:Gift")
		ASS_Util.Debug(s + "None as disabled")
		Return false
	EndIf

	If ASS_Assimilation.FinishingAssimilation()
		ASS_Util.Debug(s + "None as assimilation is finishing")
		Return false
	EndIf

	If info == None
		ASS_Util.Debug(s + "None as no info about Gifts")
		Return false
	EndIf

	If info.pActor == None
		ASS_Util.Debug(s + "None as no Actor provided")
		Return false
	EndIf

	String f = "Faction:" + ASS_Enum.GetFactionName(info.pFaction) + "(" + info.pFaction + ")"
	If SameAlways(info.pFaction)
		ASS_Util.Debug(s + "Always from same " + f)
	Else
		Int iOccurs = ASS_Util.IntSetting("iOccurs:Gift")
		If iOccurs == 2
			ASS_Util.Debug(s + "chance setting passes for " + f + " due to always selection")
		ElseIf iOccurs == 1
			ASS_Util.Debug(s + "chance setting fails for " + f + " due to never selection")
			Return false
		ElseIf info.pSex && (info.pPose || (info.pRape && !ASS_Util.ChancePasses("iRape:Gift")) || (info.pHugging && !ASS_Util.ChancePasses("iHug:Gift")) || (info.pKissing && !ASS_Util.ChancePasses("iKiss:Gift")) || (info.pProstitution && !ASS_Util.ChancePasses("iProstitution:Gift")) || !ASS_Util.ChancePasses("iSex:Gift"))
			ASS_Util.Debug(s + "Sex" + t)
			Return false
		ElseIf info.pHelping && !ASS_Util.ChancePasses("iHelp:Gift")
			ASS_Util.Debug(s + "Help" + t)
			Return false
		ElseIf info.pCombat && !ASS_Util.ChancePasses("iCombat:Gift")
			ASS_Util.Debug(s + "Combat" + t)
			Return false
		EndIf
	EndIf

	ASS_Util.Debug(s + "Rewarding player Combat:" + info.pCombat + " Sex:" + info.pSex + " Help:" + info.pHelping + " Initial:" + info.pInitial)

	ASS_Util.ConditionalActorKeyword(info.pCombat, info.pActor, AssimilationGiftorCombat)
	ASS_Util.ConditionalActorKeyword(info.pSex, info.pActor, AssimilationGiftorSex)
	ASS_Util.ConditionalActorKeyword(info.pHelping, info.pActor, AssimilationGiftorHelp)
	ASS_Util.ConditionalActorKeyword(info.pInitial, info.pActor, AssimilationGiftorInitial)

	Bool bStarted = AssimilationGiftQuest.Start()
	ASS_Util.Debug(GetName() + ": Starting Gift quest, started? " + bStarted)

	Return bStarted
EndFunction

Bool Function SameAlways(Int aiFaction)
	Return ASS_Faction.Assimilated() && aiFaction == ASS_Faction.GetAssimilatedFactionEnum() && ASS_Util.BoolSetting("bSameAlwaysOccurs:Gift")
EndFunction