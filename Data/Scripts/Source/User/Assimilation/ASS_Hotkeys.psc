Scriptname Assimilation:ASS_Hotkeys extends Quest Conditional
	{This script controls the hotkeys in the mod}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Apparel Property ASS_Apparel Auto Const Mandatory
		{Apparel script}
	Assimilation:ASS_Body Property ASS_Body Auto Const Mandatory
		{Body script}
	Assimilation:ASS_Player Property ASS_Player Auto Const Mandatory
		{Player script}
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
		{Retribution script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	GlobalVariable Property GameDaysPassed Auto Const Mandatory
		{The number of game days passed}
EndGroup

Group ModAssets
	ActorValue Property AssimilationHelmetToggle Auto Const Mandatory
		{if your last used helmet is equipped when combat starts and removed when it ends}
	ActorValue Property AssimilationGasMaskToggle Auto Const Mandatory
		{if your last used helmet is equipped when bad weather starts and removed when it ends}

	Quest Property AssimilationGiftQuest Auto Const Mandatory
		{Gift Quest}
	Quest Property AssimilationEndingQuest Auto Const Mandatory
		{Ending Quest}
	Quest Property AssimilationBehaviorQuest Auto Const Mandatory
		{Behavior Quest}
	Quest Property AssimilationQuest Auto Const Mandatory
		{Assimilation Quest}
	Quest Property AssimilationClosestEnemyQuest Auto Const Mandatory
		{Closest Enemy Quest -- starts Behavior Quest after finding the closest enemy}
	Quest Property AssimilationTalkQuest Auto Const Mandatory
		{Talk Quest}
	Quest Property AssimilationClapQuest Auto Const Mandatory
		{Clap Quest}
	Quest Property AssimilationMasturbationQuest Auto Const Mandatory
		{Masturbation Quest}
	Quest Property AssimilationPrayQuest Auto Const Mandatory
		{Pray Quest}
	Quest Property AssimilationSaluteQuest Auto Const Mandatory
		{Salute Quest}

	Message Property Assimilation_PlayerMenu_Message Auto Const Mandatory
		{Player Menu}

	Keyword Property AssimilationGagged Auto Const Mandatory
		{player gagged}
	Keyword Property AssimilationBlindfolded Auto Const Mandatory
		{player blindfolded}
	Keyword Property AssimilationArmsBound Auto Const Mandatory
		{player arms are bound like handcuffs}
	Keyword Property AssimilationLegsBound Auto Const Mandatory
		{player legs are bound}
	Keyword Property AssimilationChastity Auto Const Mandatory
		{player is sex restricted}

	Potion Property AssimilationPushUpsPotion Auto Const Mandatory
		{Push Ups Potion}
	Potion Property AssimilationDancingPotion Auto Const Mandatory
		{Dancing Potion}
	Potion Property AssimilationReadingPotion Auto Const Mandatory
		{Reading Potion}
	Potion Property AssimilationSittingPotion Auto Const Mandatory
		{Sitting Potion}
	Potion Property AssimilationMasturbationPotion Auto Const Mandatory
		{Masturbation Potion}

	Int Property WaitSeconds Auto Const Mandatory
		{seconds to wait for talk quest to start}
EndGroup

Group ConditionalAssets
	Bool Property RomanceEnabled Auto Conditional
		{Is romance enabled?}
	Bool Property TalkEnabled Auto Conditional
		{Is talk enabled?}
EndGroup

Bool bTalkStarting = false

; Hotkeys settings
Bool bEnable
Bool bEnableTalk
Bool bGiveConsumableOnUse
Bool bBodyAffectedByActions

; ======================================== UTILITY

Function UpdateGiveConsumableOnUse()
	bGiveConsumableOnUse = ASS_Util.BoolSetting("bGiveConsumableOnUse:Hotkeys")
EndFunction

Function UpdateEnable()
	bEnable = ASS_Util.BoolSetting("bEnable:General")
EndFunction

Function UpdateEnableTalk()
	bEnableTalk = ASS_Util.BoolSetting("bEnable:Talk")
	TalkEnabled = bEnableTalk
EndFunction

Function UpdateSexEnable()
	RomanceEnabled = ASS_Util.BoolSetting("bSexEnable:Talk")
EndFunction

Function UpdateBodyAffectedByActions()
	bBodyAffectedByActions = ASS_Util.BoolSetting("bBodyAffectedByActions:Areas")
EndFunction

Function Update()
	UpdateGiveConsumableOnUse()
	UpdateEnable()
	UpdateEnableTalk()
	UpdateSexEnable()
	UpdateBodyAffectedByActions()
EndFunction

Function RefreshOnInit()
	Update()
EndFunction

Function RefreshOnLoad()
	Update()
EndFunction

Event OnQuestInit()
	Update()
EndEvent

Function SettingChange(String id)
	If id == "bGiveConsumableOnUse:Hotkeys"
		UpdateGiveConsumableOnUse()
	ElseIf id == "bEnable:General"
		UpdateEnable()
	ElseIf id == "bEnable:Talk"
		UpdateEnableTalk()
	ElseIf id == "bSexEnable:Talk"
		UpdateSexEnable()
	ElseIf id == "bBodyAffectedByActions:Areas"
		UpdateBodyAffectedByActions()
	EndIf
EndFunction

Bool Function GiveConsumableOnUse()
	Return bGiveConsumableOnUse
EndFunction

; ========================================

; ========== ENTRY POINT ==========
Function RegularSave()
	ASS_Player.SaveRegular()
EndFunction

; ========== ENTRY POINT ==========
Function HelmetSave()
	ASS_Player.SaveHelmet()
EndFunction

Bool Function IsHelmetToggleEnabled()
	Return PlayerRef.GetValue(AssimilationHelmetToggle) == 1.0
EndFunction

Function EnableHelmetToggle()
	PlayerRef.SetValue(AssimilationHelmetToggle, 1.0)
EndFunction

Function DisableHelmetToggle()
	PlayerRef.SetValue(AssimilationHelmetToggle, 0.0)
EndFunction

; ========== ENTRY POINT ==========
Function HelmetToggle()
	If bEnable
		If IsHelmetToggleEnabled()
			ASS_Message.Show(141)
			DisableHelmetToggle()
		Else
			ASS_Message.Show(142)
			EnableHelmetToggle()
		EndIf
	EndIf
EndFunction

; ========== ENTRY POINT ==========
Function GasMaskSave()
	ASS_Player.SaveGasMask()
EndFunction

Bool Function IsGasMaskToggleEnabled()
	Return PlayerRef.GetValue(AssimilationGasMaskToggle) == 1.0
EndFunction

Function EnableGasMaskToggle()
	PlayerRef.SetValue(AssimilationGasMaskToggle, 1.0)
	ASS_Apparel.StartWeatherCheckTimer()
EndFunction

Function DisableGasMaskToggle()
	PlayerRef.SetValue(AssimilationGasMaskToggle, 0.0)
	ASS_Apparel.CancelWeatherCheckTimer()
EndFunction

; ========== ENTRY POINT ==========
Function GasMaskToggle()
	If bEnable
		If IsGasMaskToggleEnabled()
			ASS_Message.Show(144)
			DisableGasMaskToggle()
		Else
			ASS_Message.Show(145)
			EnableGasMaskToggle()
		EndIf
	EndIf
EndFunction

Function StartTalk()
	If bTalkStarting
		Return
	EndIf
	bTalkStarting = true
	If bEnable && bEnableTalk
		String s = " on " + GameDaysPassed.GetValue() + " game days"
		If AssimilationTalkQuest.IsRunning()
			ASS_Message.Show(157)
		Else
			AssimilationTalkQuest.Start()
			WaitForTalkQuestToStart()
			If AssimilationTalkQuest.IsRunning()
				ASS_Message.Show(156)
				ASS_Util.Debug(GetName() + ": Start to talk" + s)
			Else
				ASS_Message.Show(158)
				ASS_Util.Debug(GetName() + ": Failed to talk" + s)
			EndIf
		EndIf
	EndIf
	bTalkStarting = false
EndFunction

Function WaitForTalkQuestToStart()
	Int i = 0
	While !AssimilationTalkQuest.IsRunning() && i < (WaitSeconds*10)
		Utility.Wait(0.1)
		i += 1
	EndWhile
EndFunction

; ========== ENTRY POINT ==========
Function AssimilationHotkey()
	If !bEnable
		ASS_Util.Debug(GetName() + ": Mod is not enabled")
		Return
	EndIf
	If ASS_Deps.IsPlayerBusy()
		ASS_Util.Debug(GetName() + ": Player is busy")
		Return
	EndIf
	If AssimilationClosestEnemyQuest.IsRunning()
		ASS_Util.Debug(GetName() + ": ClosestEnemy quest is running")
		Return
	EndIf
	If AssimilationBehaviorQuest.IsRunning()
		ASS_Util.Debug(GetName() + ": Behavior quest is running")
		Return
	EndIf
	If AssimilationQuest.IsRunning()
		ASS_Message.Show(205)
		ASS_Util.Debug(GetName() + ": Assimilation quest is running")
		Return
	EndIf
	If AssimilationTalkQuest.IsRunning()
		ASS_Message.Show(157)
		ASS_Util.Debug(GetName() + ": Talk quest is running")
		Return
	EndIf
	If AssimilationGiftQuest.IsRunning()
		ASS_Message.Show(206)
		ASS_Util.Debug(GetName() + ": Gift quest is running")
		Return
	EndIf
	If AssimilationEndingQuest.IsRunning()
		ASS_Message.Show(207)
		ASS_Util.Debug(GetName() + ": Ending quest is running")
		Return
	EndIf
	AssimilationClosestEnemyQuest.Start()
EndFunction

; ========== ENTRY POINT ==========
Function PlayerHotkey()
	Actor p = PlayerRef

	If !bEnable
		ASS_Util.Debug(GetName() + ": Mod is not enabled")
		Return
	EndIf
	If ASS_Deps.IsPlayerBusy()
		ASS_Util.Debug(GetName() + ": Player is busy")
		Return
	EndIf

	RemoveKeywords(p)
	AddKeywords(p)

	Int iChoice = Assimilation_PlayerMenu_Message.Show()
	If iChoice == 1
		StartTalk()
	ElseIf iChoice == 2
		Setup(PlayerRef, 0.1)
		p.EquipItem(AssimilationPushUpsPotion, false, true)	; +1 Strength reward already included in Potion effect
		If bBodyAffectedByActions
			ASS_Body.Muscular(PlayerRef)
		EndIf
	ElseIf iChoice == 3
		Setup(PlayerRef, 0.1)
		p.EquipItem(AssimilationDancingPotion, false, true)	; +1 Charisma reward already included in Potion effect
		If bBodyAffectedByActions
			ASS_Body.Thin(PlayerRef)
		EndIf
	ElseIf iChoice == 4
		Setup(PlayerRef, 0.1)
		p.EquipItem(AssimilationReadingPotion, false, true)	; +1 Intelligence reward already included in Potion effect
		If bBodyAffectedByActions
			ASS_Body.Large(PlayerRef)
		EndIf
	ElseIf iChoice == 5
		Setup(PlayerRef, 0.1)
		p.EquipItem(AssimilationSittingPotion, false, true)		; +1 Endurance/HealRate reward already included in Potion effect
		If bBodyAffectedByActions
			ASS_Body.Large(PlayerRef)
		EndIf
	ElseIf iChoice == 6
		StartQuest(AssimilationClapQuest)
	ElseIf iChoice == 7
		StartQuest(AssimilationPrayQuest)
	ElseIf iChoice == 8
		StartQuest(AssimilationSaluteQuest)
	ElseIf iChoice == 9
		If StartQuest(AssimilationMasturbationQuest)
			p.EquipItem(AssimilationMasturbationPotion, false, true)	; +1 Perception reward already included in Potion effect
		EndIf
	ElseIf iChoice == 10
		ASS_Apparel.ShowBadWeatherMessage(p, true)
	ElseIf iChoice == 11
		ASS_Message.ShowAssimilationInfoMessage()
	ElseIf iChoice == 12
		ASS_Retribution.ShowRetributionInfoMessage()
	ElseIf iChoice == 13
		ASS_Body.ShowBodyweight(PlayerRef)
	EndIf

	RemoveKeywords(p)
EndFunction

Bool Function StartQuest(Quest q)
	If !q.IsRunning()
		Setup(PlayerRef, 0.1)
		Return q.Start()
	EndIf
	Return false
EndFunction

Function AddKeywords(Actor a)
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingGag(a), a, AssimilationGagged)
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingBlindfold(a), a, AssimilationBlindfolded)
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingWristCuffs(a) || ASS_Deps.IsWearingRealHandcuffs(a), a, AssimilationArmsBound)
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingLegCuffs(a), a, AssimilationLegsBound)
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingChastity(a), a, AssimilationChastity)
EndFunction

Function RemoveKeywords(Actor a)
	ASS_Util.ActorKeyword(a, AssimilationGagged, true)
	ASS_Util.ActorKeyword(a, AssimilationBlindfolded, true)
	ASS_Util.ActorKeyword(a, AssimilationArmsBound, true)
	ASS_Util.ActorKeyword(a, AssimilationLegsBound, true)
	ASS_Util.ActorKeyword(a, AssimilationChastity, true)
EndFunction

Function Setup(Actor akActor, Float afTime)
	If akActor != Game.GetPlayer()
		Return
	EndIf

	If UI.IsMenuOpen("PipboyMenu")
		UI.CloseMenu("PipboyMenu")
		Utility.Wait(0.1)
	EndIf

	If !Utility.IsInMenuMode() && PlayerRef.GetAnimationVariableBool("IsFirstPerson") && Game.GetCameraState() == 0
		Game.ForceThirdPerson()
		Utility.Wait(0.1)
	EndIf

	Utility.Wait(afTime)
EndFunction