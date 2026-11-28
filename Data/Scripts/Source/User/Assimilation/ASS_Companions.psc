Scriptname Assimilation:ASS_Companions extends Quest
	{Companions script}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
	Assimilation:ASS_Greeting Property ASS_Greeting Auto Const Mandatory
		{Greeting script}
EndGroup

Group GameAssets
	Faction Property CurrentCompanionFaction Auto Const Mandatory
		{The current companion faction}
	GlobalVariable Property GameDaysPassed Auto Const Mandatory
		{The number of game days passed}
EndGroup

Group ModAssets
	ReferenceAlias Property Alias_NewCompanion Auto Const Mandatory
		{The new companion being hired}
	Quest Property AssimilationTalkQuest Auto Const Mandatory
		{Talk Quest}
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{Talk Quest partner alias}
	Keyword Property AssimilationCompanion Auto Const Mandatory
		{Assimilation Companion}

	Int Property StartingStage Auto Const Mandatory
		{the starting quest stage}
	Int Property WaitSeconds Auto Const Mandatory
		{the number of seconds to wait for the Talk Quest to start}

	Actor Property LastNewCompanion Auto
		{The last new companion assigned to the reference alias}
EndGroup

; ======================================== REFERENCES

Actor Function GetLastNewCompanion()
	Return LastNewCompanion
EndFunction

Function ClearActorRef()
	Alias_NewCompanion.Clear()
	LastNewCompanion = None
EndFunction

Function SetActorRef(Actor akActor)
	If akActor
		LastNewCompanion = akActor
		Alias_NewCompanion.ForceRefTo(akActor)
		akActor.EvaluatePackage(true)
	Else
		ClearActorRef()
	EndIf
EndFunction

Actor Function GetActorRef()
	Actor kActor = Alias_NewCompanion.GetActorRef()
	If kActor == None
		kActor = LastNewCompanion
	EndIf
	Return kActor
EndFunction

Function EvaluateActorRef()
	Actor kActor = GetActorRef()
	If kActor
		kActor.EvaluatePackage(true)
	EndIf
EndFunction

Function RestoreActorRef()
	If Alias_NewCompanion.GetActorRef() == None && LastNewCompanion != None
		SetActorRef(LastNewCompanion)
	EndIf
EndFunction

; ======================================== EVENTS

Function TimeoutCheck()
	If GetStage() == StartingStage
		FailQuest()
	EndIf
EndFunction

Event Assimilation:ASS_Greeting.OnForceGreetTimeout(Assimilation:ASS_Greeting akSender, Var[] akArgs)
	TimeoutCheck()
EndEvent

Event OnQuestInit()
	ASS_Util.DetailedDebug(GetName() + ": Init")
	RegisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
EndEvent

Event OnQuestShutdown()
	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
	UnregisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
	RemoveTeammate()
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

; ======================================== STAGES

Function AddKeyword(Actor akActor = None)
	If akActor == None
		akActor = GetActorRef()
	EndIf
	ASS_Util.ActorKeyword(akActor, AssimilationCompanion)
EndFunction

Function RemoveKeyword(Actor akActor = None)
	If akActor == None
		akActor = GetActorRef()
	EndIf
	ASS_Util.ActorKeyword(akActor, AssimilationCompanion, true)
EndFunction

Function AddTeammate(Actor akActor = None)
	If akActor == None
		akActor = GetActorRef()
	EndIf

	If akActor != None
		AddKeyword(akActor)

		If !akActor.IsInFaction(CurrentCompanionFaction)
			akActor.AddToFaction(CurrentCompanionFaction)
		EndIf

		If !akActor.IsPlayerTeammate()
			akActor.SetPlayerTeammate(true)
		EndIf

		If !akActor.IsDead()
			akActor.EvaluatePackage(true)
		EndIf
	EndIf
EndFunction

Function RemoveTeammate(Actor akActor = None)
	If akActor == None
		akActor = GetActorRef()
	EndIf

	If akActor != None
		RemoveKeyword(akActor)

		If akActor.IsInFaction(CurrentCompanionFaction)
			akActor.RemoveFromFaction(CurrentCompanionFaction)
		EndIf

		If akActor.IsPlayerTeammate()
			akActor.SetPlayerTeammate(false)
		EndIf

		If !akActor.IsDead()
			akActor.EvaluatePackage(true)
		EndIf
	EndIf
EndFunction

Function SetHired()
	Actor Companion = GetActorRef()

	If Companion == None
		ASS_Util.Debug("Cannot Hire Companion")
		FailQuest()
		Return
	EndIf

	If Companion.IsDead()
		ASS_Util.Debug("Cannot Hire Companion who is dead")
		FailQuest()
		Return
	EndIf

	ASS_Util.Debug("Hire Companion:" + Companion)

	LastNewCompanion = Companion

	AddTeammate(Companion)

	ASS_API.SCA(Companion)
EndFunction

Function SetFired()
	Actor Companion = GetActorRef()

	If Companion == None
		ASS_Util.Debug("Cannot Fire Companion")
		FailQuest()
		Return
	EndIf

	LastNewCompanion = None

	RemoveTeammate(Companion)

	If Companion.IsDead()
		ASS_Util.Debug("Cannot Fire Companion who is dead")
		FailQuest()
		Return
	EndIf

	ASS_Util.Debug("Fire Companion:" + Companion)

	ASS_API.SCR(Companion)
EndFunction

Function FailQuest()
	SetActive(false)
	FailAllObjectives()
	CompleteQuest()
	Stop()
EndFunction

; ======================================== TALK

Function StartTalk()
	Actor kActor = GetActorRef()

	If kActor == None || kActor.IsDead()
		Return
	EndIf

	If ASS_Util.BoolSetting("bEnable:General") && ASS_Util.BoolSetting("bEnable:Talk")
		String n = GetName()
		String s = " on " + GameDaysPassed.GetValue() + " game days"

		If AssimilationTalkQuest.IsRunning()
			ASS_Util.Debug(n + ": Already talking to companion" + s)
			ASS_Message.Show(157)
		Else
			AssimilationTalkQuest.Start()

			WaitForTalkQuestToStart()

			If AssimilationTalkQuest.IsRunning() && Alias_Partner.GetActorRef() == kActor
				ASS_Util.Debug(n + ": Companion start to talk" + s)
			Else
				AssimilationTalkQuest.Stop()
				ASS_Util.Debug(n + ": Companion failed to talk" + s)
			EndIf
		EndIf
	EndIf
EndFunction	

Function WaitForTalkQuestToStart()
	If WaitSeconds > 0
		Int i = 0
		While !AssimilationTalkQuest.IsRunning() && i < (WaitSeconds*10)
			Utility.Wait(0.1)
			i += 1
		EndWhile
	EndIf
EndFunction
