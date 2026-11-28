Scriptname Assimilation:ASS_MCM extends Quest
	{Handle Mod Configuration Manager (MCM) Events}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
	Assimilation:ASS_Hotkeys Property ASS_Hotkeys Auto Const Mandatory
	Assimilation:ASS_Player Property ASS_Player Auto Const Mandatory
	Assimilation:ASS_Hair Property ASS_Hair Auto Const Mandatory
	Assimilation:ASS_Apparel Property ASS_Apparel Auto Const Mandatory
	Assimilation:ASS_Body Property ASS_Body Auto Const Mandatory
	Assimilation:ASS_Skin Property ASS_Skin Auto Const Mandatory
	Assimilation:ASS_Face Property ASS_Face Auto Const Mandatory
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
	Assimilation:ASS_Talk Property ASS_Talk Auto Const Mandatory
	Assimilation:ASS_Gift Property ASS_Gift Auto Const Mandatory
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
	Assimilation:ASS_Companions Property ASS_Companion01 Auto Const Mandatory
	Assimilation:ASS_Companions Property ASS_Companion02 Auto Const Mandatory
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
EndGroup

Group ModAssets
	Quest Property AssimilationMainQuest Auto Const Mandatory
	Quest Property AssimilationQuest Auto Const Mandatory
	Quest Property AssimilationGiftQuest Auto Const Mandatory
	Quest Property AssimilationCompanion01Quest Auto Const Mandatory
	Quest Property AssimilationCompanion02Quest Auto Const Mandatory
	Quest Property AssimilationDismissCompanionsQuest Auto Const Mandatory
	Quest Property AssimilationBehaviorQuest Auto Const Mandatory
	Quest Property AssimilationTheftQuest Auto Const Mandatory
	Quest Property AssimilationTalkQuest Auto Const Mandatory
	Quest Property AssimilationEndingQuest Auto Const Mandatory
	Quest Property AssimilationOverseerQuest Auto Const Mandatory
	Quest Property AssimilationOverseerLateQuest Auto Const Mandatory
	Quest Property AssimilationRetributionQuest Auto Const Mandatory
	Quest Property AssimilationHitSquadQuest Auto Const Mandatory
	Quest Property AssimilationObservationQuest Auto Const Mandatory

	GlobalVariable Property AssimilationState Auto Const Mandatory
		{Assimilation state global variable}
	FormList Property Assimilation_ResetableZoneList Auto Const Mandatory
		{zones that have been marked as resetable}
EndGroup

; ======================================== UTILITY

Function QuestCheck(Quest q, String n)
	String s = ""
	If !q.IsRunning()
		s = " Not"
	EndIf
	ASS_Util.Note(n + s + " Running Stage:" + q.GetStage())
EndFunction

Function QuestStart(Quest q, String n)
	ASS_Util.Note("Forcing " + n + " Reset/Start")
	q.Reset()
	q.Start()
EndFunction

Function QuestStop(Quest q, String n)
	If q.IsRunning()
		ASS_Util.Note("Forcing " + n + " Stop")
		q.Stop()
	EndIf
EndFunction

; ======================================== MCM

Function ResetToggle()
	ASS_Hotkeys.DisableHelmetToggle()
	ASS_Hotkeys.DisableGasMaskToggle()
	ASS_Player.ClearAllGear()
EndFunction

Function AffectHair()
	ASS_Hair.AffectFaction(ASS_Util.RandomFaction(), None)
EndFunction

Function AffectApparel()
	ASS_Apparel.AffectFaction(ASS_Util.RandomFaction(), None)
EndFunction

Function AffectBody()
	ASS_Body.AffectFaction(ASS_Util.RandomFaction(), None)
EndFunction

Function AffectSkin()
	ASS_Skin.AffectFaction(ASS_Util.RandomFaction(), None)
EndFunction

Function AffectFace()
	ASS_Face.AffectFaction(ASS_Util.RandomFaction(), None)
EndFunction

Function CheckRunning()
	QuestCheck(AssimilationMainQuest, "Main")
EndFunction

Function CheckTalk()
	QuestCheck(AssimilationTalkQuest, "Talk")
EndFunction

Function CheckBehaviors()
	QuestCheck(AssimilationBehaviorQuest, "Behavior")
EndFunction

Function CheckEndings()
	QuestCheck(AssimilationEndingQuest, "Ending")
EndFunction

Function CheckOverseer()
	QuestCheck(AssimilationOverseerQuest, "Overseer")
EndFunction

Function CheckOverseerLate()
	QuestCheck(AssimilationOverseerLateQuest, "OverseerLate")
EndFunction

Function CheckRetribution()
	QuestCheck(AssimilationRetributionQuest, "Retribution")
EndFunction

Function CheckHitSquad()
	QuestCheck(AssimilationHitSquadQuest, "HitSquad")
EndFunction

Function CheckObservation()
	QuestCheck(AssimilationObservationQuest, "Observation")
EndFunction

Function CheckTheft()
	QuestCheck(AssimilationTheftQuest, "Theft")
EndFunction

Function CheckAssimilated()
	If AssimilationQuest.IsRunning()
		Faction kFaction = ASS_Faction.GetAssimilatedFaction()
		String sFaction = "None"
		If kFaction != None
			sFaction = kFaction.GetName()
		EndIf
		Actor a = ASS_Assimilation.GetActorRef()
		String s = "None"
		If a != None
			s = a.GetDisplayName()
		EndIf
 		ASS_Util.Note("Assimilated Faction:" + sFaction + "(" + ASS_Faction.GetAssimilatedFactionEnum() + ") Payback:" + ASS_Assimilation.GetPaybackCount() + "/" + ASS_Assimilation.GetPaybackNeeded() + " Rep:" + ASS_Faction.GetAssimilatedRep() + " [" + AssimilationState.GetValue() + "," + AssimilationQuest.GetStage() + "," + s + "]")
	Else
		ASS_Util.Note("Not Assimilated")
	EndIf
EndFunction

Function FinishTalk()
	QuestStop(AssimilationTalkQuest, "Talk")
EndFunction

Function FinishBehaviors()
	QuestStop(AssimilationBehaviorQuest, "Behavior")
EndFunction

Function FinishEndings()
	QuestStop(AssimilationEndingQuest, "Ending")
EndFunction

Function FinishOverseer()
	QuestStop(AssimilationOverseerQuest, "Overseer")
EndFunction

Function FinishOverseerLate()
	QuestStop(AssimilationOverseerLateQuest, "OverseerLate")
EndFunction

Function FinishRetribution()
	QuestStop(AssimilationRetributionQuest, "Retribution")
EndFunction

Function FinishHitSquad()
	QuestStop(AssimilationHitSquadQuest, "HitSquad")
EndFunction

Function FinishObservation()
	QuestStop(AssimilationObservationQuest, "Observation")
EndFunction

Function Unassimilate()
	If AssimilationQuest.IsRunning()
		ASS_Assimilation.Finish()
		AssimilationQuest.Stop()
	EndIf
EndFunction

Function ClearResetableZones()
	Int n = Assimilation_ResetableZoneList.GetSize()
	ASS_Util.Debug("Main: Re-allowing " + n + " location zones to reset")
	Int i = 0
	While i < n
		EncounterZone kZone = Assimilation_ResetableZoneList.GetAt(i) as EncounterZone
		kZone.SetNeverResetable(false)
		Location kLocation = kZone.GetLocation()
		ASS_Util.Debug("Main: Re-allowing Location:" + kLocation.GetName() + " Zone:" + kZone.GetName() + " to reset")
		i += 1
	EndWhile
	Assimilation_ResetableZoneList.Revert()
EndFunction

Function ClearDoctors()
	ASS_Talk.ClearAllDoctors()
EndFunction

Function StopAllHelpQuests()
	ASS_Talk.StopAllHelpQuests()
EndFunction

Function ResetRep()
	ASS_Faction.ResetAssimilatedRep()
EndFunction

Function CheckGift()
	Actor a = ASS_Gift.GetActorRef()
	String sName = "None"
	If a != None
		sName = a.GetDisplayName()
	EndIf
	QuestCheck(AssimilationGiftQuest, "Gift Quest Actor:" + sName)
EndFunction

Function CheckCompanion01()
	Actor a = ASS_Companion01.GetActorRef()
	String s = "None"
	If a != None
		s = a.GetDisplayName()
	EndIf
	QuestCheck(AssimilationCompanion01Quest, "Companions 01 Quest Actor:" + s + " Stage:" + AssimilationCompanion01Quest.GetStage())
EndFunction

Function FinishCompanion01()
	QuestStop(AssimilationCompanion01Quest, "Companions 01")
EndFunction

Function CheckCompanion02()
	Actor kActor = ASS_Companion02.GetActorRef()
	String s = "None"
	If kActor != None
		s = kActor.GetDisplayName()
	EndIf
	QuestCheck(AssimilationCompanion02Quest, "Companions 02 Quest Actor:" + s + " Stage:" + AssimilationCompanion02Quest.GetStage())
EndFunction

Function FinishCompanion02()
	QuestStop(AssimilationCompanion02Quest, "Companions 02")
EndFunction

Function UnlockStolenGear()
	ASS_Theft.UnlockStolenGear(PlayerRef)
EndFunction