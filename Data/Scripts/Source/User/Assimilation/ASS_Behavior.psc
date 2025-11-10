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
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_PlayerBehavior Property ASS_PlayerBehavior Auto Const Mandatory
		{Player Behavior script}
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
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{The partner}
	RefCollectionAlias Property Alias_Combatants Auto Const Mandatory
		{The combatants}

	Int Property StartingStage Auto Const Mandatory
		{the quest starting stage}
	Int Property AffectStage Auto Const Mandatory
		{the stage where the player is affected}
	Int Property AffectDistance Auto Const Mandatory
		{the distance where the affect is forced}

	GlobalVariable Property AssimilationRelocate Auto Const Mandatory
		{Is relocation allowed?}
	GlobalVariable Property AssimilationTheft Auto Const Mandatory
		{Is theft allowed?}
	GlobalVariable Property AssimilationOverseer Auto Const Mandatory
		{Is overseer allowed?}
	GlobalVariable Property AssimilationDismiss Auto Const Mandatory
		{Is companion dismiss allowed?}
	GlobalVariable Property AssimilationReward Auto Const Mandatory
		{Is reward allowed?}

	Keyword Property AssimilationPartner Auto Const Mandatory
		{Partner keyword}
	Keyword Property AssimilationCombat Auto Const Mandatory
		{Partner from Combat keyword}
	Keyword Property AssimilationReserved Auto Const Mandatory
		{Reference has already been reserved}
EndGroup

Actor kSavedPartner
Bool bForceAffect = false
Bool bWait = true

; ======================================== EVENTS

Event Assimilation:ASS_Greeting.OnForceGreetTimeout(Assimilation:ASS_Greeting akSender, Var[] akArgs)
	ForceAffect()
EndEvent

Event OnQuestInit()
	Bool bPacificationIdle = ASS_Util.BoolSetting("bPacificationIdle:General")
	ASS_PlayerBehavior.SetPacificationIdle(bPacificationIdle)
	ASS_Util.DetailedDebug(GetName() + ": Init PacificationIdle:" + bPacificationIdle)
	RegisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
	ASS_Message.Show(204)
EndEvent

Event OnQuestShutdown()
	UnregisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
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
	If bForceAffect
		Return
	EndIf
	bForceAffect = true
	Actor kActor = GetPartner()
	If kActor == None || kActor.IsDead() || GetStage() != StartingStage 
		ASS_Util.DetailedDebug(GetName() + ": Affect Skipped Actor:" + kActor + " Stage:" + GetStage())
		Return
	EndIf
	ASS_Message.Show(154)
	ASS_Util.MoveActorToActor(kActor, PlayerRef, AffectDistance)
	SetStage(AffectStage)
EndFunction

Bool Function Affect()
	Actor kActor = GetPartner()
	Bool bRelocate = AssimilationRelocate.GetValue() as Bool
	Bool bTheft = AssimilationTheft.GetValue() as Bool
	Bool bOverseer = AssimilationOverseer.GetValue() as Bool
	Bool bDismiss = AssimilationDismiss.GetValue() as Bool
	Bool bReward = AssimilationReward.GetValue() as Bool
	Bool bAssimilatedBefore = AssimilationQuest.IsRunning()
	ASS_Main.AffectActor(kActor, bRelocate, bTheft, bOverseer, bDismiss, bReward)
	Bool bAssimilatedAfter = AssimilationQuest.IsRunning()
	Bool bJustAssimilated = !bAssimilatedBefore && bAssimilatedAfter
	ASS_Util.DetailedDebug(GetName() + ": JustAssimlated:" + bJustAssimilated)
	If bJustAssimilated
		ASS_PlayerBehavior.SetInPowerArmor(false)
	Else
		StartEnding(kActor)
	EndIf
	Return bJustAssimilated
EndFunction

Function StartEnding(Actor akActor)
	Bool bEnable = ASS_Util.BoolSetting("bEnable:General")
	Bool bEnableEndings = ASS_Util.BoolSetting("bEnable:Endings")
	Bool bRomanceEnabled = ASS_Util.BoolSetting("bSexEnable:Talk")
	If !bEnable || !bEnableEndings || !bRomanceEnabled || akActor == None
		ASS_Util.Debug(GetName() + ": Skip Ending due to settings. Enable:" + bEnable + " EnableEndings:" + bEnableEndings + " RomanceEnabled:" + bRomanceEnabled + " Partner:" + akActor)
	Else
		Int iFaction = ASS_Util.DetermineFaction(akActor)
		If SameAlways(iFaction) || ASS_Util.EndingFactionChancePasses(iFaction)
			ASS_Util.Debug(GetName() + ": Start Ending for Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ") Partner:" + akActor + " AssimilationPartner:" + akActor.HasKeyword(AssimilationPartner) + " AssimilationCombat:" + akActor.HasKeyword(AssimilationCombat))
			Bool bStarted = AssimilationEndingQuest.Start()
			ASS_Util.Debug(GetName() + ": Attempted to start Ending quest, success? " + bStarted)
		Else
			ASS_Util.Debug(GetName() + ": Ending faction chance setting failed for Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ") Partner:" + akActor)
		EndIf
	EndIf
EndFunction

Function StartWait()
	ASS_PlayerBehavior.UnlockActorRef()
	Float f = ASS_Util.IntSetting("iPacification:General") as Float
	If f > 0
		While bWait
			bWait = false
			ASS_Message.Show(153, f)
			Utility.Wait(f)
		EndWhile
	EndIf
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

Bool Function SameAlways(Int aiFaction)
	Return ASS_Faction.Assimilated() && aiFaction == ASS_Faction.GetAssimilatedFactionEnum() && ASS_Util.BoolSetting("bSameAlwaysOccurs:Endings")
EndFunction

Function AddCombatant(Actor akActor)
	If Alias_Combatants != None && akActor != None && Alias_Combatants.Find(akActor) < 0 && !akActor.HasKeyword(AssimilationReserved)
		Alias_Combatants.AddRef(akActor)
		RegisterForHitEvent(akActor)
	EndIf
EndFunction