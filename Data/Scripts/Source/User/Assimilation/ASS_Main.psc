Scriptname Assimilation:ASS_Main extends Quest
	{The player is affected in some way after an animation}

AAF:AAF_API AAF_API = None

Group ModScripts
	Assimilation:ASS_Hotkeys Property ASS_Hotkeys Auto Const Mandatory
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
	Assimilation:ASS_Hair Property ASS_Hair Auto Const Mandatory
	Assimilation:ASS_Apparel Property ASS_Apparel Auto Const Mandatory
	Assimilation:ASS_Body Property ASS_Body Auto Const Mandatory
	Assimilation:ASS_FEV Property ASS_FEV Auto Const Mandatory
	Assimilation:ASS_Skin Property ASS_Skin Auto Const Mandatory
	Assimilation:ASS_Face Property ASS_Face Auto Const Mandatory
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
	Assimilation:ASS_Behavior Property ASS_Behavior Auto Const Mandatory
	Assimilation:ASS_Talk Property ASS_Talk Auto Const Mandatory
	Assimilation:ASS_Player Property ASS_Player Auto Const Mandatory
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
	Assimilation:ASS_HitSquad Property ASS_HitSquad Auto Const Mandatory
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
	Assimilation:ASS_Ending Property ASS_Ending Auto Const Mandatory
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
	Quest Property MQ102 Auto Const Mandatory
		{Leaving Vault 111}
	Faction Property CurrentCompanionFaction Auto Const Mandatory
	Faction Property PlayerAllyFaction Auto Const Mandatory
	Faction Property PlayerFaction Auto Const Mandatory
	Faction Property PlayerFriendFaction Auto Const Mandatory
	Faction Property PotentialCompanionFaction Auto Const Mandatory
EndGroup

Group ModAssets
	Quest Property AssimilationBehaviorQuest Auto Const Mandatory
		{behavior quest to reset the wait time}
	Faction Property AssimilationCharmedFaction Auto Const Mandatory
		{Assimilation Charmed Faction}
	ReferenceAlias Property Partner_Alias Auto Const Mandatory
		{partner in the behavior quest}
	GlobalVariable Property AssimilationRomance Auto Const Mandatory
		{romance available?}
	GlobalVariable Property AssimilationRelocate Auto Const Mandatory
		{relocation allowed?}
	GlobalVariable Property AssimilationTheft Auto Const Mandatory
		{theft allowed?}
	GlobalVariable Property AssimilationOverseer Auto Const Mandatory
		{overseer allowed?}
	GlobalVariable Property AssimilationDismiss Auto Const Mandatory
		{companion dismiss allowed?}
	GlobalVariable Property AssimilationReward Auto Const Mandatory
		{reward allowed?}

	FormList Property Assimilation_Keywords Auto Const Mandatory
		{Keywords below}
	Keyword Property AssimilationPartner Auto Const Mandatory
		{last partner the player had}

	; what was the last action from
	Keyword Property AssimilationCombat Auto Const Mandatory
	Keyword Property AssimilationSex Auto Const Mandatory
	Keyword Property AssimilationHelp Auto Const Mandatory
	Keyword Property AssimilationHug Auto Const Mandatory
	Keyword Property AssimilationKiss Auto Const Mandatory
	Keyword Property AssimilationRape Auto Const Mandatory
	Keyword Property AssimilationPose Auto Const Mandatory
	Keyword Property AssimilationMasturbation Auto Const Mandatory
	Keyword Property AssimilationPlease Auto Const Mandatory
	Keyword Property AssimilationProstitution Auto Const Mandatory

	ActorValue Property AssimilationInfoAffectCombatAV Auto Const Mandatory
		{number of times actor affected or player has been affected from combat}
	ActorValue Property AssimilationInfoAffectSexAV Auto Const Mandatory
		{number of times actor affected or player has been affected from sex}
	ActorValue Property AssimilationInfoAffectProstitutionAV Auto Const Mandatory
		{number of times actor affected or player has been affected from prostitution}

	String Property VersionHeader Auto Const Mandatory
		{The version header shown in MCM - REMEMBER TO UPDATE GetVersion Function}
EndGroup

; MCM Settings
Bool bEnable = true
Bool bEnableSex = false
Bool bEnableAssimilation = false
Bool bEnableXp = false
Bool bEnableArea = false
Bool bBodyAffectedByActions = false

; Internal
Bool bAffectLock = false
Bool bStartingUp = false
Bool bShuttingDown = false
Int iRestartCount = 0
String sVersion = ""

; ======================================== VERSION

String Function GetVersion()
	Return "4.1"   ; REMEMBER TO UPDATE VersionHeader Property
EndFunction

; ======================================== STARTUP AND SHUTDOWN

Function PerformUpdateIfNeeded()
	If sVersion != GetVersion()
		ASS_Util.Note("Updating from version " + sVersion + " to " + GetVersion())
		Shutdown()
		Int i = 0
		While bShuttingDown && i < 30
			Utility.Wait(1.0)
			i += 1
		EndWhile

		; perform any necessary updates
		ASS_Hotkeys.Update()
		ASS_Util.Update()
		ASS_Deps.Update()
		ASS_Hair.Update()
		ASS_Apparel.Update()
		ASS_FEV.Update()
		ASS_Body.Update()
		ASS_Skin.Update()
		ASS_Face.Update()
		ASS_Faction.Update()
		ASS_Retribution.Update()
		ASS_HitSquad.Update()
		ASS_Theft.Update()
		ASS_Ending.Update()
		ASS_Overseer.Update()

		sVersion = GetVersion()
		ASS_Util.Note("Updated to version " + sVersion)
		Startup()
		While bStartingUp
			Utility.Wait(1.0)
		EndWhile
	Else
		ASS_Util.Debug("Main: no update needed")
	EndIf
EndFunction

Function Startup()
	if !bStartingUp
		bStartingUp = true
		ASS_Util.Log("Main: starting")
		ReadSettings()

		AssimilationCharmedFaction.SetAlly(PotentialCompanionFaction)
		AssimilationCharmedFaction.SetAlly(CurrentCompanionFaction)
		AssimilationCharmedFaction.SetAlly(PlayerAllyFaction)
		AssimilationCharmedFaction.SetAlly(PlayerFriendFaction)
		AssimilationCharmedFaction.SetAlly(PlayerFaction)

		RegisterForExternalEvent("OnMCMSettingChange|" + ASS_Util.GetModName(), "OnMCMSettingChange")
		RegisterForRemoteEvent(PlayerRef, "OnPlayerLoadGame")

		CheckFO4StringUtils()
		RegisterAAF(true)

		ASS_Hotkeys.RefreshOnInit()
		ASS_Deps.RefreshOnInit()
		ASS_Hair.RefreshOnInit()
		ASS_Body.RefreshOnInit()
		ASS_Apparel.RefreshOnInit()
		ASS_Skin.RefreshOnInit()
		ASS_Face.RefreshOnInit()
		ASS_Player.RefreshOnInit()
		ASS_Talk.RefreshOnInit()
		ASS_Retribution.RefreshOnInit()
		ASS_HitSquad.RefreshOnInit()
		ASS_Theft.RefreshOnInit()
		ASS_Ending.RefreshOnInit()
		ASS_Overseer.RefreshOnInit()

		bStartingUp = false
		ASS_Util.Note("started")
	EndIf
EndFunction

Function CheckFO4StringUtils()
	If !ASS_Deps.IsFO4StringUtilsInstalled()
		ASS_Util.Note("ERROR: FO4StringUtils is required and not detected")
		Return
	EndIf
	ASS_Util.Log("FO4StringUtils Installed. VersionInfo:" + FO4StringUtils.VersionInfo())
EndFunction

Bool Function IsAAFAvailable()
	Return AAF_API != None
EndFunction

Function RegisterAAF(Bool abUpdate = false)
	If abUpdate
		ReadSettings()
	EndIf
	If bEnable && bEnableSex
		AssimilationRomance.SetValue(1)
		AAF_API = Game.GetFormFromFile(0x00000F99, "AAF.esm") as AAF:AAF_API
		If IsAAFAvailable()
			RegisterForCustomEvent(AAF_API, "OnAnimationStart")
			RegisterForCustomEvent(AAF_API, "OnAnimationStop")
			ASS_Util.Debug("Main: Registered AAF")
		Else
	 		ASS_Util.Log("Main: Animations will not work as AAF was not found")
		EndIf
	Else
		AssimilationRomance.SetValue(0)
		UnregisterAAF()
	EndIf
EndFunction

Function UnregisterAAF(Bool abUpdate = false)
	If abUpdate
		ReadSettings()
	EndIf
	If IsAAFAvailable()
		UnregisterForCustomEvent(AAF_API, "OnAnimationStart")
		UnregisterForCustomEvent(AAF_API, "OnAnimationStop")
		ASS_Util.Debug("Main: Unregistered AAF")
		AAF_API = None
	EndIf
EndFunction

Function UpdateAAF()
	UnregisterAAF()
	RegisterAAF(true)
EndFunction

Function Shutdown()
	If !bShuttingDown
		bShuttingDown = true
		ASS_Util.Log("Main: stopping")

		UnregisterForExternalEvent("OnMCMSettingChange|" + ASS_Util.GetModName())
		UnregisterForRemoteEvent(PlayerRef, "OnPlayerLoadGame")
		UnregisterAAF(true)

		bShuttingDown = false
		ASS_Util.Note("stopped")
	EndIf
EndFunction

Function Restart()
	iRestartCount += 1
	Utility.Wait(1.0)
	If iRestartCount <= 1
		Shutdown()
		While bShuttingDown
			Utility.Wait(1.0)
		EndWhile
		Startup()
		While bStartingUp
			Utility.Wait(1.0)
		EndWhile
	EndIf
	iRestartCount -= 1
EndFunction

; ======================================== EVENTS

Event OnQuestInit()
	ASS_Util.Log("Main: initializing")
	If MQ102.GetCurrentStageID() >= 10
		Startup()
	Else
		ASS_Util.Note("initialized (will start later)")
		RegisterForRemoteEvent(MQ102, "OnStageSet")
	EndIf
EndEvent

Event Quest.OnStageSet(Quest akSender, Int auiStageID, Int auiItemID)
	If akSender == MQ102 && auiStageID >= 10
		Startup()
		UnregisterForRemoteEvent(MQ102, "OnStageSet")
	EndIf
EndEvent

Event OnQuestShutdown()
	Shutdown()
EndEvent

Event Actor.OnPlayerLoadGame(Actor akSender)
	If bAffectLock
		ASS_Util.Note("WARNING: Recovered from a previous affect lock")
		bAffectLock = false
	EndIf
	PerformUpdateIfNeeded()

	AssimilationCharmedFaction.SetAlly(PotentialCompanionFaction)
	AssimilationCharmedFaction.SetAlly(CurrentCompanionFaction)
	AssimilationCharmedFaction.SetAlly(PlayerAllyFaction)
	AssimilationCharmedFaction.SetAlly(PlayerFriendFaction)
	AssimilationCharmedFaction.SetAlly(PlayerFaction)

	RegisterForExternalEvent("OnMCMSettingChange|" + ASS_Util.GetModName(), "OnMCMSettingChange")
	RegisterForRemoteEvent(PlayerRef, "OnPlayerLoadGame")

	UpdateAAF()

	ASS_Hotkeys.RefreshOnLoad()
	ASS_Deps.RefreshOnLoad()
	ASS_Hair.RefreshOnLoad()
	ASS_Body.RefreshOnLoad()
	ASS_Apparel.RefreshOnLoad()
	ASS_Skin.RefreshOnLoad()
	ASS_Face.RefreshOnLoad()
	ASS_Player.RefreshOnLoad()
	ASS_Talk.RefreshOnLoad()
	ASS_Retribution.RefreshOnLoad()
	ASS_HitSquad.RefreshOnLoad()
	ASS_Theft.RefreshOnLoad()
	ASS_Ending.RefreshOnLoad()
	ASS_Overseer.RefreshOnLoad()
EndEvent

Function ReadSettings()
	bEnable = ASS_Util.BoolSetting("bEnable:General")
	bEnableSex = ASS_Util.BoolSetting("bEnableSex:General")
	bEnableAssimilation = ASS_Util.BoolSetting("bEnable:Assimilation")
	bEnableXp = ASS_Util.BoolSetting("bEnableXp:General")
	bEnableArea = ASS_Util.BoolSetting("bEnable:Areas")
	bBodyAffectedByActions = ASS_Util.BoolSetting("bBodyAffectedByActions:Areas")
EndFunction

Function OnMCMSettingChange(String asModName, String id)
	If asModName == ASS_Util.GetModName()
		If id == "bEnable:General" || id == "bEnableSex:General"
			UpdateAAF()
		ElseIf id == "bEnable:Assimilation" || id == "bEnableXp:General" || id == "bEnable:Areas" || id == "bBodyAffectedByActions:Areas"
			ReadSettings()
		EndIf

		ASS_Util.CheckSettingForLeadingWhitespace(id)

		ASS_Hotkeys.SettingChange(id)
		ASS_Assimilation.SettingChange(id)
		ASS_Apparel.SettingChange(id)
		ASS_Hair.SettingChange(id)
		ASS_Body.SettingChange(id)
		ASS_Skin.SettingChange(id)
		ASS_Face.SettingChange(id)
		ASS_Player.SettingChange(id)
		ASS_Retribution.SettingChange(id)
		ASS_HitSquad.SettingChange(id)
		ASS_Theft.SettingChange(id)
		ASS_Ending.SettingChange(id)
		ASS_Overseer.SettingChange(id)
	EndIf
EndFunction

Event AAF:AAF_API.OnAnimationStart(AAF:AAF_API akSender, Var[] akArgs)
	OnAnimation(akSender, akArgs, true, "Start")
EndEvent

Event AAF:AAF_API.OnAnimationStop(AAF:AAF_API akSender, Var[] akArgs)
	OnAnimation(akSender, akArgs, false, "Stop")
EndEvent

Function OnAnimation(AAF:AAF_API akSender, Var[] akArgs, Bool abStart, String abType)
	Actor[] kActors = Utility.VarToVarArray(akArgs[1]) as Actor[]

	Bool bNotPlayer = kActors.Find(PlayerRef) < 0
	String s = "Main: Skip AAF " + abType + " as "
	If ASS_Util.CheckDebug(!bEnable, s + "the mod is disabled") || ASS_Util.CheckDebug(!bEnableSex, s + "it was disabled") || ASS_Util.CheckDebug(bNotPlayer, s + "not with player")
		Return
	EndIf

	; Position is in akArgs[2]
	String sPosition = akArgs[2] as String

	; Tags are in akArgs[3]
	String[] sTags = Utility.VarToVarArray(akArgs[3]) as String[]

	; Meta is in akArgs[4]
	String[] sMeta = ASS_Util.StringSplit(akArgs[4] as String, ",")

	ASS_Util.DetailedDebug("Main: AAF " + abType + " Actors:" + kActors + " Position:" + sPosition + " Tags:" + sTags + " Meta:" + sMeta)

	Bool bRape = ASS_Util.IsRape(sTags, sMeta)
	Bool bHug = ASS_Util.IsHugging(sTags, sMeta)
	Bool bKiss = ASS_Util.IsKissing(sTags, sMeta)
	Bool bPose = ASS_Util.IsPose(sTags, sMeta)
	Bool bMasturbation = ASS_Util.IsMasturbation(sTags, sMeta)
	Bool bPlease = ASS_Util.IsPlease(sTags, sMeta)
	Bool bProstitution = ASS_Util.IsProstitution(sTags, sMeta)
	Bool bTooFew = kActors.Length < 1 || (kActors.Length == 1 && !bMasturbation)

	If ASS_Util.CheckDebug(bTooFew, s + "too few actors")
		Return
	EndIf

	Actor kActor
	If bMasturbation
		kActor = PlayerRef
	Else
		Actor[] kExclusions = new Actor[0]
		kExclusions.Add(PlayerRef)
		kActor = ASS_Util.DeterminePartner(kActors, kExclusions)
		If ASS_Util.CheckDebug(kActor == None, s + "the partner could not be determined")
			Return
		EndIf
	EndIf

	Int iFaction = ASS_Util.DetermineFaction(kActor)

	ASS_Util.DetailedDebug("Main: AAF " + abType + " Faction:" + ASS_Enum.FN(iFaction) + "(" + iFaction + ") Partner:" + kActor.GetActorBase().GetName() + " " + kActor)

	If abStart
		ASS_API.SRB(iFaction, kActor, true, bRape, bHug, bKiss, bPose, bMasturbation, bPlease, bProstitution)
	Else
		ASS_API.SRE(iFaction, kActor, true, bRape, bHug, bKiss, bPose, bMasturbation, bPlease, bProstitution)
		StartAffect(kActor, bPlease, bKiss, bHug, bMasturbation, bRape, bProstitution, bPose)
	EndIf
EndFunction

; ======================================== AFFECT

Bool Function SameAlways(Int f, Bool abArea)
	String sPage
	If abArea
		sPage = "Areas"
	Else
		sPage = "Assimilation"
	EndIf
	Return ASS_Faction.Assimilated() && f == ASS_Faction.GetAssimilatedFactionEnum() && ASS_Util.BoolSetting("bSameAlwaysAffected:" + sPage)
EndFunction

Bool Function OverridenBoolSetting(String asSetting, Bool abArea)
	String sPage
	If ASS_Faction.Assimilated()
		If abArea
			sPage = asSetting + ":Areas"
		Else
			sPage = asSetting + ":Assimilation"
		EndIf
	Else
		sPage = asSetting + ":General"
	EndIf
	Return ASS_Util.BoolSetting(sPage)
EndFunction

Bool Function RapeOnly(Bool abArea)
	Return OverridenBoolSetting("bRapeOnly", abArea)
EndFunction

Bool Function IgnoreHug(Bool abArea)
	Return OverridenBoolSetting("bBlockHugging", abArea)
EndFunction

Bool Function IgnoreKiss(Bool abArea)
	Return OverridenBoolSetting("bBlockKissing", abArea)
EndFunction

Bool Function AreaChancePasses(Bool abCombat, Bool abHelp, Bool abSex)
	If abCombat
		Return ASS_Util.ChancePasses("iCombat:Areas")
	ElseIf abHelp
		Return ASS_Util.ChancePasses("iHelp:Areas")
	ElseIf abSex
		Return ASS_Util.ChancePasses("iSex:Areas")
	EndIf
	Return false
EndFunction

Bool Function SkipSex(Bool abArea, Bool abSex, Bool abRape, Bool abHug, Bool abKiss, Bool abPose)
	Return abSex && ((!abRape && RapeOnly(abArea)) || (abHug && IgnoreHug(abArea)) || (abKiss && IgnoreKiss(abArea)) || abPose)
EndFunction

Bool Function GetFeature(GlobalVariable gv)
	Return gv.GetValue() as Bool
EndFunction

Function AffectActor(Actor akActor)
	AffectActorBase(akActor, GetFeature(AssimilationRelocate), GetFeature(AssimilationTheft), GetFeature(AssimilationOverseer), GetFeature(AssimilationDismiss), GetFeature(AssimilationReward))
EndFunction

Function AffectActorBase(Actor akActor, Bool abRelocate = true, Bool abTheft = true, Bool abOverseer = true, Bool abDismiss = true, Bool abReward = true)
	If ASS_Util.CheckDebug(akActor == None, "Main: Skip affect as no Actor") || ASS_Util.CheckDebug(bAffectLock, "Main: Skip affect as one already running")
		Return
	EndIf

	bAffectLock = true

	Int iFaction = ASS_Util.DetermineFaction(akActor)
	ASS_Util.Debug("Main: Affect by Partner Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ")")

	Bool bCombat = akActor.HasKeyword(AssimilationCombat)
	Bool bHelp = akActor.HasKeyword(AssimilationHelp)
	Bool bSex = akActor.HasKeyword(AssimilationSex)
	Bool bRape = akActor.HasKeyword(AssimilationRape)
	Bool bHug = akActor.HasKeyword(AssimilationHug)
	Bool bKiss = akActor.HasKeyword(AssimilationKiss)
	Bool bPose = akActor.HasKeyword(AssimilationPose)
	Bool bPlease = akActor.HasKeyword(AssimilationPlease)
	Bool bMasturbation = akActor.HasKeyword(AssimilationMasturbation)
	Bool bProstitution = akActor.HasKeyword(AssimilationProstitution)

	ASS_API.SAB(iFaction, akActor, bCombat, bHelp, bSex, bRape, bHug, bKiss, bPose, bMasturbation, bPlease, bProstitution)

	If bEnable
		If bCombat
			akActor.ModValue(AssimilationInfoAffectCombatAV, 1)
			PlayerRef.ModValue(AssimilationInfoAffectCombatAV, 1)
		EndIf
		If bSex
			akActor.ModValue(AssimilationInfoAffectSexAV, 1)
			PlayerRef.ModValue(AssimilationInfoAffectSexAV, 1)
		EndIf
		If bProstitution
			akActor.ModValue(AssimilationInfoAffectProstitutionAV, 1)
			PlayerRef.ModValue(AssimilationInfoAffectProstitutionAV, 1)
		EndIf
	EndIf

	String sSettings = " Enable:" + bEnable + " Relocate:" + abRelocate + " Theft:" + abTheft + " Overseer:" + abOverseer + " Dismiss:" + abDismiss + " Reward:" + abReward + " Combat:" + bCombat + " Help:" + bHelp + " Sex:" + bSex + " Rape:" + bRape + " Hug:" + bHug + " Kiss:" + bKiss + " Pose:" + bPose + " Masturbation:" + bMasturbation + " Please:" + bPlease + " Prostitution:" + bProstitution

	Bool bSkipSexAssimilation = SkipSex(false, bSex, bRape, bHug, bKiss, bPose)
	If !bEnable || !bEnableAssimilation || bSkipSexAssimilation
		ASS_Util.Debug("Main: Skip assimilation affect due to settings." + sSettings + " EnableAssimilation:" + bEnableAssimilation + " SkipSexAssimilation:" + bSkipSexAssimilation)
	Else
		; Assimilate player
		If SameAlways(iFaction, false) || ASS_Util.AssimilationFactionChancePasses(iFaction)
			ASS_Faction.AffectFaction(iFaction, akActor, abRelocate, abTheft, abOverseer, abDismiss, abReward, bCombat, bHelp, bSex, bRape, bHug, bKiss, bPose, bProstitution)
		Else
			ASS_Util.Debug("Main: Assimilation faction chance setting failed")
		EndIf
	EndIf

	If bEnable && bEnableXp
		RewardXP(bCombat, bHelp, bSex, bRape, bHug, bKiss, bPose)
	Else
		ASS_Util.Debug("Main: Skip XP reward due to settings. Enable:" + bEnable + " EnableXp:" + bEnableXp)
	EndIf

	Bool bAreaChance = AreaChancePasses(bCombat, bHelp, bSex)
	Bool bSkipSexArea = SkipSex(true, bSex, bRape, bHug, bKiss, bPose)
	If !bEnable || !bEnableArea || !bAreaChance || bSkipSexArea
		ASS_Util.Debug("Main: Skip area affect due to settings." + sSettings + " AreaChance:" + bAreaChance + " EnableArea:" + bEnableArea + " SkipSexArea:" + bSkipSexArea)
	Else
		; Check if player areas are affected by the faction
		If SameAlways(iFaction, true) || ASS_Util.AreasFactionChancePasses(iFaction)
			; Affect player skin
			If ASS_Util.ChancePasses("iSkin:Areas")
				ASS_Skin.AffectFaction(iFaction, akActor)
			Else
				ASS_Util.Debug("Main: Skin chance setting iSkin:Areas failed")
			EndIf

			; Affect player hair
			If ASS_Util.ChancePasses("iHair:Areas")
				ASS_Hair.AffectFaction(iFaction, akActor)
			Else
				ASS_Util.Debug("Main: Hair chance setting iHair:Areas failed")
			EndIf

			; Affect player face
			If ASS_Util.ChancePasses("iFace:Areas")
				ASS_Face.AffectFaction(iFaction, akActor)
			Else
				ASS_Util.Debug("Main: Face chance setting iFace:Areas failed")
			EndIf

			; Affect player body
			If ASS_Util.ChancePasses("iBody:Areas")
				ASS_Body.AffectFaction(iFaction, akActor)
			Else
				ASS_Util.Debug("Main: Body chance setting iBody:Areas failed")
			EndIf

			; Affect player apparel
			If ASS_Util.ChancePasses("iApparel:Areas")
				ASS_Apparel.AffectFaction(iFaction, akActor)
			Else
				ASS_Util.Debug("Main: Apparel chance setting iApparel:Areas failed")
			EndIf
		Else
			ASS_Util.Debug("Main: Areas faction chance setting failed")
		EndIf
	EndIf

	If bEnable && bEnableArea
		If bSex && !bHug && !bKiss && !bPose
			If bBodyAffectedByActions
				ASS_Body.Thin(PlayerRef)
				ASS_Body.Muscular(PlayerRef)
			EndIf

			If iFaction != ASS_Enum.EFactionMutant
				ASS_Util.Debug("Main: Not affected by FEV as it is not sex with a Super Mutant")
			ElseIf !ASS_Util.ChancePasses("iFEVChance:Areas")
				ASS_Util.Debug("Main: Not affected by FEV as chance setting failed")
			Else
				ASS_Util.Debug("Main: Affecting player with the Forced Evolutionary Virus")
				ASS_FEV.AffectFaction(iFaction, akActor)
			EndIf
		EndIf
	EndIf

	ASS_API.SAE(iFaction, akActor, bCombat, bHelp, bSex, bRape, bHug, bKiss, bPose, bMasturbation, bPlease, bProstitution)

	bAffectLock = false
EndFunction

Function RewardXP(Bool bCombat, Bool bHelp, Bool bSex, Bool bRape, Bool bHug, Bool bKiss, Bool bPose)
	String s = ""
	If bCombat
		s = "iCombatXp"
	ElseIf bHelp
		s = "iHelpXp"
	ElseIf bSex
		If bHug
			s = "iHugXp"
		ElseIf bKiss
			s = "iKissXp"
		ElseIf bRape
			s = "iRapeXp"
		Else
			s = "iSexXp"
		EndIf
	Else
		Return
	EndIf
	Int xp = ASS_Util.IntSetting(s + ":General")
	If xp > 0
		ASS_Util.Debug("Main: Rewarding " + xp + " XP")
		Game.RewardPlayerXP(xp)
	EndIf
EndFunction

Bool Function SkipKeyword(Keyword akKeyword, Keyword[] akSkipped = None)
	Return akSkipped != None && akSkipped.Find(akKeyword) >= 0
EndFunction

Function RemoveKeywords(Actor akActor, Keyword[] akSkipped = None)
	ASS_Util.Debug("Main: Removing keywords")
	Int i = 0
	While i < Assimilation_Keywords.GetSize()
		Keyword k = Assimilation_Keywords.GetAt(i) as Keyword
		ASS_Util.ConditionalActorKeyword(!SkipKeyword(k, akSkipped), akActor, k, true)
		i += 1
	EndWhile
EndFunction

Function StartAnimation(Actor[] akActors, Int aiType, Int aiDuration, Int aiFurnitureRadius, Bool abUseFurniture)
	If ASS_Util.CheckDebug(!akActors || akActors.Length < 1, "Main: Skip Animation as no Actors")
		Return
	EndIf
	If AssimilationBehaviorQuest.IsRunning()
		ASS_Behavior.ResetWait()
	EndIf
	If AAF_API == None
		StartFadeAffect(akActors, aiType)
	Else
		StartAAFAffect(akActors, aiType, aiDuration, aiFurnitureRadius, abUseFurniture)
	EndIf
EndFunction

Function StartAAFAffect(Actor[] akActors, Int aiType, Int aiDuration, Int aiFurnitureRadius, Bool abUseFurniture)
	If ASS_Util.CheckDebug(ASS_Deps.IsAnyActorBusy(akActors), "Main: Skip AAF Affect as Actors are busy")
		Return
	EndIf

	AAF:AAF_API:SceneSettings settings = AAF_API.GetSceneSettings()
	settings.isNPCControlled = true
	settings.usePackages = true
	settings.position = None
	settings.skipWalk = true
	settings.duration = aiDuration
	settings.scanRadius = aiFurnitureRadius
	settings.preventFurniture = !abUseFurniture
	settings.meta = "Assimilation"

	settings.combinedTags = ""
	settings.excludeTags = "Pose,Spanking,Utility,Tease,Foreplay,Finish"
	If aiType == 0  ; consensual sex
		settings.meta += ",Consensual"
		settings.includeTags = "Neutral"
		settings.excludeTags += ",Aggressive,Rough,Jackoff,Blowjob,Hugging,Kissing,Masturbation"
		If !ASS_Deps.IsWearingGag(akActors[0]) 
			settings.excludeTags += ",Gagged"
		EndIf
	ElseIf aiType == 1  ; please
		settings.meta += ",Consensual"
		settings.includeTags = "Jackoff"
		settings.excludeTags += ",Aggressive,Rough,Hugging,Kissing,Masturbation"
		If ASS_Deps.IsWearingGag(akActors[0]) 
			settings.excludeTags += ",Blowjob,Cunnilingus"
		Else
			settings.includeTags += ",Blowjob,Cunnilingus"
		EndIf
	ElseIf aiType == 2  ; kissing
		If ASS_Deps.IsWearingGag(akActors[0])
			Return
		EndIf
		settings.meta += ",Consensual"
		settings.includeTags = "Kissing"
		settings.excludeTags += ",Aggressive,Rough,Jackoff,Blowjob,Hugging,Masturbation"
	ElseIf aiType == 3  ; hugging
		settings.meta += ",Consensual"
		settings.includeTags = "Hugging"
		settings.excludeTags += ",Aggressive,Rough,Jackoff,Blowjob,Kissing,Masturbation"
	ElseIf aiType == 4  ; masturbate
		settings.meta += ",Consensual"
		settings.includeTags = "Masturbation"
		settings.excludeTags += ",Aggressive,Rough,Jackoff,Blowjob,Kissing,Hugging"
	ElseIf aiType == 5  ; multiple partners possibly non-consensual sex
		settings.includeTags = "Aggressive,Rough,Neutral"
		settings.excludeTags += ",Jackoff,Blowjob,Hugging,Kissing,Masturbation"
		If !ASS_Deps.IsWearingGag(akActors[0]) 
			settings.excludeTags += ",Gagged"
		EndIf
	ElseIf aiType == 6  ; prostitution possibly non-consensual sex
		settings.includeTags = "Aggressive,Rough,Neutral"
		settings.excludeTags += ",Hugging,Kissing,Masturbation"
		If !ASS_Deps.IsWearingGag(akActors[0]) 
			settings.excludeTags += ",Gagged"
		EndIf
	Else
		ASS_Util.Debug("Invalid animation type and cannot start AAF scene")
		Return
	EndIf

	ASS_Util.DetailedDebug("Starting AAF scene. Actors:" + akActors + " Settings:" + settings)
	AAF_API.StartScene(akActors, settings)
	; AAF animation will run and affect in OnAnimationStop
EndFunction

Function StartFadeAffect(Actor[] akActors, Int aiType)
	Bool bPlease = aiType == 1
	Bool bKiss = aiType == 2
	Bool bHug = aiType == 3
	Bool bMasturbation = aiType == 4
	Bool bRape = aiType == 5
	Bool bProstitution = aiType == 6
	Bool bPose = false
	Bool bTooFew = akActors.Length < 1 || (akActors.Length == 1 && !bMasturbation)
	Bool bNotPlayer = akActors.Find(PlayerRef) < 0

	String s = "Main: Skip Fade Affect as "
	If ASS_Util.CheckDebug(bTooFew, s + "too few actors") || ASS_Util.CheckDebug(bNotPlayer, s + "not with player")
		Return
	EndIf

	Actor kActor
	If bMasturbation
		kActor = PlayerRef
	Else
		Actor[] kExclusions = new Actor[0]
		kExclusions.Add(PlayerRef)
		kActor = ASS_Util.DeterminePartner(akActors, kExclusions)
		If ASS_Util.CheckDebug(kActor == None, s + "the partner could not be determined")
			Return
		EndIf
	EndIf

	Int iFaction = ASS_Util.DetermineFaction(kActor)
	ASS_Util.Debug("Main: Fade Affect Actor:" + kActor + " Faction:" + iFaction + " Type:" + aiType)
	ASS_API.SRB(iFaction, kActor, true, bRape, bHug, bKiss, false, bMasturbation, bPlease, bProstitution)
	ASS_Message.ShowFadeMessage(ASS_Message.MapRomanceTypeToMessage(aiType))
	ASS_API.SRE(iFaction, kActor, true, bRape, bHug, bKiss, false, bMasturbation, bPlease, bProstitution)
	StartAffect(kActor, bPlease, bKiss, bHug, bMasturbation, bRape, bProstitution, bPose)
EndFunction

Function StartAffect(Actor akActor, Bool abPlease, Bool abKiss, Bool abHug, Bool abMasturbation, Bool abRape, Bool abProstitution, Bool abPose)
	PlayerRef.CreateDetectionEvent(PlayerRef, 1000000000)
	ASS_Util.ActorKeyword(akActor, AssimilationPartner)
	ASS_Util.ActorKeyword(akActor, AssimilationSex)
	If abMasturbation || akActor == Game.GetPlayer()
		ASS_Util.ConditionalActorKeyword(abMasturbation, akActor, AssimilationMasturbation)
		AffectActor(akActor)
		ASS_Util.ActorKeyword(akActor, AssimilationHelp, true)
		RemoveKeywords(akActor)
	Else
		ASS_Util.ConditionalActorKeyword(abPlease, akActor, AssimilationPlease)
		ASS_Util.ConditionalActorKeyword(abKiss, akActor, AssimilationKiss)
		ASS_Util.ConditionalActorKeyword(abHug, akActor, AssimilationHug)
		ASS_Util.ConditionalActorKeyword(abMasturbation, akActor, AssimilationMasturbation)
		ASS_Util.ConditionalActorKeyword(abRape, akActor, AssimilationRape)
		ASS_Util.ConditionalActorKeyword(abProstitution, akActor, AssimilationProstitution)
		ASS_Util.ConditionalActorKeyword(abPose, akActor, AssimilationPose)
		If AssimilationBehaviorQuest.IsRunning()
			ASS_Behavior.ResetWait()
		Else
			AssimilationBehaviorQuest.Start()
		EndIf
	EndIf
EndFunction