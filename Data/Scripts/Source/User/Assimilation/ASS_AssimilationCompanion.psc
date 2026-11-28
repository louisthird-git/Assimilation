Scriptname Assimilation:ASS_AssimilationCompanion extends Quest
	{Assimilation Companion Quest}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
	Assimilation:ASS_Companions Property ASS_Companion01 Auto Const Mandatory
		{Companions 01 script}
	Assimilation:ASS_Companions Property ASS_Companion02 Auto Const Mandatory
		{Companions 02 script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Faction Property DialogueDoctorsFaction Auto Const Mandatory
		{the doctors faction}
	Faction Property WorkshopNPCFaction Auto Const Mandatory
		{the Workshop NPC faction}
EndGroup

Group ModAssets
	Keyword Property AssimilationCompanion Auto Const Mandatory
		{Assimilation Companion}
	Quest Property AssimilationQuest Auto Const Mandatory
		{Assimilation Quest}
	Quest Property AssimilationCompanion01Quest Auto Const Mandatory
		{Companions 01 Quest}
	Quest Property AssimilationCompanion02Quest Auto Const Mandatory
		{Companions 02 Quest}
	ActorValue Property AssimilationInfoCompanionCountAV Auto Const Mandatory
		{the number of times the actor has been an assimilation companion or the total number of companions the Player has hired}
	Int Property StopStage Auto Const Mandatory
		{the stage where the quest stops}
EndGroup

; ========================================

Bool Function CheckCompanion(ASS_Assimilation:AssimilationInfo info)
	String s = GetName() + ": Companion: "
	String t = " chance failed"
	String x = ":Assimilation"

	If info.pActor == None
		ASS_Util.Debug(s + "Actor is not set")
		Return false
	EndIf

	If info.pActor.IsDead()
		ASS_Util.Debug(s + "Actor is dead")
		Return false
	EndIf

	If IsCompanion(info.pActor)
		ASS_Util.Debug(s + "Actor is already companion")
		Return false
	EndIf

	If info.pActor.IsInFaction(DialogueDoctorsFaction)
		ASS_Util.Debug(s + "Actor is a doctor")
		Return false
	EndIf

	If info.pActor.IsInFaction(WorkshopNPCFaction)
		ASS_Util.Debug(s + "Actor is Workshop NPC")
		Return false
	EndIf

	If info.pActor.GetLevel() > PlayerRef.GetLevel()
		ASS_Util.Debug(s + "Actor is greater level")
		Return false
	EndIf

	If !AssimilationQuest.IsRunning()
		ASS_Util.Debug(s + "Not Assimilated")
		Return false
	EndIf

	If ASS_Assimilation.FinishingAssimilation()
		ASS_Util.Debug(s + "Assimilation is finishing")
		Return false
	EndIf

	If ASS_Faction.GetAssimilatedFactionEnum() != info.pFaction
		ASS_Util.Debug(s + "Actor is different Faction:" + ASS_Enum.GetFactionName(info.pFaction) + "(" + info.pFaction + ")")
		Return false
	EndIf

	If !PlayerRef.HasDetectionLOS(info.pActor)
		ASS_Util.Debug(s + "Actor not in player line-of-sight")
		Return false
	EndIf

	If info.pSex && (info.pPose || (info.pRape && !ASS_Util.ChancePasses("iCompanionRape" + x)) || (info.pHugging && !ASS_Util.ChancePasses("iCompanionHug" + x)) || (info.pKissing && !ASS_Util.ChancePasses("iCompanionKiss" + x)) || (info.pProstitution && !ASS_Util.ChancePasses("iCompanionProstitution" + x)) || !ASS_Util.ChancePasses("iCompanionSex" + x))
		ASS_Util.Debug(s + "Sex" + t)
		Return false
	ElseIf info.pHelping && !ASS_Util.ChancePasses("iCompanionHelp" + x)
		ASS_Util.Debug(s + "Help" + t)
		Return false
	ElseIf info.pCombat && !ASS_Util.ChancePasses("iCompanionCombat" + x)
		ASS_Util.Debug(s + "Combat" + t)
		Return false
	EndIf

	; TODO more companions?

	If AssimilationCompanion01Quest.IsRunning() && AssimilationCompanion02Quest.IsRunning()
		ASS_Util.Debug(s + "Maximum companion quests running")
		Return false
	EndIf

	Return true
EndFunction

Bool Function StartCompanion(Actor akActor)
	String s = GetName() + ": Companion: "
	ASS_Util.Debug(s + ": Starting")

	If !AssimilationCompanion01Quest.IsRunning()
		Return StartCompanionQuest(AssimilationCompanion01Quest, akActor)
	ElseIf ASS_Companion01.GetActorRef() == None && ASS_Companion01.GetLastNewCompanion() == None
		Return StartCompanionQuest(AssimilationCompanion01Quest, akActor, true)
	Else
		ASS_Util.Debug(s + "Skipping 01 Quest")
	EndIf

	If !AssimilationCompanion02Quest.IsRunning()
		Return StartCompanionQuest(AssimilationCompanion02Quest, akActor)
	ElseIf ASS_Companion02.GetActorRef() == None && ASS_Companion02.GetLastNewCompanion() == None
		Return StartCompanionQuest(AssimilationCompanion02Quest, akActor, true)
	Else
		ASS_Util.Debug(s + "Skipping 02 Quest")
	EndIf

	; TODO more companions?

	ASS_Util.Debug(s + "No idle companion quests found")
	Return false
EndFunction

Function IncActorValues(Actor akActor)
	If akActor != None
		akActor.ModValue(AssimilationInfoCompanionCountAV, 1)
		PlayerRef.ModValue(AssimilationInfoCompanionCountAV, 1)
	EndIf
EndFunction

Bool Function IsCompanion(Actor akActor)
	If Game.GetPlayerFollowers().Find(akActor) >= 0
		Return true
	EndIf
	If AssimilationCompanion01Quest.IsRunning() && (ASS_Companion01.GetActorRef() == akActor || ASS_Companion01.GetLastNewCompanion() == akActor)
		Return true
	EndIf
	If AssimilationCompanion02Quest.IsRunning() && (ASS_Companion02.GetActorRef() == akActor || ASS_Companion02.GetLastNewCompanion() == akActor)
		Return true
	EndIf
	Return false
EndFunction

Bool Function StartCompanionQuest(Quest akQuest, Actor akActor, Bool bStopFirst = false)
	If akQuest == None
		ASS_Util.Debug(GetName() + ": ERROR: no Quest provided when starting")
		Return false
	EndIf
	String s = GetName() + ": " + akQuest.GetName() + ": "
	If bStopFirst
		ASS_Util.Debug(s + "Stopping")
		StopCompanion(akQuest)
		Utility.Wait(1.0)
	EndIf
	ASS_Util.Debug(s + "Starting")
	ASS_Util.ActorKeyword(akActor, AssimilationCompanion)
	Bool bStarted = akQuest.Start()
	If bStarted
		ASS_Util.Debug(s + "Started")
		IncActorValues(akActor)
	Else
		ASS_Util.Debug(s + "Not Started")
		ASS_Util.ActorKeyword(akActor, AssimilationCompanion, true)
	EndIf
	Return bStarted
EndFunction

Function CheckCompanions()
	String s = GetName() + ": Companions: "
	Int iFaction = ASS_Assimilation.GetAssimilatedFactionEnum()
	If ASS_Util.CheckDebug(ASS_Util.InvalidFaction(iFaction), s + "Skipping check as invalid faction. Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ")") || ASS_Util.CheckDebug(ASS_Assimilation.FinishingAssimilation(), s + "Skipping check as finishing assimilation. Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ")")
		Return
	EndIf

	ASS_Util.Debug(s + "Checking")

	If AssimilationCompanion01Quest.IsRunning() && ASS_Companion01.GetActorRef() == None
		If ASS_Companion01.GetLastNewCompanion() != None
			ASS_Util.Debug(s + "Restoring Companion 01 ActorRef")
			ASS_Companion01.RestoreActorRef()
		Else
			StopCompanion(AssimilationCompanion01Quest)
		EndIf
	EndIf

	If AssimilationCompanion02Quest.IsRunning() && ASS_Companion02.GetActorRef() == None
		If ASS_Companion02.GetLastNewCompanion() != None
			ASS_Util.Debug(s + "Restoring Companion 02 ActorRef")
			ASS_Companion02.RestoreActorRef()
		Else
			StopCompanion(AssimilationCompanion02Quest)
		EndIf
	EndIf
EndFunction

Function StopCompanions()
	ASS_Util.Debug(GetName() + ": Companions: Stopping")
	StopCompanion(AssimilationCompanion01Quest)
	StopCompanion(AssimilationCompanion02Quest)
EndFunction

Function StopCompanion(Quest akQuest)
	If akQuest == None
		ASS_Util.Debug(GetName() + ": ERROR: no Quest provided when stopping")
		Return
	EndIf

	If akQuest.IsRunning()
		If akQuest.GetStage() == StopStage
			akQuest.Stop()
		Else
			akQuest.SetStage(StopStage)
		EndIf
	EndIf
EndFunction
