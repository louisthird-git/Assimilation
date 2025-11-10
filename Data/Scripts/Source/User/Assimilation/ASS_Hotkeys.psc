Scriptname Assimilation:ASS_Hotkeys extends Quest Conditional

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

Bool bEnable
Bool bEnableTalk
Bool bGiveConsumableOnUse

; ========================================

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

Function Update()
	UpdateGiveConsumableOnUse()
	UpdateEnable()
	UpdateEnableTalk()
	UpdateSexEnable()
EndFunction

Function RefreshOnInit()
	Update()
EndFunction

Function RefreshOnLoad()
	Update()
EndFunction

Function SettingChange(String id)
	If id == "bGiveConsumableOnUse:Hotkeys"
		UpdateGiveConsumableOnUse()
	ElseIf id == "bEnable:General"
		UpdateEnable()
	ElseIf id == "bEnable:Talk"
		UpdateEnableTalk()
	ElseIf id == "bSexEnable:Talk"
		UpdateSexEnable()
	EndIf
EndFunction

Bool Function GiveConsumableOnUse()
	Return bGiveConsumableOnUse
EndFunction

; ========================================

Function RegularSave()
	ASS_Player.SaveRegular()
EndFunction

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
EndFunction

Function WaitForTalkQuestToStart()
	Int i = 0
	While !AssimilationTalkQuest.IsRunning() && i < (WaitSeconds*10)
		Utility.Wait(0.1)
		i += 1
	EndWhile
EndFunction

Function AssimilationHotkey()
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

Function PlayerHotkey()
	Actor p = PlayerRef

	If !bEnable || ASS_Deps.IsPlayerBusy()
		Return
	EndIf

	ASS_Util.ActorKeyword(p, AssimilationGagged, true)
	ASS_Util.ActorKeyword(p, AssimilationBlindfolded, true)
	ASS_Util.ActorKeyword(p, AssimilationArmsBound, true)
	ASS_Util.ActorKeyword(p, AssimilationLegsBound, true)
	ASS_Util.ActorKeyword(p, AssimilationChastity, true)

	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingGag(p), p, AssimilationGagged)
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingBlindfold(p), p, AssimilationBlindfolded)
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingWristCuffs(p) || ASS_Deps.IsWearingRealHandcuffs(p), p, AssimilationArmsBound)
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingLegCuffs(p), p, AssimilationLegsBound)
	ASS_Util.ConditionalActorKeyword(ASS_Deps.IsWearingChastity(p), p, AssimilationChastity)

	Int iChoice = Assimilation_PlayerMenu_Message.Show()
	If iChoice == 1
		StartTalk()
	ElseIf iChoice == 2
		Setup(PlayerRef, 0.1)
		p.EquipItem(AssimilationPushUpsPotion, false, true)	; +1 Strength reward already included in Potion effect
		If ASS_Util.BoolSetting("bBodyAffectedByActions:Areas")
			ASS_Body.Muscular(PlayerRef)
		EndIf
	ElseIf iChoice == 3
		Setup(PlayerRef, 0.1)
		p.EquipItem(AssimilationDancingPotion, false, true)	; +1 Charisma reward already included in Potion effect
		If ASS_Util.BoolSetting("bBodyAffectedByActions:Areas")
			ASS_Body.Thin(PlayerRef)
		EndIf
	ElseIf iChoice == 4
		Setup(PlayerRef, 0.1)
		p.EquipItem(AssimilationReadingPotion, false, true)	; +1 Intelligence reward already included in Potion effect
		If ASS_Util.BoolSetting("bBodyAffectedByActions:Areas")
			ASS_Body.Large(PlayerRef)
		EndIf
	ElseIf iChoice == 5
		Setup(PlayerRef, 0.1)
		p.EquipItem(AssimilationSittingPotion, false, true)		; +1 Endurance/HealRate reward already included in Potion effect
		If ASS_Util.BoolSetting("bBodyAffectedByActions:Areas")
			ASS_Body.Large(PlayerRef)
		EndIf
	ElseIf iChoice == 6
		Setup(PlayerRef, 0.1)
		AssimilationClapQuest.Start()
	ElseIf iChoice == 7
		Setup(PlayerRef, 0.1)
		AssimilationPrayQuest.Start()
	ElseIf iChoice == 8
		Setup(PlayerRef, 0.1)
		AssimilationSaluteQuest.Start()
	ElseIf iChoice == 9
		Setup(PlayerRef, 0.1)
		p.EquipItem(AssimilationMasturbationPotion, false, true)	; +1 Perception reward already included in Potion effect
		AssimilationMasturbationQuest.Start()
	ElseIf iChoice == 10
		ASS_Apparel.ShowBadWeatherMessage(p, true)
	ElseIf iChoice == 11
		ASS_Message.ShowPlayerInfoMessage()
	ElseIf iChoice == 12
		ASS_Body.ShowBodyweight(PlayerRef)
	EndIf

	ASS_Util.ActorKeyword(p, AssimilationGagged, true)
	ASS_Util.ActorKeyword(p, AssimilationBlindfolded, true)
	ASS_Util.ActorKeyword(p, AssimilationArmsBound, true)
	ASS_Util.ActorKeyword(p, AssimilationLegsBound, true)
	ASS_Util.ActorKeyword(p, AssimilationChastity, true)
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