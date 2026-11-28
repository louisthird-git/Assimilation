Scriptname Assimilation:ASS_Skin extends Quest
	{Skin change script}

; needs Overlays.psc from inside LooksMenu ba2 archive
; this is used to apply tattoo overlays from Captive Tattoos by JB
Import Overlays

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enumerations script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Dependencies script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Messages script}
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

Struct OverlayInfo
	String pTemplate
		{overlay name}
	String pFilename
		{the plugin filename that contains overlay}
	Int pSex
		{0=male, 1=female, 2=both}
	Bool pFaction
		{this overlay is specific to a faction}
	Bool pDamage
		{this overlay is for damage}
	Bool pEnabled
		{this overlay is enabled}
	Bool pBBC
		{this overlay is for BBC}
	Int pUid
		{the uid}
EndStruct

Group ApparelGroup
	OverlayInfo[] Property kOverlay Auto Const Mandatory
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

Bool bMatching = false
Int iPickTimerId = 1

; Skin Settings
Bool bAreaNotifications
Int iFactionAffected
Bool bSkinTattooAfterRape

; ========================================

Function ReadSettings()
	bAreaNotifications = ASS_Util.BoolSetting("bAreaNotifications:General")
	iFactionAffected = ASS_Util.IntSetting("iFactionAffected:Areas")
	bSkinTattooAfterRape = ASS_Util.BoolSetting("bSkinTattooAfterRape:Areas")
EndFunction

Function SettingChange(String id)
	If id == "bAreaNotifications:General" || id == "iFactionAffected:Areas" || id == "bSkinTattooAfterRape:Areas"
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
	If kMatches == None || kMatches.Length != kOverlay.Length
		kMatches = new Int[kOverlay.Length]
		Int i = 0
		While i < kOverlay.Length
			kMatches[i] = 0
			i += 1
		EndWhile
	EndIf
EndFunction

Function InitPicks(Bool abForce = false)
	Int f = 0
	While f < kPicks.Length
		If kPicks[f] < 0 || abForce
			Int n = MatchOverlays(f)
			kPicks[f] = PickRandomOverlay(n)
			ASS_Util.DetailedDebug("Skin: Cached Matches:" + n + " Overlay:" + kPicks[f] + " for Faction:" + ASS_Enum.GetFactionName(f) + "(" + f + ")")
		EndIf
		f += 1
	EndWhile
	ASS_Util.Debug("Skin: Cached Picks:" + kPicks)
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
	Bool bLooksMenuAvailable = ASS_Deps.IsLooksMenuAvailable()
	ASS_Util.DetailedDebug("Face: LooksMenu:" + bLooksMenuAvailable)
	Return bLooksMenuAvailable
EndFunction

Function AffectFaction(Int aiFaction, Actor akActor)
	If ASS_Util.InvalidFaction(aiFaction, "Skin.AffectFaction")
		Return
	EndIf

	If !IsDepsAvailable()
		ASS_Util.DetailedDebug("Skin: Skip affect as dependencies not available")
		Return
	EndIf

	If akActor != None && akActor.IsDead()
		ASS_Util.DetailedDebug("Skin: Skip affect as actor is dead")
		Return
	EndIf

	Int aiAssimilatedFaction = ASS_Faction.GetAssimilatedFactionEnum()
	If aiAssimilatedFaction >= 0 && iFactionAffected == 1
		aiFaction = aiAssimilatedFaction
	EndIf

	Bool bChanged = false

	If ASS_Deps.GivePlayerRandomOverlays()
		bChanged = true
	EndIf

	If bSkinTattooAfterRape && ASS_Deps.IsTatsAfterRapeAvailable()
		If ASS_Deps.ApplyTattoo()
			bChanged = true
		EndIf
	Else
		Int i = kPicks[aiFaction]
		String s = "Cache:" + i
		If i < 0
			Int n = MatchOverlays(aiFaction)
			i = PickRandomOverlay(n)
		EndIf
		If i >= 0
			OverlayInfo h = ApplyOverlay(kOverlay[i])
			If h != None
				ASS_Util.Log("Skin: Changed Overlay " + s + " Pick:" + i + " Template:" + h.pTemplate + " for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")")
				kPicks[aiFaction] = -1
				StartTimer(PickTimerDelay, iPickTimerId)
				bChanged = true
				If h.pDamage
					If !PlayerRef.HasKeyword(AssimilationSkinDamage)
						PlayerRef.AddKeyword(AssimilationSkinDamage)
					EndIf
					If !PlayerRef.HasPerk(AssimilationDamagePerk)
						PlayerRef.AddPerk(AssimilationDamagePerk)
					EndIf
					FXMeleePunchMedium.PlayAndWait(PlayerRef)
				EndIf
			EndIf
		EndIf
	EndIf

	If bChanged
		ASS_API.SSC(aiFaction, akActor)
		Overlays.Update(PlayerRef)
		PlayerRef.QueueUpdate(flags = 0xC)
		If bAreaNotifications
			ASS_Message.Show(50)
		EndIf
	EndIf
EndFunction

OverlayInfo Function ApplyOverlay(OverlayInfo h)
	If h != None
		Int uid = AddOverlay(PlayerRef, h.pTemplate)
		If uid
			h.pUid = uid
			Return h
		Else
			ASS_Util.Debug("Skin: ERROR: Overlay UID was not returned during add")
		EndIf
	EndIf
	Return None
EndFunction

; starts with a random overlay and if player has that overlay then switches to a linear search
Int Function PickRandomOverlay(Int n)
	If n == 0
		Return -1
	EndIf

	Overlays:Entry[] o = GetOverlays(PlayerRef)

	Int x = 0
	Int i = Utility.RandomInt(0, n-1)
	While x < n
		OverlayInfo h = kOverlay[kMatches[i]]
		If GetOverlayFromArray(o, h.pTemplate) == None
			ASS_Util.DetailedDebug("Skin: Randomly picked Match:" + i + " Overlay Pos:" + kMatches[i])
			Return kMatches[i]
		Else
			ASS_Util.DetailedDebug("Skin: Overlay:" + h.pTemplate + " already exists")
		EndIf
		x += 1
		i += 1
		If i >= n
			i = 0
		EndIf
	EndWhile

	Return -1
EndFunction

Int Function MatchOverlays(Int aiFaction, Bool abDamage = false)
	If ASS_Util.InvalidFaction(aiFaction, "MatchOverlays")
		Return 0
	EndIf

	If bMatching
		ASS_Util.Debug("Skin: Skip match as already matching")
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

	ASS_Util.Debug("Skin: Matching against " + kIndex.Length + " items for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")" + " Sex:" + ASS_Enum.GetSexName(iSex) + "(" + iSex + ") Damage:" + abDamage)

	Int i = 0
	Int n = 0

	While i < kIndex.Length
		OverlayInfo h = kOverlay[kIndex[i]]
		Bool bInstalled = ASS_Deps.IsInstalled(h.pFilename)

		String sMatch = "No Match"
		If h.pEnabled && bInstalled && (h.pSex == ASS_Enum.ESexBoth || h.pSex == iSex) && (!abDamage || h.pDamage)
			kMatches[n] = kIndex[i]
			n += 1
			sMatch = "MATCH"
		EndIf

		ASS_Util.DetailedDebug("Skin: " + sMatch + " for Pos:" + i + " Enabled:" + h.pEnabled + " Installed:" + bInstalled + " Sex:" + h.pSex + " Damage:" + h.pDamage)

		i += 1
	EndWhile

	ASS_Util.Debug("Skin: Found " + n + " matches completed in " + (Utility.GetCurrentRealTime() - fTimeStart) + " seconds.")
	
	bMatching = false

	Return n
EndFunction

Bool Function HealDamage(Int aiAmount = 1)
	If !IsDepsAvailable()
		ASS_Util.DetailedDebug("Skin: Skip heal damage as dependencies not available")
		Return false
	EndIf

	Bool bHealed = false
	Int n = aiAmount
	If n > 0
		OverlayInfo[] arr = GetAppliedDamageOverlays()
		Bool bFullHeal = false
		If n >= arr.Length
			bFullHeal = true
		EndIf
		If arr.Length > 0
			Int i = 0
			While i < arr.Length && n > 0
				OverlayInfo h = arr[i]
				ASS_Util.DetailedDebug("Skin: Removing Overlay:" + h.pTemplate + " uid:" + h.pUid)
				If RemoveOverlay(PlayerRef, h.pUid)
					n -= 1
					bHealed = true
				EndIf
				i += 1
			EndWhile
			If bHealed
				If bFullHeal
					If PlayerRef.HasKeyword(AssimilationSkinDamage)
						PlayerRef.RemoveKeyword(AssimilationSkinDamage)
					EndIf
					If !PlayerRef.HasKeyword(AssimilationFaceDamage) && PlayerRef.HasPerk(AssimilationDamagePerk)
						PlayerRef.RemovePerk(AssimilationDamagePerk)
					EndIf
					ASS_Message.Show(202)
				Else
					ASS_Message.Show(201)
				EndIf
				Overlays.Update(PlayerRef)
				PlayerRef.QueueUpdate(flags = 0xC)
			EndIf
		EndIf
	EndIf
	Return bHealed
EndFunction

OverlayInfo[] Function GetAppliedDamageOverlays()
	Overlays:Entry[] arr =  GetOverlays(PlayerRef)
	OverlayInfo[] dmg = new OverlayInfo[0]
	Int i = 0
	While i < kDamage.Length
		OverlayInfo h = kOverlay[kDamage[i]]
		Overlays:Entry o = GetOverlayFromArray(arr, h.pTemplate)
		If o != None
			h.pUid = o.uid
			dmg.Add(h)
		EndIf
		i += 1
	EndWhile
	ASS_Util.Debug("Skin: Found " + dmg.Length + " damage Overlays")
	Return dmg
EndFunction

Overlays:Entry[] Function GetOverlays(Actor a)
	Return Overlays.GetAll(a, ASS_Util.IsFemale(a))
EndFunction

Overlays:Entry Function GetOverlayFromArray(Overlays:Entry[] o, String t)
	Int i = 0
	While i < o.Length
		If o[i].template == t
			Return o[i]
		EndIf
		i += 1
	EndWhile
	Return None
EndFunction

Bool Function HasOverlay(Actor a, String t)
	Return GetOverlayFromArray(GetOverlays(a), t) != None
EndFunction

Int Function AddOverlay(Actor a, String t)
	Overlays:Entry overlay = new Overlays:Entry
	overlay.priority = 0
	overlay.template = t
	overlay.red = 0
	overlay.green = 0
	overlay.blue = 0
	overlay.alpha = 0
	overlay.offset_u = 0
	overlay.offset_v = 0
	overlay.scale_u = 1
	overlay.scale_v = 1
	Return Overlays.Add(a, ASS_Util.IsFemale(a), overlay)
EndFunction

Bool Function RemoveOverlay(Actor a, Int uid)
	If uid >= 0
		Overlays.Remove(a, ASS_Util.IsFemale(a), uid)
		ASS_Util.Debug("Skin: Removed overlay with Uid:" + uid)
		Return true
	EndIf
	Return false
EndFunction