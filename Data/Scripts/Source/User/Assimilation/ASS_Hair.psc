Scriptname Assimilation:ASS_Hair extends Quest
	{Hair script}

; needs Overlays.psc from inside LooksMenu ba2 archive
; used to apply pubic hair overlays from Pubes Forever by LunaEversor
Import Overlays

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
	Assimilation:ASS_Player Property ASS_Player Auto Const Mandatory
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
	ActorValue Property Rads Auto Const Mandatory
EndGroup

Group ModAssets
	Quest Property AssimilationBehaviorQuest Auto Const Mandatory

	Sound Property Assimilation_ScissorsTrimming Auto Const Mandatory
		{hairstyle change}
	Sound Property Assimilation_ScissorsThinning Auto Const Mandatory
		{shorter style}
	Sound Property Assimilation_ElectricTrimmer Auto Const Mandatory
		{remove all hair}

	Potion Property AssimilationLongHair Auto Const Mandatory
		{Perception loss if hair too long}
	Potion Property AssimilationLongBeard Auto Const Mandatory
		{Charisma loss if beard too long}
	Potion Property AssimilationLongPubicHair Auto Const Mandatory
		{Agility loss if pubic hair too long}

	ActorValue Property AssimilationLastRads Auto Mandatory
		{Last player rads that occurred}
	ActorValue Property AssimilationTotalRads Auto Mandatory
		{Total player rads accumulated}
	ActorValue Property AssimilationHairLockedRads Auto Mandatory
		{Set to 1 if the player is locked to radiation hair styles, otherwise set to 0}

	ActorValue Property AssimilationHairLockedFaction Auto Mandatory
		{non-negative faction number if locked}

	ActorValue Property AssimilationHeadHairPos Auto Mandatory
		{hair DB index}
	ActorValue Property AssimilationFacialHairPos Auto Mandatory
		{beard DB index}
	ActorValue Property AssimilationPubicHairPos Auto Mandatory
		{public DB index}
	ActorValue Property AssimilationPubicHairUid Auto Mandatory
		{UID of last pubic hair overlay added}

	Float Property PickTimerDelay Auto Const Mandatory
		{cache pick delay}
EndGroup

Struct HairstyleInfo
	String pName
		{name of the hairstyle to display for user or debugging}
	Int pFormId
		{DECIMAL format of hair FormID}
	String pFilename
		{plugin filename containing FormID}
	String pTemplate
		{overlay template name}
	Int pType
		{1=hair, 2=beard, 3=pubic}
	Int pSex
		{0=male, 1=female, 2=both(unexpected)}
	Int pLength
		{0=bald, 5=ears, 10=chin, 15=neck, 20=shoulder, 25=breast, 30=waist, 35=butt, 40=knee, 45=ankle, 50=feet}
	HeadPart pPart
		{pre-loaded HeadPart (not overlays)}
EndStruct

Struct MatchInfo
	Int piNum
	Int piLen
	Int piNewLen
	Int piPos
	Int piNewPos
EndStruct

Group HairstyleGroup
	Int Property iMaxLen Auto Const Mandatory
		{max possible length in kHairstyles}
	HairstyleInfo[] Property kHairstyles Auto Const Mandatory
	Int[] Property kPicksHair Auto Mandatory
	Int[] Property kPicksBeard Auto Mandatory
	Int[] Property kPicksPubic Auto Mandatory
	Int[] Property kMatchesPicks Auto Mandatory
	Int[] Property kMatchesShorten Auto Mandatory
	Int[] Property kMatchesGrow Auto Mandatory
	Int[] Property kOther Auto Const Mandatory
	Int[] Property kRads Auto Const Mandatory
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

; Locks
Bool LP
Bool LS
Bool LG

Int iPickTimerId = 1

; Calculated globals on init
Int iMaxHairLen
Int iMaxBeardLen
Int iMaxPubicLen

; Hair Settings
Bool bEnable
Bool bAreaNotifications
Bool bEnableLongHair
Bool bEnableHairLoss
Bool bEnableHairGrowth
Bool bRandomHair
Bool bKeepUnknownHair
Bool bRadsIngestedCount
Int iRadsHairLoss
Int iRadsFraction
Float fHairLockedHours
Float fRadsRecoveryHours
Int iLongHair
Int iLongBeard
Int iLongPubicHair
Float fHairGrowthHours
Float fFacialHairGrowthHours
Float fPubicHairGrowthHours
Int iFactionAffected

Function Update()
	; Nothing for now
EndFunction

Function RefreshOnInit()
	UnlockFaction()
	UnlockHairRads()
	ClearHairRads()
	RefreshOnLoad()
	StartAllGrowth()
EndFunction

Function RefreshOnLoad()
	ReadSettings()
	RegisterForMenuOpenCloseEvent("LooksMenu")
	LP = false
	LS = false
	LG = false
	AffectFactionBase(0, 0, false, false, true)
	PickAll(true)
EndFunction

Function ReadSettings()
	bEnable = ASS_Util.BoolSetting("bEnable:General")
	bAreaNotifications = ASS_Util.BoolSetting("bAreaNotifications:General")
	bEnableLongHair = ASS_Util.BoolSetting("bEnableLongHair:Areas")
	bEnableHairLoss = ASS_Util.BoolSetting("bEnableHairLoss:Areas")
	bEnableHairGrowth = ASS_Util.BoolSetting("bEnableHairGrowth:Areas")
	bRandomHair = ASS_Util.BoolSetting("bRandomHair:Areas")
	bKeepUnknownHair = ASS_Util.BoolSetting("bKeepUnknownHair:Areas")
	bRadsIngestedCount = ASS_Util.BoolSetting("bRadsIngestedCount:Areas")
	iRadsHairLoss = ASS_Util.IntSetting("iRadsHairLoss:Areas")
	iRadsFraction = ASS_Util.IntSetting("iRadsFraction:Areas")
	fHairLockedHours = ASS_Util.FloatSetting("fHairLockedHours:Areas")
	fRadsRecoveryHours = ASS_Util.FloatSetting("fRadsRecoveryHours:Areas")
	iLongHair = ASS_Util.IntSetting("iLongHair:Areas")
	iLongBeard = ASS_Util.IntSetting("iLongBeard:Areas")
	iLongPubicHair = ASS_Util.IntSetting("iLongPubicHair:Areas")
	fHairGrowthHours = ASS_Util.FloatSetting("fHairGrowthHours:Areas")
	fFacialHairGrowthHours = ASS_Util.FloatSetting("fFacialHairGrowthHours:Areas")
	fPubicHairGrowthHours = ASS_Util.FloatSetting("fPubicHairGrowthHours:Areas")
	iFactionAffected = ASS_Util.IntSetting("iFactionAffected:Areas")
EndFunction

Function SettingChange(String id)
	If id == "bEnable:General" || id == "bEnableHairGrowth:Areas"
		ReadSettings()
		StartAllGrowth()
	ElseIf id == "fHairGrowthHours:Areas"
		ReadSettings()
		StartOrStopGrowth(fHairGrowthHours, 1)
	ElseIf id == "fFacialHairGrowthHours:Areas"
		ReadSettings()
		StartOrStopGrowth(fFacialHairGrowthHours, 2)
	ElseIf id == "fPubicHairGrowthHours:Areas"
		ReadSettings()
		StartOrStopGrowth(fPubicHairGrowthHours, 3)
	ElseIf id == "bAreaNotifications:General" || id == "bEnableLongHair:Areas" || id == "bEnableHairLoss:Areas" || id == "bRandomHair:Areas" || id == "bKeepUnknownHair:Areas" || id == "bRadsIngestedCount:Areas" || id == "iRadsHairLoss:Areas" || id == "iRadsFraction:Areas" || id == "fHairLockedHours:Areas" || id == "fRadsRecoveryHours:Areas" || id == "iLongHair:Areas" || id == "iLongBeard:Areas" || id == "iLongPubicHair:Areas" || id == "iFactionAffected:Areas"
		ReadSettings()
	EndIf
EndFunction

Function PickReset(Bool r)
	If r
		Pick(1, r)
		Pick(2, r)
		Pick(3, r)
	EndIf
EndFunction

Function PickAll(Bool r)
	PickReset(r)
	Pick(1)
	Pick(2)
	Pick(3)
EndFunction

Function Pick(Int a, Bool r = false)
	If DepsMissing(a) || WrongSex(a)
		Return
	EndIf
	String s = "Hair: Cached " + ASS_Enum.N(a)
	Int[] h = GetCache(a)
	Int f = 0
	While f < h.Length
		If r
			h[f] = -1
		ElseIf h[f] < 0
			MatchInfo m = PickHair(f, a, true, true)
			h[f] = m.piNewPos
			ASS_Util.DetailedDebug(s + " Pos:" + h[f] + " Faction:" + ASS_Enum.FN(f) + "(" + f + ")")
			If AssimilationBehaviorQuest.IsRunning()
				ASS_Util.Debug("Hair: Behavior pick stop")
			EndIf
		EndIf
		f += 1
	EndWhile
	ASS_Util.Debug(s + " Reset:" + r + " Picks:" + h)
EndFunction

Function PickStart()
	StartTimer(PickTimerDelay, iPickTimerId)
EndFunction

Event OnTimer(int aiTimerID)
	If aiTimerID == iPickTimerId
		PickAll(false)
	EndIf
EndEvent

Event OnTimerGameTime(Int aiTimerId)
	If ASS_Enum.IsLocked(aiTimerId)
		UnlockFaction()
	ElseIf ASS_Enum.IsLockedRads(aiTimerId)
		UnlockHairRads()
	ElseIf ASS_Enum.IsHead(aiTimerId)
		GrowHair()
	ElseIf ASS_Enum.IsBeard(aiTimerId)
		GrowBeard()
	ElseIf ASS_Enum.IsPubic(aiTimerId)
		GrowPubicHair()
	EndIf
EndEvent

Event OnMenuOpenCloseEvent(string asMenuName, bool abOpening)
	If asMenuName != "LooksMenu" || abOpening
		Return
	EndIf

	AffectFactionBase(0, 0, false, false, true)
	Int h = GetPos(1)
	Int b = GetPos(2)

	Int m = -1
	Int i = 0
	Int[] f = None

	If IsHairLockedRads()
		f = GetIndex(0, true)
		m = 171
	Else
		Int iLockedFaction = GetLockedFaction()
		If iLockedFaction >= 0
			i = iLockedFaction
			f = GetIndex(i)
			m = 170
		ElseIf ASS_Faction.Assimilated()
			i = ASS_Faction.GetAssimilatedFactionEnum()
			f = GetIndex(i)
			m = 169
		EndIf
	EndIf

	ASS_Util.DetailedDebug("Hair: LooksMenu Hair:" + h + " Beard:" + b + " Msg:" + m + " Styles:" + f)
	If f == None
		Return
	EndIf

	If (h >= 0 && FindIndexPos(f, h) < 0) || (b >= 0 && FindIndexPos(f, b) < 0)
		ASS_Message.Show(m)
		AffectFaction(i)
	Else
		PickReset(true)
		PickStart()
	EndIf
EndEvent

Function SetMatch(Bool p, Bool s, Int i, Int x)
	If p
		kMatchesPicks[i] = x
	ElseIf s
		kMatchesShorten[i] = x
	Else
		kMatchesGrow[i] = x
	EndIf
EndFunction

Int Function GetMatch(Bool p, Bool s, Int i)
	If p
		Return kMatchesPicks[i]
	ElseIf s
		Return kMatchesShorten[i]
	Else
		Return kMatchesGrow[i]
	EndIf
EndFunction

Int[] Function GetCache(Int a)
	If ASS_Enum.IsHead(a)
		Return kPicksHair
	ElseIf ASS_Enum.IsBeard(a)
		Return kPicksBeard
	ElseIf ASS_Enum.IsPubic(a)
		Return kPicksPubic
	Else
		Return None
	EndIf
EndFunction

Int Function FindIndexPos(Int[] f, Int x)
	If f == None || x < 0
		Return -1
	EndIf
	Int i = 0
	While i < f.Length
		If f[i] == x
			Return i
		Endif
		i += 1
	EndWhile
	Return -1
EndFunction

Int[] Function GetIndex(Int f, Bool r = false)
	Int[] h = None
	If r
		h = kRads
	ElseIf f == ASS_Enum.EFactionOther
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

Int Function GetPos(Int a)
	Int i
	If ASS_Enum.IsHead(a)
		i = PlayerRef.GetValue(AssimilationHeadHairPos) as Int
	ElseIf ASS_Enum.IsBeard(a)
		i = PlayerRef.GetValue(AssimilationFacialHairPos) as Int
	ElseIf ASS_Enum.IsPubic(a)
		i = PlayerRef.GetValue(AssimilationPubicHairPos) as Int
	Else
		i = -1
	EndIf
	ASS_Util.DetailedDebug("Hair: Get " + ASS_Enum.N(a) + " Pos:" + i)
	Return i
EndFunction

Function SetPos(Int a, Int i)
	If ASS_Enum.IsHead(a)
		PlayerRef.SetValue(AssimilationHeadHairPos, i)
	ElseIf ASS_Enum.IsBeard(a)
		PlayerRef.SetValue(AssimilationFacialHairPos, i)
	ElseIf ASS_Enum.IsPubic(a)
		PlayerRef.SetValue(AssimilationPubicHairPos, i)
	EndIf
	ASS_Util.DetailedDebug("Hair: Set " + ASS_Enum.N(a) + " Pos:" + i)
EndFunction

; also used by ASS_Player script to prohibit swap to longer saved hairstyle
Int Function GetLen(Int a)
	Return GetLenPos(GetPos(a))
EndFunction

Int Function GetLenPos(Int i)
	If i < 0
		Return 0
	EndIf
	Return kHairstyles[i].pLength
EndFunction

Function AffectFaction(Int f, Actor a = None)
	Int i = ASS_Faction.GetAssimilatedFactionEnum()
	If i >= 0
		If iFactionAffected == 1
			f = i
		EndIf
	Else
		If GetLockedFaction() < 0
			LockFaction(f)
		EndIf
	EndIf

	Bool r = AffectFactionBase(f, 1, true)
	If ASS_Util.ChancePasses("iBeard:Areas")
		r = r || AffectFactionBase(f, 2, true)
	EndIf
	If ASS_Util.ChancePasses("iPubicHair:Areas")
		r = r || AffectFactionBase(f, 3, true)
	EndIf
	If r
		PickStart()
	EndIf
EndFunction

Bool Function WrongSex(Int a)
	Return ((ASS_Enum.IsBeard(a) && !ASS_Util.IsPlayerMale()) || (ASS_Enum.IsPubic(a) && !ASS_Util.IsPlayerFemale()))
EndFunction

Bool Function DepsMissing(Int a)
	Bool b = ASS_Deps.IsLooksMenuAvailable()
	ASS_Util.DetailedDebug("Hair: Area:" + ASS_Enum.N(a) + " LooksMenu:" + b)
	Return ASS_Enum.IsPubic(a) && !b
EndFunction

Bool Function AffectFactionBase(Int aiFaction, Int aiArea, Bool abShorten = false, Bool abSilent = false, Bool abInit = false)
	Bool r = false
	If !abInit
		If DepsMissing(aiArea)
			ASS_Util.DetailedDebug("Hair: Skip affect as deps missing")
			Return r
		EndIf
		If WrongSex(aiArea)
			ASS_Util.DetailedDebug("Hair: Skip affect as female beard for or male pubic")
			Return r
		EndIf
	EndIf
	Int iLockedFaction = GetLockedFaction()
	If iLockedFaction >= 0
		aiFaction = iLockedFaction
	EndIf
	Bool bLockedRads = IsHairLockedRads()
	Int[] cache = GetCache(aiArea)
	Int pos = -1
	If cache != None 
		pos = cache[aiFaction]
	EndIf
	ASS_Util.DetailedDebug("Hair: Affect Cache:" + pos + " Area:" + ASS_Enum.N(aiArea) + " Shorten:" + abShorten + " Faction:" + ASS_Enum.FN(aiFaction) + "(" + aiFaction + ")")
	MatchInfo m
	If pos < 0 || !abShorten || bLockedRads || abInit
		m = PickHair(aiFaction, aiArea, false, abShorten, bLockedRads, abInit)
		pos = m.piNewPos
	Else
		m = InitMatchInfo(aiArea)
	EndIf
	Int len = 0
	If pos >= 0
		len = GetLenPos(pos)
	EndIf
	r = ApplyHair(aiFaction, aiArea, m.piLen, len, m.piPos, pos, abShorten, bLockedRads, abSilent)
	If !abInit
		Pick(aiArea, true)
	EndIf
	Return r
EndFunction

MatchInfo Function PickHair(Int aiFaction, Int aiArea, Bool abPick = false, Bool abShorten = false, Bool abLockedRads = false, Bool abInit = false)
	MatchInfo m = MatchHair(aiFaction, aiArea, abPick, abShorten, abLockedRads, abInit)
	m.piNewPos = m.piPos
	m.piNewLen = m.piLen
	If abShorten && m.piLen <= 1
		m.piNewPos = -1
		m.piNewLen = 0
	ElseIf m.piNum > 0
		m.piNewPos = PickRandomHair(aiArea, abPick, abShorten, m.piNum)
		m.piNewLen = GetLenPos(m.piNewPos)
	EndIf
	Return m
EndFunction

MatchInfo Function InitMatchInfo(Int a)
	String s = ASS_Enum.N(a)
	MatchInfo m = new MatchInfo
	m.piNum = 0
	m.piPos = GetPos(a)
	If m.piPos == -2    ; unknown hair
		m.piLen = -1
	ElseIf m.piPos == -1    ; no hair
		m.piLen = 0
	ElseIf m.piPos >= 0
		m.piLen = GetLenPos(m.piPos)
	Else
		ASS_Util.Log("ERROR: Hair: Unsupported " + s + " Pos:" + m.piPos + " so set unknown")
		m.piPos = -2
		m.piLen = -1
	EndIf
	ASS_Util.Debug("Hair: Current " + s + " Pos:" + m.piPos + " Len:" + m.piLen)
	Return m
EndFunction

MatchInfo Function MatchHair(Int aiFaction, Int aiArea, Bool abPick = false, Bool abShorten = false, Bool abLockedRads = false, Bool abInit = false)
	String sAreaName = ASS_Enum.N(aiArea)
	MatchInfo m = InitMatchInfo(aiArea)

	Int posHead = -2     ; unknown style
	If !ASS_Util.ActorHasHeadPartType(PlayerRef, 3)
		posHead = -1     ; no hair HeadParts
	EndIf
	Int posBeard = -2    ; unknown style
	If !ASS_Util.ActorHasHeadPartType(PlayerRef, 4)
		posBeard = -1    ; no beard HeadParts
	EndIf
	Int posPubic = -1    ; no pubic hair as overlays do not have a type

	If abShorten && m.piLen <= 1
		m.piNewPos = -1
		m.piNewLen = 0
		ASS_Util.Debug("Hair: " + sAreaName + " already removed (Len:0) or at shortest (Len:1)")
		Return m
	EndIf

	If !abInit
		If abPick && LP
			ASS_Util.Debug("Hair: Picking")
			Return m
		ElseIf abShorten && LS
			ASS_Util.Debug("Hair: Shortening")
			Return m
		ElseIf !abShorten && LG
			ASS_Util.Debug("Hair: Growing")
			Return m
		EndIf
		If abPick
			LP = true
		ElseIf abShorten
			LS = true
		Else
			LG = true
		EndIf
	EndIf

	Int iSex = ASS_Util.GetPlayerSex()
	Int[] kIndex = GetIndex(aiFaction, abLockedRads)
	ASS_Util.Debug("Hair: Matching " + kIndex.Length + " entries. Area:" + sAreaName + "(" + aiArea + ") Faction:" + ASS_Enum.FN(aiFaction) + "(" + aiFaction + ") Sex:" + ASS_Enum.GetSexName(iSex) + "(" + iSex + ")" + " Init:" + abInit + " Pick:" + abPick + " Shorten:" + abShorten + " RandomHair:" + bRandomHair + " LockedRads:" + abLockedRads + " MaxLen:" + iMaxLen + " MaxHair:" + iMaxHairLen + " MaxBeard:" + iMaxBeardLen + " MaxPubic:" + iMaxPubicLen)
	Overlays:Entry[] playerOverlays = GetOverlays(PlayerRef)
	Float fTimeStart = Utility.GetCurrentRealTime()

	If abShorten
		m.piNewLen = 1
	Else
		m.piNewLen = iMaxLen
	EndIf
	Int i = 0
	While i < kIndex.Length
		HairstyleInfo h = kHairstyles[kIndex[i]]

		Bool bInstalled = ASS_Deps.IsInstalled(h.pFilename)

		If bInstalled && h.pFormId != 0 && h.pPart == None
			h.pPart = Game.GetFormFromFile(h.pFormId, h.pFilename) as HeadPart
			If h.pPart != None
				If h.pPart.IsExtraPart()
					ASS_Util.Log("Hair: ERROR: Form is extra part. Pos:" + i + " Name:" + h.pName + " File:" + h.pFilename + " Form:" + h.pFormId + " Part:" + h.pPart)
					kHairstyles[kIndex[i]].pPart = None  ; do not use extra parts
					h.pPart = None
				Else
					kHairstyles[kIndex[i]].pPart = h.pPart
				EndIf
			Else
				ASS_Util.Log("Hair: ERROR: Form not found. Pos:" + i + " Name:" + h.pName + " File:" + h.pFilename + " Form:" + h.pFormId)
			EndIf
		EndIf

		If abInit
			If h.pPart != None
				If ASS_Enum.IsHairAreaHead(h.pType)
					If h.pLength > iMaxHairLen
						iMaxHairLen = h.pLength
					EndIf
					If ASS_Util.ActorHasHeadPart(PlayerRef, h.pPart)
						posHead = kIndex[i]
					EndIf
				ElseIf ASS_Enum.IsHairAreaBeard(h.pType)
					If h.pLength > iMaxBeardLen
						iMaxBeardLen = h.pLength
					EndIf
					If ASS_Util.ActorHasHeadPart(PlayerRef, h.pPart)
						posBeard = kIndex[i]
					EndIf
				EndIf
			ElseIf h.pTemplate != ""
				If ASS_Enum.IsHairAreaPubic(h.pType)
					If h.pLength > iMaxPubicLen
						iMaxPubicLen = h.pLength
					EndIf
					If GetOverlay(playerOverlays, h.pTemplate) != None
						posPubic = kIndex[i]
					EndIf
				EndIf
			EndIf
		Else
			Bool bMatch = bInstalled && (h.pPart != None || h.pTemplate != "") && h.pType == aiArea && (h.pSex == ASS_Enum.ESexBoth || h.pSex == iSex)
			If bMatch
				If !bRandomHair && m.piLen >= 0
					If abShorten && h.pLength < m.piLen
						If h.pLength > m.piNewLen
							m.piNewLen = h.pLength
							m.piNum = 0
							bMatch = true
						ElseIf h.pLength == m.piNewLen
							bMatch = true
						Else
							bMatch = false
						EndIf
					ElseIf !abShorten && h.pLength > m.piLen
						If h.pLength < m.piNewLen
							m.piNewLen = h.pLength
							m.piNum = 0
							bMatch = true
						ElseIf h.pLength == m.piNewLen
							bMatch = true
						Else
							bMatch = false
						EndIf
					Else
						bMatch = false
					EndIf
				EndIf
				If bMatch
					SetMatch(abPick, abShorten, m.piNum, kIndex[i])
					m.piNum += 1
				EndIf
			EndIf
			ASS_Util.DetailedDebug("Hair: Match:" + bMatch + " Pos:" + i + " Link:" + kIndex[i] + " Len:" + h.pLength + " Area:" + h.pType + " Sex:" + h.pSex)
		EndIf

		i += 1
	EndWhile

	String d = " in " + (Utility.GetCurrentRealTime() - fTimeStart) + " sec"
	If abInit
		SetPos(1, posHead)
		SetPos(2, posBeard)
		SetPos(3, posPubic)
		ASS_Util.Debug("Hair: Saved Positions" + d + " [-2=unknown, -1=none] Hair:" + posHead + " Beard:" + posBeard + " Pubic:" + posPubic)
	Else
		ASS_Util.Debug("Hair: Found " + m.piNum + " matches for " + sAreaName + d)
		If abPick
			LP = false
		ElseIf abShorten
			LS = false
		Else
			LG = false
		EndIf
	EndIf

	Return m
EndFunction

Int Function PickRandomHair(Int a, Bool p, Bool s, Int n)
	If n <= 0
		Return -1
	EndIf
	Int i = Utility.RandomInt(0, n-1)
	Int x = GetMatch(p, s, i)
	ASS_Util.Debug("Hair: Random " + ASS_Enum.N(a) + " Picking:" + p + " Shorten:" + s + " Picked:" + i + " NewPos:" + x + " NewLen:" + GetLenPos(x))
	Return x
EndFunction

Bool Function ApplyHair(Int aiFaction, Int aiArea, Int aiLen, Int aiNewLen, Int aiPos, Int aiNewPos, Bool abShorten, Bool abLockedRads, Bool abSilent)
	String s = ASS_Enum.N(aiArea)
	If aiLen == aiNewLen
		ASS_Util.Debug("Hair: Same length. Keep " + s + " at Pos:" + aiPos + " Len:" + aiLen)
		If !abShorten
			LongHairEffect(aiArea, aiNewLen)
		EndIf
		Return false
	EndIf
	If aiLen < 0 && KeepUnknown(abLockedRads)
		ASS_Util.Debug("Hair: Unknown style. Keep " + s + " at Pos:" + aiPos + " Len:" + aiLen)
		Return false
	EndIf	
	If aiNewLen == 0
		RemoveHairArea(aiFaction, aiArea)
		PlayShortenSound(true)
	Else
		ChangeHairArea(aiFaction, aiArea, aiNewPos)
		If abShorten
			PlayShortenSound(false)
		Else
			LongHairEffect(aiArea, aiNewLen)
		EndIf
		FavoriteMessage(aiArea, ASS_Player.SavedPos(aiArea, aiNewPos))
	EndIf
	AffectFactionMessage(aiArea, abSilent)
	Return true
EndFunction

Function LongHairEffect(Int a, Int aiLen)
	If !bEnable || !bEnableLongHair
		ASS_Util.DetailedDebug("Hair: Skip Long Effect Enable:" + bEnable + " EnableLongHair:" + bEnableLongHair)
		Return
	EndIf
	If ASS_Enum.IsHead(a)
		BaseLongHairEffect("Hair", aiLen, iMaxHairLen, iLongHair, AssimilationLongHair, 109)
	ElseIf ASS_Enum.IsBeard(a)
		BaseLongHairEffect("Beard", aiLen, iMaxBeardLen, iLongBeard, AssimilationLongBeard, 110)
	ElseIf ASS_Enum.IsPubic(a)
		BaseLongHairEffect("Pubic Hair", aiLen, iMaxPubicLen, iLongPubicHair, AssimilationLongPubicHair, 111)
	EndIf
EndFunction

Function BaseLongHairEffect(String s, Int aiLen, Int aiMax, Int aiLimit, Potion akEffect, Int aiMessage)
	Float fLen = aiLen as Float
	Float fMax = aiMax as Float
	Float fLimit = aiLimit as Float
	Float fRatio = fLen / fMax
	Float fPercent = fRatio * 100.0
	ASS_Util.DetailedDebug("Hair: Long " + s + " Effect:" + akEffect + " Len:" + fLen + " Max:" + fMax + " Ratio:" + fRatio + " Percent:" + fPercent + " Limit:" + fLimit)
	If fPercent >= fLimit
		PlayerRef.EquipItem(akEffect, false, true)
		ASS_Message.Show(aiMessage)
	EndIf
EndFunction

Function PlayShortenSound(Bool abRemove)
	If abRemove
		Assimilation_ElectricTrimmer.Play(PlayerRef)
	Else
		If Utility.RandomInt(0,1) == 0
			Assimilation_ScissorsTrimming.Play(PlayerRef)
		Else
			Assimilation_ScissorsThinning.Play(PlayerRef)
		EndIf
	EndIf
EndFunction

Bool Function KeepUnknown(Bool abLockedRads)
	Return !ASS_Faction.Assimilated() && !abLockedRads && bKeepUnknownHair
EndFunction

Function FavoriteMessage(Int a, Int p)
	If bAreaNotifications && p >= 0
		If ASS_Enum.IsHead(a)
			ASS_Message.Show(150, p+1)
		ElseIf ASS_Enum.IsBeard(a)
			ASS_Message.Show(151, p+1)
		ElseIf ASS_Enum.IsPubic(a)
			ASS_Message.Show(152, p+1)
		EndIf
	EndIf
EndFunction

Function AffectFactionMessage(Int a, Bool abSilent)
	If !abSilent && bAreaNotifications
		If ASS_Enum.IsHead(a)
			ASS_Message.Show(48)
		ElseIf ASS_Enum.IsBeard(a)
			ASS_Message.Show(49)
		ElseIf ASS_Enum.IsPubic(a)
			ASS_Message.Show(108)
		EndIf
	EndIf
EndFunction

Bool Function LengthenHairArea(Int a)
	Return AffectFactionBase(GetAssimilatedFaction(), a, false, true)
EndFunction

Bool Function ShortenHairArea(Int a)
	Return AffectFactionBase(GetAssimilatedFaction(), a, true, true)
EndFunction

Int Function GetAssimilatedFaction()
	Int f = ASS_Faction.GetAssimilatedFactionEnum()
	If f > 0
		Return f
	EndIf
	Return 0
EndFunction

Int Function GetLockedFaction()
	Return PlayerRef.GetValue(AssimilationHairLockedFaction) as Int
EndFunction

Function LockFaction(Int f)
	If fHairLockedHours > 0.0
		PlayerRef.SetValue(AssimilationHairLockedFaction, f)
		StartTimerGameTime(fHairLockedHours, ASS_Enum.EAreaHairLocked)
	Else
		UnlockFaction()
	EndIf
EndFunction

Function UnlockFaction()
	PlayerRef.SetValue(AssimilationHairLockedFaction, -1.0)
EndFunction

Float Function Radiation(Bool abIngested)
	Float fDiff = 0
	If bEnable && bEnableHairLoss
		fDiff = UpdatePlayerHairRads(abIngested)
		If iRadsHairLoss > 0 && PlayerRef.GetValue(AssimilationTotalRads) >= iRadsHairLoss
			LockHairRads()
		EndIf
	EndIf
	Return fDiff
EndFunction

Float Function UpdatePlayerHairRads(Bool abIngested)
	Float fRads = PlayerRef.GetValue(Rads)
	Float fDiff = 0
	If !abIngested || bRadsIngestedCount
		fDiff = Math.Max(0.0, fRads - PlayerRef.GetValue(AssimilationLastRads))
		PlayerRef.SetValue(AssimilationTotalRads, PlayerRef.GetValue(AssimilationTotalRads) + fDiff)
	EndIf
	PlayerRef.SetValue(AssimilationLastRads, fRads)
	Return fDiff
EndFunction

Function ClearHairRads()
	PlayerRef.SetValue(AssimilationLastRads, 0.0)
	PlayerRef.SetValue(AssimilationTotalRads, 0.0)
EndFunction

Bool Function IsHairLockedRads()
	Return PlayerRef.GetValue(AssimilationHairLockedRads) as Bool
EndFunction

Function LockHairRads()
	ASS_Util.Debug("Hair: Rads Lock...")
	PlayerRef.SetValue(AssimilationHairLockedRads, 1.0)
	ASS_API.SHLR()
	ClearHairRads()
	StartHairLockedRadsRecover()
	ASS_Message.Show(47)
	RemoveAllHair()
EndFunction

Function UnlockHairRads()
	ASS_Util.Debug("Hair: Rads Unlock...")
	PlayerRef.SetValue(AssimilationHairLockedRads, 0.0)
	ASS_API.SHUR()
	ASS_Message.Show(173)
	ClearHairRads()
EndFunction

Function StartHairLockedRadsRecover()
	Float h = ModifyForRads(fRadsRecoveryHours)
	ASS_Util.Debug("Hair: Rads lock for " + h + " game hours")
	StartTimerGameTime(h, ASS_Enum.EAreaHairLockedRads)
EndFunction

Function RemoveAllHair()
	RemoveHairArea(-1, 1)
	RemoveHairArea(-1, 2)
	RemoveHairArea(-1, 3)
EndFunction

Function RemoveHairArea(Int f, Int a)
	If ASS_Enum.IsHead(a)
		RemoveHair(f)
		StartOrStopGrowth(fHairGrowthHours, 1)
	ElseIf ASS_Enum.IsBeard(a)
		RemoveBeard(f)
		StartOrStopGrowth(fFacialHairGrowthHours, 2)
	ElseIf ASS_Enum.IsPubic(a)
		RemovePubicHair(f)
		StartOrStopGrowth(fPubicHairGrowthHours, 3)
	EndIf
EndFunction

Function RemoveHair(Int f)
	ASS_Util.RemoveAllHeadPartType(PlayerRef, 3)
	ASS_Util.Debug("Hair: Removed hair")
	PlayerRef.SetValue(AssimilationHeadHairPos, -1.0)
	ASS_API.SHC(f, None, None)
EndFunction

Function RemoveBeard(Int f)
	If ASS_Util.IsPlayerFemale()
		Return
	EndIf
	ASS_Util.RemoveAllHeadPartType(PlayerRef, 4)
	ASS_Util.Debug("Hair: Removed beard")
	PlayerRef.SetValue(AssimilationFacialHairPos, -1.0)
	ASS_API.SFHC(f, None, None)
EndFunction

Function RemovePubicHair(Int f)
	If ASS_Util.IsPlayerMale()
		Return
	EndIf
	Int uid = PlayerRef.GetValue(AssimilationPubicHairUid) as Int
	If RemoveOverlay(PlayerRef, uid)
		ASS_Util.Debug("Hair: Removed pubic hair Uid:" + uid)
		PlayerRef.SetValue(AssimilationPubicHairUid, -1.0)
		PlayerRef.SetValue(AssimilationPubicHairPos, -1.0)
		ASS_API.SPHC(f, None, None)
		Overlays.Update(PlayerRef)
		PlayerRef.QueueUpdate()
	EndIf		
EndFunction

Function GrowHair()
	If (PlayerRef.GetValue(AssimilationHairLockedRads) || PlayerRef.GetValue(AssimilationTotalRads) != 0.0) && PlayerRef.GetValue(Rads) == 0.0
		UnlockHairRads()
	EndIf
	If bEnable && bEnableHairGrowth && fHairGrowthHours > 0
		GrowArea(1)
	EndIf
	StartOrStopGrowth(fHairGrowthHours, 1)
EndFunction

Function GrowBeard()
	If bEnable && bEnableHairGrowth && fFacialHairGrowthHours > 0
		GrowArea(2)
	EndIf
	StartOrStopGrowth(fFacialHairGrowthHours, 2)
EndFunction

Function GrowPubicHair()
	If bEnable && bEnableHairGrowth && fPubicHairGrowthHours > 0
		GrowArea(3)
	EndIf
	StartOrStopGrowth(fPubicHairGrowthHours, 3)
EndFunction

Function GrowArea(Int a)
	If AffectFactionBase(GetAssimilatedFaction(), a, false, true)
		PickStart()
	EndIf
EndFunction

Function StartAllGrowth()
	StartOrStopGrowth(fHairGrowthHours, 1)
	StartOrStopGrowth(fFacialHairGrowthHours, 2)
	StartOrStopGrowth(fPubicHairGrowthHours, 3)
EndFunction

Function StartOrStopGrowth(Float afHours, Int a)
	If bEnable && bEnableHairGrowth && afHours > 0
		Float h = ModifyForRads(afHours)
		ASS_Util.Debug("Hair: Next " + ASS_Enum.N(a) + " growth in " + h + " game hours")
		StartTimerGameTime(h, a)
	Else
		ASS_Util.Debug("Hair: Stop " + ASS_Enum.N(a) + " growth")
		CancelTimerGameTime(a)
	EndIf
EndFunction

Float Function ModifyForRads(Float f)
	Float fRads = PlayerRef.GetValue(Rads) as Float
	If fRads > 0 && iRadsFraction > 0
		Return f + ((fRads / iRadsFraction) / 60)
	EndIf
	Return f
EndFunction

Function ChangeHairArea(Int f, Int a, Int p)
	If ASS_Enum.IsHead(a)
		ChangeHeadHairPos(f, p)
		StartOrStopGrowth(fHairGrowthHours, 1)
	ElseIf ASS_Enum.IsBeard(a)
		ChangeFacialHairPos(f, p)
		StartOrStopGrowth(fFacialHairGrowthHours, 2)
	ElseIf ASS_Enum.IsPubic(a)
		ChangePubicHairPos(f, p)
		StartOrStopGrowth(fPubicHairGrowthHours, 3)
	EndIf
EndFunction

Function ChangeHeadHairPos(Int f, Int p)
	HeadPart part = ChangeHeadPartPos(p)
	If part != None
		ASS_API.SHC(f, None, part)
		PlayerRef.SetValue(AssimilationHeadHairPos, p)
	EndIf
EndFunction

Function ChangeFacialHairPos(Int f, Int p)
	HeadPart part = ChangeHeadPartPos(p)
	If part != None
		ASS_API.SFHC(f, None, part)
		PlayerRef.SetValue(AssimilationFacialHairPos, p)
	EndIf
EndFunction

HeadPart Function ChangeHeadPartPos(Int p)
	If p < 0
		ASS_Util.Log("Hair: ERROR: Pos:" + p)
		Return None
	EndIf
	HairstyleInfo h = kHairstyles[p]
	String name = h.pName
	HeadPart part = h.pPart
	Int len = h.pLength
	Int id = h.pFormId
	String file = h.pFilename
	If part == None && ASS_Deps.IsInstalled(file)
		part = Game.GetFormFromFile(id, file) as HeadPart
	EndIf
	String base = "Name:" + name + " Pos:" + p + " Len:" + len + " File:" + file + " Form:" + id
	If part == None
		ASS_Util.Log("Hair: ERROR: Form not found " + base)
		Return None
	EndIf
	kHairstyles[p].pPart = part
	PlayerRef.ChangeHeadPart(part)
	ASS_Util.Debug("Hair: Changed " + base + " Part:" + part.GetName() + " Type:" + ASS_Util.HeadPartTypeName(part.GetType()))
	PlayerRef.QueueUpdate(flags = 0xC)
	Return part
EndFunction

Overlays:Entry[] Function GetOverlays(Actor a)
	Return Overlays.GetAll(a, ASS_Util.IsFemale(a))
EndFunction

Overlays:Entry Function GetOverlay(Overlays:Entry[] o, String t)
	Int i = 0
	While i < o.Length
		If o[i].template == t
			Return o[i]
		EndIf
		i += 1
	EndWhile
	Return None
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
		ASS_Util.Debug("Hair: Removed overlay with Uid:" + uid)
		Return true
	EndIf
	Return false
EndFunction

Function ChangePubicHairPos(Int f, Int p)
	If p < 0
		ASS_Util.Log("Hair: ERROR: Pos:" + p)
		Return
	EndIf
	HairstyleInfo h = kHairstyles[p]
	String name = h.pName
	Int len = h.pLength
	String file = h.pFilename
	String t = h.pTemplate
	String base = "Name:" + name + " Pos:" + p + " Len:" + len + " File:" + file + " Templ:" + t
	If !ASS_Deps.IsInstalled(file)
		ASS_Util.Log("Hair: ERROR: Plugin not installed " + base)
		Return
	EndIf
	Int uid = PlayerRef.GetValue(AssimilationPubicHairUid) as Int
	If RemoveOverlay(PlayerRef, uid)
		ASS_Util.Debug("Hair: Removed pubic hair Uid:" + uid)
	EndIf
	Int uidNew = AddOverlay(PlayerRef, t)
	ASS_API.SPHC(f, None, t)
	ASS_Util.Debug("Hair: Added pubic hair " + base + " Uid:" + uidNew)
	PlayerRef.SetValue(AssimilationPubicHairUid, uidNew)
	PlayerRef.SetValue(AssimilationPubicHairPos, p)
	Overlays.Update(PlayerRef)
	PlayerRef.QueueUpdate(flags = 0xC)
EndFunction