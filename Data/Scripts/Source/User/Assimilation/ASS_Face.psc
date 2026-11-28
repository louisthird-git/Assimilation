Scriptname Assimilation:ASS_Face extends Quest
	{Face change script}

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
	Sound Property FXMeleePunchMedium Auto Const Mandatory
		{Medium Punch Sound}
EndGroup

Group ModAssets
	Perk Property AssimilationDamagePerk Auto Const Mandatory
		{damage to face perk}
	Keyword Property AssimilationFaceDamage Auto Const Mandatory
		{player has face damage}
	Keyword Property AssimilationSkinDamage Auto Const Mandatory
		{player has skin damage}
	Float Property PickTimerDelay Auto Const Mandatory
		{the amount of time to delay before picking again}
EndGroup

Struct TintInfo
	String pName
		{tint name}
	String pCategory
		{tint category}
	String pFilename
		{the plugin filename that contains tint}
	Int pSex
		{0=male, 1=female, 2=both}
	Bool pFaction
		{this tint is specific to a faction}
	Bool pDamage
		{this tint is for damage}
	Bool pMakeup
		{this tint is for makeup}
	Bool pBBC
		{this thint is for BBC}
	Bool pEnabled
		{this tint is enabled}
EndStruct

Group ApparelGroup
	TintInfo[] Property kTint Auto Const Mandatory
	Int[] Property kPicks Auto Mandatory
	Int[] Property kMatches Auto Mandatory
	Int[] Property kDamage Auto Const Mandatory
	Int[] Property kOther Auto Const Mandatory
	Int[] Property kRaider Auto Const Mandatory
	Int[] Property kGunner Auto Const Mandatory
	Int[] Property kChildrenOfAtom Auto Const Mandatory
	Int[] Property kTriggermen Auto Const Mandatory
	Int[] Property kForged Auto Const Mandatory
	Int[] Property kRailroad Auto Const Mandatory
	Int[] Property kBrotherhoodOfSteel Auto Const Mandatory
	Int[] Property kInstitute Auto Const Mandatory
	Int[] Property kMinutemen Auto Const Mandatory
	Int[] Property kHuman Auto Const Mandatory
	Int[] Property kGhoul Auto Const Mandatory
	Int[] Property kFeralGhoul Auto Const Mandatory
	Int[] Property kMutant Auto Const Mandatory
	Int[] Property kSynth Auto Const Mandatory
	Int[] Property kRobot Auto Const Mandatory
	Int[] Property kAnimal Auto Const Mandatory
	Int[] Property kAlien Auto Const Mandatory
	Int[] Property kBug Auto Const Mandatory
	Int[] Property kSea Auto Const Mandatory
	Int[] Property kRustDevil Auto Const Mandatory
	Int[] Property kTrapper Auto Const Mandatory
	Int[] Property kOperator Auto Const Mandatory
	Int[] Property kPack Auto Const Mandatory
	Int[] Property kDisciple Auto Const Mandatory
	Int[] Property kHubologist Auto Const Mandatory
	Int[] Property kAtomCat Auto Const Mandatory
EndGroup

; ========================================

Bool bMatching = false
Int iPickTimerId = 1

; Face settings
Bool bAreaNotifications
Int iFactionAffected

; ========================================

Function ReadSettings()
	bAreaNotifications = ASS_Util.BoolSetting("bAreaNotifications:General")
	iFactionAffected = ASS_Util.IntSetting("iFactionAffected:Areas")
EndFunction

Function SettingChange(String id)
	If id == "bAreaNotifications:General" || id == "iFactionAffected:Areas"
		ReadSettings()
	EndIf
EndFunction

Function Update()
	; Nothing to do for now
EndFunction

Function RefreshOnInit()
	InitMatchArray()
	ReadSettings()
	InitPicks(true)
EndFunction

Function RefreshOnLoad()
	InitMatchArray()
	ReadSettings()
	InitPicks(true)
EndFunction

Function InitMatchArray()
	If kMatches == None || kMatches.Length != kTint.Length
		kMatches = new Int[kTint.Length]
		Int i = 0
		While i < kTint.Length
			kMatches[i] = 0
			i += 1
		EndWhile
	EndIf
EndFunction

Function InitPicks(Bool abForce = false)
	Int f = 0
	While f < kPicks.Length
		If kPicks[f] < 0 || abForce
			Int n = MatchTints(f)
			kPicks[f] = PickRandomTint(n)
			ASS_Util.DetailedDebug("Face: Cached Matches:" + n + " Tint:" + kPicks[f] + " for Faction:" + ASS_Enum.GetFactionName(f) + "(" + f + ")")
		EndIf
		f += 1
	EndWhile
	ASS_Util.Debug("Face: Cached Picks:" + kPicks)
EndFunction

; ======================================== EVENTS

Event OnQuestInit()
	ReadSettings()
EndEvent

Event OnTimer(int aiTimerID)
	If aiTimerID == iPickTimerId
		InitPicks()
	EndIf
EndEvent

; ======================================== UTILITY

Int[] Function GetIndex(Int f)
	Int[] h
	If f == ASS_Enum.EFactionOther
		h = kOther
	ElseIf f == ASS_Enum.EFactionRaider
		h = kRaider
	ElseIf f == ASS_Enum.EFactionGunner
		h = kGunner
	ElseIf f == ASS_Enum.EFactionChildrenOfAtom
		h = kChildrenOfAtom
	ElseIf f == ASS_Enum.EFactionTriggermen
		h = kTriggermen
	ElseIf f == ASS_Enum.EFactionForged
		h = kForged
	ElseIf f == ASS_Enum.EFactionRailroad
		h = kRailroad
	ElseIf f == ASS_Enum.EFactionBrotherhoodOfSteel
		h = kBrotherhoodOfSteel
	ElseIf f == ASS_Enum.EFactionInstitute
		h = kInstitute
	ElseIf f == ASS_Enum.EFactionMinutemen
		h = kMinutemen
	ElseIf f == ASS_Enum.EFactionHuman
		h = kHuman
	ElseIf f == ASS_Enum.EFactionGhoul
		h = kGhoul
	ElseIf f == ASS_Enum.EFactionFeralGhoul
		h = kFeralGhoul
	ElseIf f == ASS_Enum.EFactionMutant
		h = kMutant
	ElseIf f == ASS_Enum.EFactionSynth
		h = kSynth
	ElseIf f == ASS_Enum.EFactionRobot
		h = kRobot
	ElseIf f == ASS_Enum.EFactionAnimal
		h = kAnimal
	ElseIf f == ASS_Enum.EFactionAlien
		h = kAlien
	ElseIf f == ASS_Enum.EFactionBug
		h = kBug
	ElseIf f == ASS_Enum.EFactionSea
		h = kSea
	ElseIf f == ASS_Enum.EFactionRustDevil
		h = kRustDevil
	ElseIf f == ASS_Enum.EFactionTrapper
		h = kTrapper
	ElseIf f == ASS_Enum.EFactionOperator
		h = kOperator
	ElseIf f == ASS_Enum.EFactionPack
		h = kPack
	ElseIf f == ASS_Enum.EFactionDisciple
		h = kDisciple
	ElseIf f == ASS_Enum.EFactionHubologist
		h = kHubologist
	ElseIf f == ASS_Enum.EFactionAtomCat
		h = kAtomCat
	EndIf
	Return h
EndFunction

Bool Function IsDepsAvailable()
	Bool bSFTAvailable = ASS_Deps.IsSFTAvailable()
	ASS_Util.DetailedDebug("Face: SFT:" + bSFTAvailable)
	Return bSFTAvailable
EndFunction

Function AffectFaction(Int aiFaction, Actor akActor)
	If ASS_Util.InvalidFaction(aiFaction, "Face.AffectFaction")
		Return
	EndIf

	If !IsDepsAvailable()
		ASS_Util.DetailedDebug("Face: Skip affect as dependencies not available")
		Return
	EndIf

	If akActor != None && akActor.IsDead()
		ASS_Util.DetailedDebug("Face: Skip affect as actor is dead")
		Return
	EndIf

	Int aiAssimilatedFaction = ASS_Faction.GetAssimilatedFactionEnum()
	If aiAssimilatedFaction >= 0 && iFactionAffected == 1
		aiFaction = aiAssimilatedFaction
	EndIf

	Int i = kPicks[aiFaction]
	String s = "Cache:" + i
	If i < 0
		Int n = MatchTints(aiFaction)
		i = PickRandomTint(n)
	EndIf
	If i >= 0
		TintInfo h = ApplyTint(kTint[i])
		If h != None
			ASS_Util.Log("Face: Changed Tint " + s + " Pick:" + i + " Name:" + h.pName + " Category:" + h.pCategory + " for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")")

			kPicks[aiFaction] = -1
			StartTimer(PickTimerDelay, iPickTimerId)

			ASS_API.SFC(aiFaction, akActor)

			If h.pDamage
				If !PlayerRef.HasKeyword(AssimilationFaceDamage)
					PlayerRef.AddKeyword(AssimilationFaceDamage)
				EndIf
				If !PlayerRef.HasPerk(AssimilationDamagePerk)
					PlayerRef.AddPerk(AssimilationDamagePerk)
				EndIf
				FXMeleePunchMedium.PlayAndWait(PlayerRef)
			EndIf

			PlayerRef.QueueUpdate(flags = 0xC)

			If bAreaNotifications
				ASS_Message.Show(197)
			EndIf
		EndIf
	EndIf
EndFunction

TintInfo Function ApplyTint(TintInfo h)
	If h != None
		If ASS_Deps.ApplyTintIfNeeded(h.pCategory, h.pName)
			Return h
		Else
			ASS_Util.Debug("Face: ERROR: Tint:" + h.pName + " was not added")
		EndIf
	EndIf
	Return None
EndFunction

; starts with a random tint and if player has that tint then switches to a linear search
Int Function PickRandomTint(Int n)
	If n == 0
		Return -1
	EndIf

	Int x = 0
	Int i = Utility.RandomInt(0, n-1)
	While x < n
		TintInfo h = kTint[kMatches[i]]
		If !ASS_Deps.HasTint(h.pName)
			ASS_Util.DetailedDebug("Face: Randomly picked Match:" + i + " Tint Pos:" + kMatches[i])
			Return kMatches[i]
		Else
			ASS_Util.DetailedDebug("Face: Tint:" + h.pName + " already exists")
		EndIf
		x += 1
		i += 1
		If i >= n
			i = 0
		EndIf
	EndWhile

	Return -1
EndFunction

Int Function MatchTints(Int aiFaction, Bool abDamage = false, Bool abMakeup = false)
	If ASS_Util.InvalidFaction(aiFaction, "MatchTints")
		Return 0
	EndIf

	If bMatching
		ASS_Util.Debug("Face: Skip match as already matching")
		Return 0
	EndIf

	bMatching = true

	Float fTimeStart = Utility.GetCurrentRealTime()

	Int iSex = ASS_Util.GetPlayerSex()
	Int[] kIndex = GetIndex(aiFaction)

	If kIndex == None
		bMatching = false
		Return 0
	EndIf

	ASS_Util.Debug("Face: Matching against " + kIndex.Length + " items for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")" + " Sex:" + ASS_Enum.GetSexName(iSex) + "(" + iSex + ") Damage:" + abDamage + " Makeup:" + abMakeup)

	Int i = 0
	Int n = 0

	While i < kIndex.Length
		TintInfo h = kTint[kIndex[i]]
		Bool bInstalled = ASS_Deps.IsInstalled(h.pFilename)

		String sMatch = "No Match"
		If h.pEnabled && bInstalled && (h.pSex == ASS_Enum.ESexBoth || h.pSex == iSex) && (!abDamage || h.pDamage) && (!abMakeup || h.pMakeup)
			kMatches[n] = kIndex[i]
			n += 1
			sMatch = "MATCH"
		EndIf

		ASS_Util.DetailedDebug("Face: " + sMatch + " for Pos:" + i + " Enabled:" + h.pEnabled + " Installed:" + bInstalled + " Sex:" + h.pSex + " Damage:" + h.pDamage + " Makeup:" + h.pMakeup)

		i += 1
	EndWhile

	ASS_Util.Debug("Face: Found " + n + " matches completed in " + (Utility.GetCurrentRealTime() - fTimeStart) + " seconds.")

	bMatching = false
	
	Return n
EndFunction

Bool Function HealDamage(Int aiAmount = 1)
	If !IsDepsAvailable()
		ASS_Util.DetailedDebug("Face: Skip heal face damage as dependencies not available")
		Return false
	EndIf

	Bool bHealed = false
	Int n = aiAmount
	If n > 0
		TintInfo[] arr = GetAppliedDamageTints()
		Bool bFullHeal = false
		If n >= arr.Length
			bFullHeal = true
		EndIf
		If arr.Length > 0
			Int i = 0
			While i < arr.Length && n > 0
				TintInfo h = arr[i]
				ASS_Util.DetailedDebug("Face: Removing Tint:" + h.pName)
				If ASS_Deps.RemoveTint(h.pName)
					n -= 1
					bHealed = true
				EndIf
				i += 1
			EndWhile
			If bHealed
				If bFullHeal
					If PlayerRef.HasKeyword(AssimilationFaceDamage)
						PlayerRef.RemoveKeyword(AssimilationFaceDamage)
					EndIf
					If !PlayerRef.HasKeyword(AssimilationSkinDamage) && PlayerRef.HasPerk(AssimilationDamagePerk)
						PlayerRef.RemovePerk(AssimilationDamagePerk)
					EndIf
					ASS_Message.Show(200)
				Else
					ASS_Message.Show(199)
				EndIf
				PlayerRef.QueueUpdate(flags = 0xC)
			EndIf
		EndIf
	EndIf
	Return bHealed
EndFunction

TintInfo[] Function GetAppliedDamageTints()
	TintInfo[] arr = new TintInfo[0]
	Int i = 0
	While i < kDamage.Length
		TintInfo h = kTint[kDamage[i]]
		If ASS_Deps.HasTint(h.pName)
			arr.Add(h)
		EndIf
		i += 1
	EndWhile
	ASS_Util.Debug("Face: Found " + arr.Length + " damage Tints")
	Return arr
EndFunction