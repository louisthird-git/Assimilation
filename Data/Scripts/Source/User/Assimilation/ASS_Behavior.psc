Scriptname Assimilation:ASS_Behavior extends Quest
	{Assimilation Behavior}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Main Property ASS_Main Auto Const Mandatory
		{Main script}
	Assimilation:ASS_Ending Property ASS_Ending Auto Const Mandatory
		{Ending script}
	Assimilation:ASS_PlayerBehavior Property ASS_PlayerBehavior Auto Const Mandatory
		{Player Behavior script}
	Assimilation:ASS_CombatantsBehavior Property ASS_CombatantsBehavior Auto Const Mandatory
		{Combatants Behavior script}
	Assimilation:ASS_Greeting Property ASS_Greeting Auto Const Mandatory
		{Force Greeting script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Group ModAssets
	Quest Property AssimilationEndingQuest Auto Const Mandatory
		{Endings Quest}
	Quest Property AssimilationQuest Auto Const Mandatory
		{Assimilation Quest}
	Quest Property AssimilationGiftQuest Auto Const Mandatory
		{Gift Quest}
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{The partner}

	Int Property StartingStage Auto Const Mandatory
		{the quest starting stage}
	Int Property AffectStage Auto Const Mandatory
		{the stage where the player is affected}
	Int Property WaitStage Auto Const Mandatory
		{the stage where enemies are in a pacification wait}
	Int Property DoneStage Auto Const Mandatory
		{the stage where the quest is done}
	Int Property AffectDistance Auto Const Mandatory
		{the distance where the affect is forced}
	Float Property QuestWaitTime Auto Const Mandatory
		{the amount of time to wait for dependent quests}

	Keyword Property AssimilationPartner Auto Const Mandatory
		{Partner keyword}
	Keyword Property AssimilationCombat Auto Const Mandatory
		{Partner from Combat keyword}
EndGroup

Actor kSavedPartner
Bool bForceAffect = false
Bool bWait = true
Bool bInitialized = false
Bool bStopping = false

; ======================================== EVENTS

Event Assimilation:ASS_Greeting.OnForceGreetTimeout(Assimilation:ASS_Greeting akSender, Var[] akArgs)
	ForceAffect()
EndEvent

Event OnQuestInit()
	If bInitialized || bStopping
		Return
	EndIf
	bInitialized = true
	bForceAffect = false

	Bool bPacificationIdle = ASS_Util.BoolSetting("bPacificationIdle:General")
	ASS_PlayerBehavior.SetPacificationIdle(bPacificationIdle)
	ASS_Util.DetailedDebug(GetName() + ": Init PacificationIdle:" + bPacificationIdle)

	RegisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")

	ASS_Message.Show(204)
EndEvent

Event OnQuestShutdown()
	If bStopping
		Return
	EndIf
	bStopping = true
	bForceAffect = false

	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
	UnregisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

; ======================================== SAVED PARTNER

Actor Function GetSavedPartner()
	Return kSavedPartner
EndFunction

Function SetSavedPartner(Actor akActor)
	kSavedPartner = akActor
EndFunction

Actor Function GetPartner()
	Actor kActor = Alias_Partner.GetActorRef()
	If kActor == None
		kActor = GetSavedPartner()
	EndIf
	Return kActor
EndFunction

Function EvaluatePartnerPackage()
	Utility.Wait(0.1)
	Actor kActor = GetPartner()
	If kActor
		kActor.EvaluatePackage(true)
	EndIf
EndFunction	

; ======================================== UTILITY

Function ForceAffect()
	If bForceAffect || bStopping
		Return
	EndIf
	bForceAffect = true
	Actor kActor = GetPartner()
	If kActor == None || kActor.IsDead() || GetStage() != StartingStage 
		ASS_Util.DetailedDebug(GetName() + ": Affect Skipped Actor:" + kActor + " Stage:" + GetStage())
		bForceAffect = false
		Return
	EndIf
	ASS_Message.Show(154)
	ASS_Util.MoveActorToActor(kActor, PlayerRef, AffectDistance)
	SetStage(AffectStage)
EndFunction

Function Affect()
	If bStopping
		Return
	EndIf

	Actor kActor = GetPartner()
	If kActor == None
		ASS_Util.DetailedDebug(GetName() + ": Skipping affect as Partner is None")
		Return
	EndIf

	If kActor.IsDead()
		ASS_Util.DetailedDebug(GetName() + ": Skipping affect for dead Partner:" + kActor)
		Return
	EndIf

	Bool bAssimilatedBefore = AssimilationQuest.IsRunning()

	ASS_Main.AffectActor(kActor)

	Bool bAssimilatedAfter = AssimilationQuest.IsRunning()

	Bool bJustAssimilated = !bAssimilatedBefore && bAssimilatedAfter

	ASS_Util.DetailedDebug(GetName() + ": JustAssimlated:" + bJustAssimilated)

	If bJustAssimilated
		ASS_PlayerBehavior.SetInPowerArmor(false)
		StartWait()
	Else
		; try to wait for gift quest to finish so you can get a gift and then get an ending
		Bool bFinished = !AssimilationGiftQuest.IsRunning()
		If !bFinished
			ASS_Util.DetailedDebug(GetName() + ": Waiting " + QuestWaitTime + " as Gift quest not finished")
			bFinished = ASS_Util.WaitForQuestToFinish(AssimilationGiftQuest, QuestWaitTime)
		EndIf
		If bFinished
			ASS_Util.DetailedDebug(GetName() + ": Gift quest finished")
			; for new assimilation companions and their dialogue it may mean that ending starts and then times out which means no ending for new companions
			If !ASS_Ending.StartEnding(kActor)
				StartWait()
			EndIf
		Else
			ASS_Util.DetailedDebug(GetName() + ": Gift quest did not finish")
			StartWait()
		EndIf
	EndIf
EndFunction

Function StartWait()
	If IsRunning()
		SetStage(WaitStage)
	EndIf
EndFunction

Function DoPacificationWait()
	ASS_PlayerBehavior.UnlockActorRef()
	Float f = ASS_Util.IntSetting("iPacification:General") as Float
	If f > 0
		While bWait
			bWait = false
			ASS_Message.Show(153, f)
			Utility.Wait(f)
		EndWhile
	EndIf
	SetStage(DoneStage)
EndFunction

Function ResetWait()
	bWait = true
EndFunction

Function FinishQuest()
	ASS_Message.Show(209)
	RemoveKeywords()
EndFunction

Function RemoveKeywords(Actor akActor = None)
	If akActor == None
		akActor = GetPartner()
	EndIf
	If akActor != None
		ASS_Main.RemoveKeywords(akActor)
	EndIf
EndFunction

Function AddCombatant(Actor akActor)
	ASS_CombatantsBehavior.AddCombatant(akActor)
EndFunction