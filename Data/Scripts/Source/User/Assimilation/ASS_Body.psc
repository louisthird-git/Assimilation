Scriptname Assimilation:ASS_Body extends Quest
	{Body change script}

; needs BodyGen.psc from inside LooksMenu ba2 archive
Import BodyGen

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enumerations script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Messages script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Keyword Property AnimFlavorMedX Auto Const Mandatory
		{Med-X Animation}
	Sound Property NPCHumanIdleMedXPrep Auto Const Mandatory
		{Med-X Sound}
	Potion Property MedX Auto Const Mandatory
		{Med-X Potion}
EndGroup

Group ModAssets
	Keyword Property kwMorph Auto Const
		{Keyword for player morphs}

	Perk Property AssimilationBodyObesePerk Auto Const Mandatory
		{the player body has gotten obese}
	Perk Property AssimilationBodyFatPerk Auto Const Mandatory
		{the player body has gotten fat}
	Perk Property AssimilationBodyChubbyPerk Auto Const Mandatory
		{the player body has gotten chubby}
	Perk Property AssimilationBodyNormalPerk Auto Const Mandatory
		{the player body is normal}
	Perk Property AssimilationBodyFitPerk Auto Const Mandatory
		{the player body is fit}
	Perk Property AssimilationBodyAthleticPerk Auto Const Mandatory
		{the player body is athletic}
	Perk Property AssimilationBodyRippedPerk Auto Const Mandatory
		{the player body is ripped}
	Perk Property AssimilationBodyThinPerk Auto Const Mandatory
		{the player body has gotten thin}
	Perk Property AssimilationBodySkinnyPerk Auto Const Mandatory
		{the player body has gotten skinny}
	Perk Property AssimilationBodySkeletalPerk Auto Const Mandatory
		{the player body has gotten skeletal}
	Perk Property AssimilationBodyWalkingStandingStillPerk Auto Const Mandatory
		{the player heals, has less fatigue, and reloads faster when walking or standing still}
EndGroup

Bool bChangingBody = false
Int iBodyThinnerTimerId = 5551212

Bool bSmokingCigarsAvailable = false
Bool bCBBE = false
Bool bFusionGirl = false
Bool bLooksMenu = false

; Body settings
Bool bEnable
Bool bAreaNotifications
Int iBodyGroups
Bool bBodyAffectedByActions
Int iFactionAffected
Float fBodyRads
Float fBodyCombat
Float fBodyThin
Float fBodyJump
Float fBodySprint
Float fBodySwim
Float fBodySmoke
Float fBodyMuscular
Float fBodySwingBash
Float fBodyLarge
Float fBodyLargeFood
Float fBodyLargeDrink
Float fBodyLargeAlcohol
Float fBodyLargeCola
Float fBodyLargeCannibal
Bool bEnableBodyThinner
Float fBodyThinnerHours
Float fBodyThinnerAmount
Bool bBodyWalkingStandingStill
Int iBodyReplacer

; ========================================

Function ReadBodyReplacer()
	iBodyReplacer = ASS_Util.IntSetting("iBodyReplacer:Areas")
	String s
	If iBodyReplacer == 0
		s = "CBBE"
	ElseIf iBodyReplacer == 1
		s = "Fusion Girl"
	ElseIf iBodyReplacer == 2
		s = "Body Talk"
	ElseIf iBodyReplacer == 3
		s = "None"
	EndIf
	ASS_Util.DetailedDebug("Body Replacer:" + s)
EndFunction
	
Function ReadSettings()
	bEnable = ASS_Util.BoolSetting("bEnable:General")
	bAreaNotifications = ASS_Util.BoolSetting("bAreaNotifications:General")
	iBodyGroups = ASS_Util.IntSetting("iBodyGroups:Areas")
	bBodyAffectedByActions = ASS_Util.BoolSetting("bBodyAffectedByActions:Areas")
	iFactionAffected = ASS_Util.IntSetting("iFactionAffected:Areas")
	fBodyRads = ASS_Util.FloatSetting("fBodyRads:Areas")
	fBodyCombat = ASS_Util.FloatSetting("fBodyCombat:Areas")
	fBodyThin = ASS_Util.FloatSetting("fBodyThin:Areas")
	fBodyJump = ASS_Util.FloatSetting("fBodyJump:Areas")
	fBodySprint = ASS_Util.FloatSetting("fBodySprint:Areas")
	fBodySwim = ASS_Util.FloatSetting("fBodySwim:Areas")
	fBodySmoke = ASS_Util.FloatSetting("fBodySmoke:Areas")
	fBodyMuscular = ASS_Util.FloatSetting("fBodyMuscular:Areas")
	fBodySwingBash = ASS_Util.FloatSetting("fBodySwingBash:Areas")
	fBodyLarge = ASS_Util.FloatSetting("fBodyLarge:Areas")
	fBodyLargeFood = ASS_Util.FloatSetting("fBodyLargeFood:Areas")
	fBodyLargeDrink = ASS_Util.FloatSetting("fBodyLargeDrink:Areas")
	fBodyLargeAlcohol = ASS_Util.FloatSetting("fBodyLargeAlcohol:Areas")
	fBodyLargeCola = ASS_Util.FloatSetting("fBodyLargeCola:Areas")
	fBodyLargeCannibal = ASS_Util.FloatSetting("fBodyLargeCannibal:Areas")
	bEnableBodyThinner = ASS_Util.BoolSetting("bEnableBodyThinner:Areas")
	fBodyThinnerHours = ASS_Util.FloatSetting("fBodyThinnerHours:Areas")
	fBodyThinnerAmount = ASS_Util.FloatSetting("fBodyThinnerAmount:Areas")
	bBodyWalkingStandingStill = ASS_Util.BoolSetting("bBodyWalkingStandingStill:Areas")
	ReadBodyReplacer()
EndFunction

Function ChangeBodyReplacer()
	ReadBodyReplacer()
	If iBodyReplacer == 0 ; CBBE
		ASS_Util.SetStringSetting("sFEVBodySlideNames:Areas", ASS_Util.StringSetting("sFEVBodySlideNamesCBBE:Areas"))
		ASS_Util.SetStringSetting("sBodySlideNames1:Areas", "Breasts")
		ASS_Util.SetStringSetting("sBodySlideNames2:Areas", "BreastsCleavage,BreastGravity2")
		ASS_Util.SetStringSetting("sBodySlideNames3:Areas", "Butt,BigButt,AppleCheeks")
		ASS_Util.SetStringSetting("sBodySlideNames4:Areas", "Waist")
		ASS_Util.SetStringSetting("sBodySlideNames5:Areas", "Breasts")
		ASS_Util.SetStringSetting("sBodySlideNames6:Areas", "BreastsCleavage,BreastGravity2")
		ASS_Util.SetStringSetting("sBodySlideNames7:Areas", "Butt,BigButt,AppleCheeks")
		ASS_Util.SetStringSetting("sBodySlideNames8:Areas", "Waist")
	ElseIf iBodyReplacer == 1 ; Fusion Girl
		ASS_Util.SetStringSetting("sFEVBodySlideNames:Areas", ASS_Util.StringSetting("sFEVBodySlideNamesFusionGirl:Areas"))
		ASS_Util.SetStringSetting("sBodySlideNames1:Areas", "Breast Size")
		ASS_Util.SetStringSetting("sBodySlideNames2:Areas", "Cleavage,Breast Gravity")
		ASS_Util.SetStringSetting("sBodySlideNames3:Areas", "Butt Size,Butt Fatness,Butt Silicone")
		ASS_Util.SetStringSetting("sBodySlideNames4:Areas", "Waist Size")
		ASS_Util.SetStringSetting("sBodySlideNames5:Areas", "Breast Size")
		ASS_Util.SetStringSetting("sBodySlideNames6:Areas", "Cleavage,Breast Gravity")
		ASS_Util.SetStringSetting("sBodySlideNames7:Areas", "Butt Size,Butt Fatness,Butt Silicone")
		ASS_Util.SetStringSetting("sBodySlideNames8:Areas", "Waist Size")
	ElseIf iBodyReplacer == 2 ; Body Talk
	ElseIf iBodyReplacer == 3 ; None
	EndIf
EndFunction

Function SettingChange(String id)
	If id == "iBodyReplacer:Areas"
		ChangeBodyReplacer()
	ElseIf id == "bEnableBodyThinner:Areas" || id == "fBodyThinnerHours:Areas" || id == "fBodyThinnerAmount:Areas"
		ReadSettings()
		StartOrStopBodyThinner()
	ElseIf id == "bBodyWalkingStandingStill:Areas"
		ReadSettings()
		StartOrStopBodyWalkingStandingStill(PlayerRef)
	ElseIf id == "bEnable:General" || id == "bAreaNotifications:General" || id == "iBodyGroups:Areas" || id == "bBodyAffectedByActions:Areas" || id == "iFactionAffected:Areas" || id == "fBodyRads:Areas" || id == "fBodyCombat:Areas" || id == "fBodyThin:Areas" || id == "fBodyJump:Areas" || id == "fBodySprint:Areas" || id == "fBodySwim:Areas" || id == "fBodySmoke:Areas" || id == "fBodyMuscular:Areas" || id == "fBodySwingBash:Areas" || id == "fBodyLarge:Areas" || id == "fBodyLargeFood:Areas" || id == "fBodyLargeDrink:Areas" || id == "fBodyLargeAlcohol:Areas" || id == "fBodyLargeCola:Areas" || id == "fBodyLargeCannibal:Areas"
		ReadSettings()
	EndIf
EndFunction

Function Update()
	; Nothing to do for now
EndFunction

Function RefreshOnInit()
	ReadSettings()
	UpdateBodyPerks(PlayerRef)
	StartOrStopBodyThinner()
	StartOrStopBodyWalkingStandingStill(PlayerRef)
EndFunction

Function RefreshOnLoad()
	ReadSettings()
	UpdateBodyPerks(PlayerRef)
	StartOrStopBodyThinner()
	StartOrStopBodyWalkingStandingStill(PlayerRef)
EndFunction

Event OnQuestInit()
	ReadSettings()
	bSmokingCigarsAvailable = ASS_Deps.IsSmokeableCigarsAvailable()
	bCBBE = ASS_Deps.IsCBBEAvailable()
	bFusionGirl = ASS_Deps.IsFusionGirlAvailable()
	bLooksMenu = ASS_Deps.IsLooksMenuAvailable()
	ASS_Util.DetailedDebug("Body: Replacer:" + iBodyReplacer + " CBBE:" + bCBBE + " FusionGirl:" + bFusionGirl + " LooksMenu:" + bLooksMenu)
EndEvent

; ========================================

Bool Function IsDepsAvailable()
	Return (iBodyReplacer == 0 || iBodyReplacer == 1) && (bCBBE || bFusionGirl) && bLooksMenu
EndFunction

Function AffectFaction(Int aiFaction, Actor akSourceActor)
	If ASS_Util.InvalidFaction(aiFaction, "Body.AffectFaction")
		Return
	EndIf

	If !IsDepsAvailable()
		ASS_Util.DetailedDebug("Body: Skip affect as dependencies not available")
		Return
	EndIf

	If akSourceActor != None && akSourceActor.IsDead()
		ASS_Util.DetailedDebug("Body: Skip affect as actor is dead")
		Return
	EndIf

	Int aiAssimilatedFaction = ASS_Faction.GetAssimilatedFactionEnum()
	If aiAssimilatedFaction >= 0 && iFactionAffected == 1
		aiFaction = aiAssimilatedFaction
	EndIf

	Bool bPlayedAnimation = false
	Actor kActor = PlayerRef
	ASS_Util.Debug("Body: Morphing. Actor:" + kActor + " Faction:" + aiFaction)
	Int iSex = kActor.GetLeveledActorBase().GetSex()
	Bool bIsFemale = iSex == ASS_Enum.ESexFemale
	String[] sAffectedSliders = new String[0]
	Int iGroupIndex = 0
	While iGroupIndex < iBodyGroups
		If ASS_Util.ChancePasses(ASS_Util.GetSettingName("Areas", "iBodyChance", iGroupIndex))
			Int iTargetSex = ASS_Util.IntSetting(ASS_Util.GetSettingName("Areas", "iBodySex", iGroupIndex))
			String[] sTargetFactions = ASS_Util.StringSplit(ASS_Util.StringSetting(ASS_Util.GetSettingName("Areas", "sBodyFactionNames", iGroupIndex)), ",")
			If (iTargetSex == ASS_Enum.ESexBoth || iTargetSex == iSex) && (sTargetFactions.Length == 0 || sTargetFactions.Find(aiFaction) >= 0)
				String[] sTargetNames = ASS_Util.StringSplit(ASS_Util.StringSetting(ASS_Util.GetSettingName("Areas", "sBodySlideNames", iGroupIndex)), ",")
				Float fChangeMin = ASS_Util.FloatSetting(ASS_Util.GetSettingName("Areas", "fBodySlideChangeMin", iGroupIndex))
				Float fChangeMax = ASS_Util.FloatSetting(ASS_Util.GetSettingName("Areas", "fBodySlideChangeMax", iGroupIndex))
				Float fChange = Utility.RandomFloat(fChangeMin, fChangeMax)
				Float fLowerLimit = ASS_Util.FloatSetting(ASS_Util.GetSettingName("Areas", "fBodySlideLowerLimit", iGroupIndex))
				Float fUpperLimit = ASS_Util.FloatSetting(ASS_Util.GetSettingName("Areas", "fBodySlideUpperLimit", iGroupIndex))
				Int iSliderIndex = 0
				While iSliderIndex < sTargetNames.Length
					If sAffectedSliders.Find(sTargetNames[iSliderIndex]) < 0
						Float fMorph = BodyGen.GetMorph(kActor, bIsFemale, sTargetNames[iSliderIndex], kwMorph)
						Float fNewMorph = fMorph + (fChange / 100)
						If fNewMorph <= 0
							fNewMorph = Math.Max(fNewMorph, fLowerLimit / 100)
						Else
							fNewMorph = Math.Min(fNewMorph, fUpperLimit / 100)
						EndIf
						If fMorph != fNewMorph
							ASS_Util.DetailedDebug("Body: Morphing " + sTargetNames[iSliderIndex] + " from " + fMorph + " to " + fNewMorph)
							BodyGen.SetMorph(kActor, bIsFemale, sTargetNames[iSliderIndex], kwMorph, fNewMorph)
							sAffectedSliders.Add(sTargetNames[iSliderIndex])
							If akSourceActor != None && akSourceActor.Is3dLoaded() && !bPlayedAnimation
								bPlayedAnimation = true
								akSourceActor.AddItem(MedX)
								akSourceActor.ChangeAnimFlavor(AnimFlavorMedX)
								NPCHumanIdleMedXPrep.PlayAndWait(akSourceActor)
							EndIf
						EndIf
					EndIf
					iSliderIndex += 1
				EndWhile
			EndIf
		EndIf
		iGroupIndex += 1
	EndWhile

	If sAffectedSliders.Length > 0
		ASS_API.SBC(aiFaction, akSourceActor, sAffectedSliders)
		ASS_Util.Log("Body: Updated " + sAffectedSliders.Length + " Sliders:" + sAffectedSliders)
		BodyGen.UpdateMorphs(kActor)
		kActor.QueueUpdate(flags = 0xC)
		If akSourceActor != None && akSourceActor.Is3dLoaded() && bPlayedAnimation
			akSourceActor.ChangeAnimFlavor()
			akSourceActor.RemoveItem(MedX)
		EndIf
		If bAreaNotifications
			ASS_Message.Show(46)
		EndIf
	EndIf
EndFunction

Function MorphSliderUpToValue(Actor akActor, Bool abIsFemale, String sliderName, Float fValue)
	If !IsDepsAvailable()
		Return
	EndIf

	If BodyGen.GetMorph(akActor, abIsFemale, sliderName, kwMorph) < fValue
		ASS_Util.DetailedDebug("Body: Actor:" + akActor + " Set " + sliderName + " to " + fValue)
		BodyGen.SetMorph(akActor, abIsFemale, sliderName, kwMorph, fValue)
	EndIf
EndFunction

; ========================================

Function FEVBody(Actor a)
	; change player to completely muscular
	ActorBase:BodyWeight b = new ActorBase:BodyWeight
	b.Thin = 0.0
	b.Muscular = 1.0
	b.Large = 0.0
	a.GetActorBase().SetBodyWeight(b)
	UpdateBodyPerks(a)
	a.QueueUpdate(flags = 0xC)
EndFunction

Function FEVMorph(Actor a, Float fBodyPercent)
	If !IsDepsAvailable()
		Return
	EndIf

	; change muscular body areas like arms, butt, chest, legs to a percentage
	Bool bFemale = ASS_Util.IsFemale(a)
	String[] sFEVNames = ASS_Util.StringSplit(ASS_Util.StringSetting("sFEVBodySlideNames:Areas"), ",")

	If fBodyPercent > 0.0
		Int iSliderIndex = 0
		While iSliderIndex < sFEVNames.Length
			MorphSliderUpToValue(a, bFemale, sFEVNames[iSliderIndex], fBodyPercent)
			iSliderIndex += 1
		EndWhile
	EndIf

	BodyGen.UpdateMorphs(a)
	a.QueueUpdate(flags = 0xC)
EndFunction

; ========================================

Event OnTimerGameTime(Int aiTimerId)
	If aiTimerId == iBodyThinnerTimerId
		ThinBase(PlayerRef, fBodyThinnerAmount)
		StartOrStopBodyThinner()
	EndIf
EndEvent

Function StartOrStopBodyThinner()
	If bEnable && bEnableBodyThinner && fBodyThinnerHours > 0 && fBodyThinnerAmount > 0
		StartBodyThinner(fBodyThinnerHours, fBodyThinnerAmount, iBodyThinnerTimerId)
	Else
		StopBodyThinner(iBodyThinnerTimerId)
	EndIf
EndFunction

Function StartBodyThinner(Float afHours, Float afAmount, Int aiTimerId)
	ASS_Util.Debug("Body: Next body thinner by " + afAmount + " in " + afHours + " game hours")
	StartTimerGameTime(afHours, aiTimerId)
EndFunction

Function StopBodyThinner(Int aiTimerId)
	ASS_Util.Debug("Body: Stop body thinner")
	CancelTimerGameTime(aiTimerId)
EndFunction

Function StartOrStopBodyWalkingStandingStill(Actor a)
	If bEnable && bBodyWalkingStandingStill
		If !a.HasPerk(AssimilationBodyWalkingStandingStillPerk)
			a.AddPerk(AssimilationBodyWalkingStandingStillPerk)
		EndIf
	Else
		If a.HasPerk(AssimilationBodyWalkingStandingStillPerk)
			a.RemovePerk(AssimilationBodyWalkingStandingStillPerk)
		EndIf
	EndIf
EndFunction

; ========================================

Function ThinBase(Actor a, Float f)
	If !bEnable || !bBodyAffectedByActions
		Return
	EndIf
	Float x = f / 100.0
	If x <= 0.0
		Return
	EndIf
	If bChangingBody
		Return
	EndIf
	bChangingBody = true
	ActorBase:BodyWeight c = a.GetActorBase().GetBodyWeight()
	ActorBase:BodyWeight b = new ActorBase:BodyWeight
	b.Muscular = BoundedPercent(c.Muscular - (x/2))
	b.Large = BoundedPercent(c.Large - (x/2))
	b.Thin = 1.0 - b.Muscular - b.Large
	a.GetActorBase().SetBodyWeight(b)
	UpdateBodyPerks(a)
	a.QueueUpdate(flags = 0xC)
	bChangingBody = false
EndFunction

Function Thin(Actor a)
	ThinBase(a, fBodyThin)
EndFunction

Function ThinRads(Actor a, Float r)
	ThinBase(a, fBodyRads * r)
EndFunction

Function ThinCombat(Actor a)
	ThinBase(a, fBodyCombat)
EndFunction

Function ThinSprint(Actor a)
	ThinBase(a, fBodySprint)
EndFunction

Function ThinSwim(Actor a)
	ThinBase(a, fBodySwim)
EndFunction

Function ThinSmoke(Actor a)
	If bSmokingCigarsAvailable
		ThinBase(a, fBodySmoke)
	EndIf
EndFunction

Function MuscularBase(Actor a, Float f)
	If !bEnable || !bBodyAffectedByActions
		Return
	EndIf
	Float x = f / 100.0
	If x <= 0.0
		Return
	EndIf
	If bChangingBody
		Return
	EndIf
	bChangingBody = true
	ActorBase:BodyWeight c = a.GetActorBase().GetBodyWeight()
	ActorBase:BodyWeight b = new ActorBase:BodyWeight
	b.Thin = BoundedPercent(c.Thin - (x/2))
	b.Large = BoundedPercent(c.Large - (x/2))
	b.Muscular = 1.0 - b.Thin - b.Large
	a.GetActorBase().SetBodyWeight(b)
	UpdateBodyPerks(a)
	a.QueueUpdate(flags = 0xC)
	bChangingBody = false
EndFunction

Function Muscular(Actor a)
	MuscularBase(a, fBodyMuscular)
EndFunction

Function MuscularSwingBash(Actor a)
	MuscularBase(a, fBodySwingBash)
EndFunction

Function MuscularJump(Actor a)
	MuscularBase(a, fBodyJump)
EndFunction

Function MuscularRads(Actor a, Float r)
	MuscularBase(a, fBodyRads * r)
EndFunction

Function LargeBase(Actor a, Float f)
	If !bEnable || !bBodyAffectedByActions
		Return
	EndIf
	Float x = f / 100.0
	If x <= 0.0
		Return
	EndIf
	If bChangingBody
		Return
	EndIf
	bChangingBody = true
	ActorBase:BodyWeight c = a.GetActorBase().GetBodyWeight()
	ActorBase:BodyWeight b = new ActorBase:BodyWeight
	b.Thin = BoundedPercent(c.Thin - (x/2))
	b.Muscular = BoundedPercent(c.Muscular - (x/2))
	b.Large = 1.0 - b.Thin - b.Muscular
	a.GetActorBase().SetBodyWeight(b)
	UpdateBodyPerks(a)
	a.QueueUpdate(flags = 0xC)
	bChangingBody = false
EndFunction

Function Large(Actor a)
	LargeBase(a, fBodyLarge)
EndFunction

Function LargeRads(Actor a, Float r)
	LargeBase(a, fBodyRads * r)
EndFunction

Function LargeFood(Actor a)
	LargeBase(a, fBodyLargeFood)
EndFunction

Function LargeDrink(Actor a)
	LargeBase(a, fBodyLargeDrink)
EndFunction

Function LargeAlcohol(Actor a)
	LargeBase(a, fBodyLargeAlcohol)
EndFunction

Function LargeCola(Actor a)
	LargeBase(a, fBodyLargeCola)
EndFunction

Function LargeCannibal(Actor a)
	LargeBase(a, fBodyLargeCannibal)
EndFunction

Float Function BoundedPercent(Float f)
	Return Math.Max(0.0, Math.Min(1.0, f))
EndFunction

; ========================================

Function ShowBodyweight(Actor a)
	ActorBase:BodyWeight b = a.GetActorBase().GetBodyWeight()
	ASS_Message.Show(168, b.Muscular * 100, b.Thin * 100, b.Large * 100)
EndFunction

Function RemoveAllBodyPerks(Actor a)
	a.RemovePerk(AssimilationBodyObesePerk)
	a.RemovePerk(AssimilationBodyFatPerk)
	a.RemovePerk(AssimilationBodyChubbyPerk)
	a.RemovePerk(AssimilationBodyNormalPerk)
	a.RemovePerk(AssimilationBodyFitPerk)
	a.RemovePerk(AssimilationBodyAthleticPerk)
	a.RemovePerk(AssimilationBodyRippedPerk)
	a.RemovePerk(AssimilationBodyThinPerk)
	a.RemovePerk(AssimilationBodySkinnyPerk)
	a.RemovePerk(AssimilationBodySkeletalPerk)
EndFunction

Function AddBodyPerk(Perk p, Actor a, Float m, Float t, Float l)
	ASS_Util.DetailedDebug(GetName() + ": Adding Perk:" + p.GetName() + " to Actor:" + a + " as body Muscular:" + m + " Large:" + l + " Thin:" + t)
	a.AddPerk(p)
EndFunction

Function UpdateBodyPerks(Actor a)
	If !bEnable || !bBodyAffectedByActions
		RemoveAllBodyPerks(a)
		Return
	EndIf

	ActorBase:BodyWeight b = a.GetActorBase().GetBodyWeight()
	Float m = b.Muscular
	Float t = b.Thin
	Float l = b.Large
	If m >= 0.9
		If !a.HasPerk(AssimilationBodyRippedPerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodyRippedPerk, a, m, t, l)
		EndIf
	ElseIf m >= 0.7
		If !a.HasPerk(AssimilationBodyAthleticPerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodyAthleticPerk, a, m, t, l)
		EndIf
	ElseIf m >= 0.5
		If !a.HasPerk(AssimilationBodyFitPerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodyFitPerk, a, m, t, l)
		EndIf
	ElseIf t >= 0.9
		If !a.HasPerk(AssimilationBodySkeletalPerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodySkeletalPerk, a, m, t, l)
		EndIf
	ElseIf t >= 0.7
		If !a.HasPerk(AssimilationBodySkinnyPerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodySkinnyPerk, a, m, t, l)
		EndIf
	ElseIf t >= 0.5
		If !a.HasPerk(AssimilationBodyThinPerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodyThinPerk, a, m, t, l)
		EndIf
	ElseIf l >= 0.9
		If !a.HasPerk(AssimilationBodyObesePerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodyObesePerk, a, m, t, l)
		EndIf
	ElseIf l >= 0.7
		If !a.HasPerk(AssimilationBodyFatPerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodyFatPerk, a, m, t, l)
		EndIf
	ElseIf l >= 0.5
		If !a.HasPerk(AssimilationBodyChubbyPerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodyChubbyPerk, a, m, t, l)
		EndIf
	Else
		If !a.HasPerk(AssimilationBodyNormalPerk)
			RemoveAllBodyPerks(a)
			AddBodyPerk(AssimilationBodyNormalPerk, a, m, t, l)
		EndIf
	EndIf
EndFunction