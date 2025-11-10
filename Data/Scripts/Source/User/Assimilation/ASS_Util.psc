Scriptname Assimilation:ASS_Util extends Quest
	{Utility functions}

; needed for string functions
Import LL_FourPlay

; needed for advanced menu
Import MCM
; must enable Mod Configuration Menu mod to compile
; Dir: Data/F4SE/Plugins Files: mcm.dll

; needed for animation triggering
AAF:AAF_API AAF_API
; must enable Advanced Animation Framework mod to compile
; Dir: Data/AAF

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group GameAssets
	Form Property PipBoy Auto Const Mandatory
		{Base game Pip-Boy}
	Idle Property RaiderSheath Auto Const Mandatory
		{Weapon Sheath Idle}
	Idle Property InitializeMTGraphInstant Auto Const Mandatory
		{Reset idle}
	Keyword Property LinkPowerArmor Auto Mandatory
EndGroup

Group Factions
	Faction Property RaiderEnemyFaction Auto Const Mandatory
	Faction Property RaiderFaction Auto Const Mandatory
	Faction Property GunnerFaction Auto Const Mandatory
	Faction Property ChildrenOfAtomFaction Auto Const Mandatory
	Faction Property GlowingSeaChildrenFaction Auto Const Mandatory
		{Glowing Sea Crater COA}
	Faction Property TriggermanFaction Auto Const Mandatory
	Faction Property TheForgedFaction Auto Const Mandatory
	Faction Property RailroadFaction Auto Const Mandatory
	Faction Property BrotherhoodofSteelFaction Auto Const Mandatory
	Faction Property InstituteFaction Auto Const Mandatory
	Faction Property MinutemenFaction Auto Const Mandatory
	Faction Property DLC01RaiderFaction Auto Const Mandatory
		{Rust Devils}
	Faction Property DLC03ChildrenofAtomFaction Auto Const Mandatory
		{Far Harbor COA}
	Faction Property DLC03TrapperFaction Auto Const Mandatory
	Faction Property DLC04GangOperatorsFaction Auto Const Mandatory
	Faction Property DLC04GangPackFaction Auto Const Mandatory
	Faction Property DLC04GangDisciplesFaction Auto Const Mandatory
	Faction Property DLC04HubologistFaction Auto Const Mandatory
	Faction Property DN054AtomCatFaction Auto Const Mandatory
	Keyword Property AssimilationFactionRustDevil Auto Const Mandatory
	Keyword Property AssimilationFactionTrapper Auto Const Mandatory
	Keyword Property AssimilationFactionOperators Auto Const Mandatory
	Keyword Property AssimilationFactionPack Auto Const Mandatory
	Keyword Property AssimilationFactionDisciples Auto Const Mandatory
	Keyword Property AssimilationFactionForged Auto Const Mandatory
	Keyword Property AssimilationFactionHubologist Auto Const Mandatory
	Keyword Property AssimilationFactionChildrenOfAtom Auto Const Mandatory
	Keyword Property AssimilationFactionTriggerman Auto Const Mandatory
	Keyword Property AssimilationFactionRailroad Auto Const Mandatory
	Keyword Property AssimilationFactionBrotherhoodOfSteel Auto Const Mandatory
	Keyword Property AssimilationFactionInstitute Auto Const Mandatory
	Keyword Property AssimilationFactionMinutemen Auto Const Mandatory
	Keyword Property AssimilationFactionGunner Auto Const Mandatory
	Keyword Property AssimilationFactionRaider Auto Const Mandatory
	Keyword Property AssimilationFactionAtomCat Auto Const Mandatory
EndGroup

Group Races
	FormList Property Assimilation_RacesHuman Auto Const Mandatory
		{Humans including Non-Ferals}
	FormList Property Assimilation_RacesGhoul Auto Const Mandatory
		{Non-Feral}
	FormList Property Assimilation_RacesFeralGhoul Auto Const Mandatory
	FormList Property Assimilation_RacesMutant Auto Const Mandatory
	FormList Property Assimilation_RacesSynth Auto Const Mandatory
		{Gen1/Gen2}
	FormList Property Assimilation_RacesRobot Auto Const Mandatory
	FormList Property Assimilation_RacesAnimal Auto Const Mandatory
	FormList Property Assimilation_RacesAlien Auto Const Mandatory
	FormList Property Assimilation_RacesBug Auto Const Mandatory
	FormList Property Assimilation_RacesSea Auto Const Mandatory
	Keyword Property AssimilationRaceHuman Auto Const Mandatory
	Keyword Property AssimilationRaceGhoul Auto Const Mandatory
	Keyword Property AssimilationRaceFeralGhoul Auto Const Mandatory
	Keyword Property AssimilationRaceMutant Auto Const Mandatory
	Keyword Property AssimilationRaceSynth Auto Const Mandatory
	Keyword Property AssimilationRaceRobot Auto Const Mandatory
	Keyword Property AssimilationRaceAnimal Auto Const Mandatory
	Keyword Property AssimilationRaceAlien Auto Const Mandatory
	Keyword Property AssimilationRaceBug Auto Const Mandatory
	Keyword Property AssimilationRaceSea Auto Const Mandatory
EndGroup

Group Classes
	Class Property FeralGhoulClass Auto Const Mandatory
	Class Property SupermutantClass Auto Const Mandatory
	Class Property CourserClass Auto Const Mandatory
	Class Property RobotClass Auto Const Mandatory
	Class Property RaiderClass Auto Const Mandatory
	Class Property Minuteman Auto Const Mandatory
	Class Property DLC04raiderClass Auto Const Mandatory
EndGroup

Group Constants
	String Property sModName = "Assimilation" AutoReadOnly
		{The name of this mod}
	Int Property iNumItemSlots = 44 AutoReadOnly
		{item slot count}
EndGroup

Group ListConstants
	String[] Property sHeadPartTypes Auto Const Mandatory
	String[] Property sFactionReactionTypes Auto Const Mandatory
EndGroup

Group Lists
	FormList Property Assimilation_BadWeatherList Auto Const Mandatory
		{This form list indicates bad weathers}
EndGroup

Struct FactionSetting
	Int pFactionRank
	String pFactionChance
	String pAssimilationFactionChance
	String pEndingFactionChance
	String pTheftFactionChance
	String pSexFactionChance
	String pHelpFactionChance
	String pOverseerFactionChance
	String pOverseerCollarFactionChance
	Bool pFriendly
EndStruct

Group FactionSettingsGroup
	FactionSetting[] Property kFactionSettings Auto Const Mandatory
EndGroup

; ==================================================

Function RefreshOnInit()
	; nothing to do for now
EndFunction

Function RefreshOnLoad()
	; nothing to do for now
EndFunction

Function Update()
	; nothing to do for now
EndFunction

String Function GetModName()
	Return sModName
EndFunction

String Function GetShortBool(Bool b)
	If b
		Return "T"
	Else
		Return "F"
	EndIf
EndFunction

Function Note(String s)
	If BoolSetting("bDetailedNotifications:General")
		Debug.Notification("[" + GetModName() + "] " + s)
	EndIf
	Log(s)
EndFunction

Function DetailedDebug(String s)
	If BoolSetting("bDetailedDebugNotifications:Debug")
		Debug(s)
	EndIf
EndFunction

Function Debug(String s)
	If BoolSetting("bDebugNotifications:Debug")
		Log(s)
	EndIf
EndFunction

Function Log(String s)
	Debug.Trace("[" + GetModName() + "] " + s)
EndFunction

Bool Function CheckDebug(Bool b, String s)
	If b
		Debug(s)
	EndIf
	Return b
EndFunction

Bool Function BoolSetting(String s)
	Return MCM.GetModSettingBool(GetModName(), s) as Bool
EndFunction

Int Function IntSetting(String s)
	Return MCM.GetModSettingInt(GetModName(), s) as Int
EndFunction

Int Function BoundedIntSetting(String s, Int min, Int max)
	Int i = MCM.GetModSettingInt(GetModName(), s) as Int
	Return Math.min(Math.max(min, i), max) as Int
EndFunction

String Function StringSetting(String s)
	Return MCM.GetModSettingString(GetModName(), s) as String
EndFunction

Function SetStringSetting(String s, String v)
	MCM.SetModSettingString(GetModName(), s, v)
EndFunction

Float Function FloatSetting(String s)
	Return MCM.GetModSettingFloat(GetModName(), s) as Float
EndFunction

Float Function BoundedFloatSetting(String s, Float min, Float max)
	Float f = MCM.GetModSettingFloat(GetModName(), s) as Float
	Return Math.min(Math.max(min, f), max) as Float	
EndFunction

String Function GetSettingName(String asSectionName, String asBaseName, Int iIndex)
	Return asBaseName + (iIndex + 1) + ":" + asSectionName
EndFunction

Bool Function ChancePasses(String asName)
	Float f = IntSetting(asName) as Float
	Float r = Utility.RandomFloat(0.0, 99.0)
	Bool b = r < f
	DetailedDebug("Util: " + asName + "=" + r + " < " + f + " is " + b)
	Return b
EndFunction

Bool Function PercentPasses(Float aiPercent)
	Return aiPercent > Utility.RandomFloat(0.0, 99.0)
EndFunction

Bool Function FactionChancePasses(Int aiFaction, String asAffectedSetting, String asChanceSetting, String asArea)
	If asChanceSetting == ""
		DetailedDebug("Util: No " + asArea + " chance setting for Faction:" + aiFaction)
		Return false
	EndIf
	Int iAffected = IntSetting(asAffectedSetting)
	If iAffected == 2
		DetailedDebug("Util: " + asArea + " chance setting passes for Faction:" + aiFaction + " due to always selection")
		Return true
	ElseIf iAffected == 1
		DetailedDebug("Util: " + asArea + " chance setting fails for Faction:" + aiFaction + " due to never selection")
		Return false
	EndIf
	Bool bResult = ChancePasses(asChanceSetting)
	DetailedDebug("Util: " + asArea + " chance setting " + asChanceSetting + " result is " + bResult + " for Faction:" + aiFaction)
	Return bResult
EndFunction

Bool Function AreasFactionChancePasses(Int f)
	Return FactionChancePasses(f, "iAffected:Areas", kFactionSettings[f].pFactionChance, "Areas")
EndFunction

Bool Function AssimilationFactionChancePasses(Int f)
	Return FactionChancePasses(f, "iAffected:Assimilation", kFactionSettings[f].pAssimilationFactionChance, "Assimilation")
EndFunction

Bool Function EndingFactionChancePasses(Int f)
	Return FactionChancePasses(f, "iOccurs:Endings", kFactionSettings[f].pEndingFactionChance, "Endings")
EndFunction

Bool Function OverseerFactionChancePasses(Int f)
	Return FactionChancePasses(f, "iOccurs:Overseer", kFactionSettings[f].pOverseerFactionChance, "Overseer")
EndFunction

Bool Function OverseerCollarFactionChancePasses(Int f)
	Return FactionChancePasses(f, "iCollarOccurs:Overseer", kFactionSettings[f].pOverseerCollarFactionChance, "Overseer Collar")
EndFunction

Bool Function TheftFactionChancePasses(Int f, Bool abInitial)
	String s
	If abInitial
		s = "iTheftAffected"
	Else
		s = "iTheftRepeatAffected"
	EndIf
	Return FactionChancePasses(f, s + ":Theft", kFactionSettings[f].pTheftFactionChance, "Theft")
EndFunction

Int Function GetSexFactionChance(Int f)
	String sChanceSetting = kFactionSettings[f].pSexFactionChance
	If sChanceSetting == ""
		sChanceSetting = "iSexOtherChance:Talk"
	EndIf
	Return IntSetting(sChanceSetting)
EndFunction

Bool Function HelpFactionChancePasses(Int f)
	String sChanceSetting = kFactionSettings[f].pHelpFactionChance
	If sChanceSetting == ""
		sChanceSetting = "iHelpOtherChance:Talk"
	EndIf
	Return FactionChancePasses(f, "iHelpAffected:Talk", sChanceSetting, "Help")
EndFunction

Bool Function IsFriendly(Int f)
	If !InvalidFaction(f, "IsFriendly")
		Return kFactionSettings[f].pFriendly
	EndIf
	Return false
EndFunction

Bool Function IsRape(String[] tags, String[] meta)
	Bool bAggressiveTag = (tags.Find("Aggressive") > -1)
	Bool bPlayerRapedMeta = (meta.Find("PlayerRaped") > -1)
	Bool bConsensualMeta = (meta.Find("Consensual") > -1)
	Bool bPlayerRapistMeta = (meta.Find("PlayerRapist") > -1)
	Bool bIsRape = bPlayerRapedMeta || (bAggressiveTag && !bConsensualMeta && !bPlayerRapistMeta)
	Debug("Util: IsRape:" + bIsRape + " Aggressive:" + bAggressiveTag + " PlayerRaped:" + bPlayerRapedMeta + " Consensual:" + bConsensualMeta + " PlayerRapist:" + bPlayerRapistMeta)
	Return bIsRape
EndFunction

Bool Function IsMasturbation(String[] tags, String[] meta)
	Return tags.Find("Masturbation") >= 0
EndFunction

Bool Function IsPlease(String[] tags, String[] meta)
	Return tags.Find("Jackoff") >= 0 || tags.Find("Blowjob") >= 0 || tags.Find("Cunnilingus") >= 0
EndFunction

Bool Function IsHugging(String[] tags, String[] meta)
	Return tags.Find("Hugging") >= 0
EndFunction

Bool Function IsKissing(String[] tags, String[] meta)
	Return tags.Find("Kissing") >= 0
EndFunction

Bool Function IsPose(String[] tags, String[] meta)
	Return tags.Find("Pose") >= 0
EndFunction

Bool Function IsProstitution(String[] tags, String[] meta)
	Return false ; cannot be determined
EndFunction

; Check if source is in target (uses LL_FourPlay)
Bool Function StringContains(String target, String source)
	Return LL_FourPlay.StringFind(target, source) != -1
EndFunction

; Split a string by delimiter (uses LL_FourPlay)
String[] Function StringSplit(String target, String delimiter = ",")
	Return LL_FourPlay.StringSplit(target, delimiter)
EndFunction

; Get first character of a string (uses LL_FourPlay) 
String Function FirstChar(String s)
	Return LL_FourPlay.StringSubstring(s, 0, 1)
EndFunction

Function CheckSettingForLeadingWhitespace(String id)
	If FirstChar(id) == "s"
		String value = StringSetting(id)
		If FirstChar(value) == " "
			String msg = "The value that you just changed has leading whitespace:\n\n'" + value + "'"
			Debug.MessageBox(msg)
		EndIf
	EndIf
EndFunction

Bool Function Match(String v, String s, Bool bRads)
	String[] a = StringSplit(v, ",")
	If bRads
		Return a.Find("rads") >=0 || a.Find("Rads") >= 0 || a.Find("RADS") >= 0
	EndIf
	Return a.Find(s) >= 0
EndFunction

Bool Function AllPluginsInstalled(String p)
	String[] a = StringSplit(p, ",")
	Int i = 0
	While i < a.Length
		If !Game.IsPluginInstalled(a[i])
			Return false
		EndIf
		i += 1
	EndWhile
	Return true
EndFunction

Form Function RandomForm(FormList akFormList)
	If akFormList == None || akFormList.GetSize() == 0
		Return None
	EndIf
	Return akFormList.GetAt(Utility.RandomInt(0, akFormList.GetSize() - 1))
EndFunction

Form[] Function QuickSortGoldValue(Form[] a, Int l, Int r)
	Int i
	Int j
	Form v
	Bool d
	If r > l
		v = a[r]
		i = l-1
		j=r
		d = false
		While !d
			i += 1
			While a[i].GetGoldValue() < v.GetGoldValue()
				i += 1
			EndWhile
			j -= 1
			While a[j].GetGoldValue() > v.GetGoldValue()
				j -= 1
			EndWhile
			If i >= j
				d = true
			Else
				Swap(a, i, j)
			EndIf
		EndWhile
		a = Swap(a, i, r)
		a = QuickSortGoldValue(a, l, i-1)
		a = QuickSortGoldValue(a, i+1, r)
	EndIf
	Return a
EndFunction

Form[] Function Swap(Form[] a, Int x, Int y)
	Form t = a[x]
	a[x] = a[y]
	a[y] = t
	Return a
EndFunction

Int Function RandomPayback()
	Int iPaybackMin = IntSetting("iPaybackMin:Assimilation") as Int
	Int iPaybackMax = IntSetting("iPaybackMax:Assimilation") as Int
	Return Utility.RandomInt(iPaybackMin, iPaybackMax)
EndFunction

HeadPart[] Function GetHeadParts(Actor a)
	Return a.GetLeveledActorBase().GetHeadParts()
EndFunction

Int Function RandomHeadPart(HeadPart[] akHeadParts)
	Return Utility.RandomInt(0, akHeadParts.Length - 1)
EndFunction

Int Function FindHeadPartList(HeadPart akHeadPart, HeadPart[] akHeadParts)
	Return akHeadParts.Find(akHeadPart)
EndFunction

Bool Function IsInHeadParts(HeadPart[] akHeadParts, HeadPart kHeadPart)
	If akHeadParts == None || akHeadParts.Length == 0
		Return false
	EndIf
	Return FindHeadPartList(kHeadPart, akHeadParts) >= 0
EndFunction

Bool Function ActorHasHeadPart(Actor akActor, HeadPart akHeadPart)
	Return IsInHeadParts(GetHeadParts(akActor), akHeadPart)
EndFunction

Int Function ActorHasHeadPartList(Actor a, HeadPart[] akHeadParts)
	HeadPart[] parts = GetHeadParts(a)
	Int i = 0
	While i < akHeadParts.Length
		If IsInHeadParts(parts, akHeadParts[i])
			Return i
		EndIf
		i += 1
	EndWhile
	Return -1
EndFunction

Bool Function ActorHasHeadPartType(Actor a, Int aiType)
	HeadPart[] parts = GetHeadParts(a)
	Int i = 0
	While i < parts.Length
		If parts[i].GetType() == aiType
			Return true
		EndIf
		i += 1
	EndWhile
	Return false	
EndFunction

Function RemoveAllHeadPartType(Actor a, Int aiType)
	HeadPart[] parts = GetHeadParts(a)
	DetailedDebug("Util: Actor:" + a + " has the following " + parts.Length + " HeadParts: " + parts)
	HeadPart[] removed = new HeadPart[0]
	Int i = 0
	While i < parts.Length
		If parts[i].GetType() == aiType
			a.ChangeHeadPart(parts[i], true, true)
			removed.Add(parts[i])
		EndIf
		i += 1
	EndWhile
	DetailedDebug("Util: Removed the following " + removed.Length + " Type:" + HeadPartTypeName(aiType) + "(" + aiType + ") HeadParts: " + removed)
	If removed.Length > 0
		a.QueueUpdate()
	EndIf
EndFunction

String Function HeadPartTypeName(Int aiType)
	If aiType < 0 || aiType > sHeadPartTypes.Length-1
		Return "Unknown"
	EndIf
	Return sHeadPartTypes[aiType]
EndFunction

Function RemoveAnyHeadPartList(Actor a, HeadPart[] akHeadParts, Bool bForce = false)
	HeadPart[] parts = GetHeadParts(a)
	DetailedDebug("Util: Actor:" + a + " has the following " + parts.Length + " HeadParts: " + parts)
	HeadPart[] removed = new HeadPart[0]
	Int i = 0
	While i < akHeadParts.Length
		HeadPart kHeadPart = akHeadParts[i]
		If bForce || FindHeadPartList(kHeadPart, parts) >= 0
			a.ChangeHeadPart(kHeadPart, true, true)
			removed.Add(kHeadPart)
		EndIf
		i += 1
	EndWhile
	DetailedDebug("Util: Removed the following " + removed.Length + " HeadParts: " + removed)
	If removed.Length > 0
		a.QueueUpdate()
	EndIf
EndFunction

Int Function RandomFaction()
	Return Utility.RandomInt(0, ASS_Enum.ENumFactions - 1)
EndFunction

Bool Function InvalidFaction(Int f, String sCaller = "")
	If ASS_Enum.InvalidFaction(f)
		Log("Util: ERROR: <" + sCaller + "> Invalid faction number: " + f)
		Return true
	EndIf
	Return false
EndFunction

Actor Function DeterminePartner(Actor[] kActors, Actor[] kActorExclusions)
	Int iTopRank = ASS_Enum.ENumFactions + 1 ; initialize to least rank
	Int iRank
	Int iFaction
	Actor kTopActor
	Actor kActor
	Int i = 0
	While i < kActors.Length
		kActor = kActors[i]
		If kActorExclusions.Find(kActor) < 0          ; the actor is not excluded like the Player
			iFaction = DetermineFaction(kActor)
			iRank = kFactionSettings[iFaction].pFactionRank
			If iRank < iTopRank
				iTopRank = iRank
				kTopActor = kActor
			EndIf
		EndIf
		i += 1
	EndWhile
	Return kTopActor
EndFunction

String Function GetFactionReactionString(Int aiReaction)
	If aiReaction < 0 || aiReaction > sFactionReactionTypes.Length-1
		Return "Unknown"
	EndIf
	Return sFactionReactionTypes[aiReaction]
EndFunction

Int Function DetermineFaction(Actor a)
	If a == None
		Return ASS_Enum.EFactionOther
	EndIf
	String s = a.GetDisplayName()
	ActorBase b = a.GetLeveledActorBase()
	Race r = b.GetRace()
	Class c = b.GetClass()
	Int f = DetermineFactionFromFactionRaceClass(a, r, c)

	; only for mods that do not properly setup actors like SKK Combat Stalkers
	If ASS_Deps.IsInCombatStalkersFaction(a)
		If Assimilation_RacesHuman.HasForm(r) || a.HasKeyword(AssimilationRaceHuman)
			f = DetermineHumanFactionFromDisplayName(s)
		ElseIf f == ASS_Enum.EFactionOther
			f = DetermineOtherFactionFromDisplayName(s)
		EndIf
	EndIf

	DetailedDebug("Util: Partner:" + a + " Race:" + r + " Class:" + c + " DisplayName:" + s + " Faction:" + f)
	Return f
EndFunction

Int Function DetermineHumanFaction(Actor a, Race r, Class c, Int d = -1)
	If a.IsInFaction(DN054AtomCatFaction) || a.HasKeyword(AssimilationFactionAtomCat)
		Return ASS_Enum.EFactionAtomCat
	ElseIf a.IsInFaction(DLC01RaiderFaction) || a.HasKeyword(AssimilationFactionRustDevil)
		Return ASS_Enum.EFactionRustDevil
	ElseIf a.IsInFaction(DLC03TrapperFaction) || a.HasKeyword(AssimilationFactionTrapper)
		Return ASS_Enum.EFactionTrapper
	ElseIf a.IsInFaction(DLC04GangOperatorsFaction) || a.HasKeyword(AssimilationFactionOperators)
		Return ASS_Enum.EFactionOperator
	ElseIf a.IsInFaction(DLC04GangPackFaction) || a.HasKeyword(AssimilationFactionPack)
		Return ASS_Enum.EFactionPack
	ElseIf a.IsInFaction(DLC04GangDisciplesFaction) || c == DLC04raiderClass || a.HasKeyword(AssimilationFactionDisciples)
		Return ASS_Enum.EFactionDisciple
	ElseIf a.IsInFaction(TheForgedFaction) || a.HasKeyword(AssimilationFactionForged)
		Return ASS_Enum.EFactionForged
	ElseIf a.IsInFaction(DLC04HubologistFaction) || a.HasKeyword(AssimilationFactionHubologist)
		Return ASS_Enum.EFactionHubologist
	ElseIf a.IsInFaction(ChildrenOfAtomFaction) || a.IsInFaction(DLC03ChildrenofAtomFaction) || a.IsInFaction(GlowingSeaChildrenFaction) || a.HasKeyword(AssimilationFactionChildrenOfAtom)
		Return ASS_Enum.EFactionChildrenOfAtom
	ElseIf a.IsInFaction(TriggermanFaction) || a.HasKeyword(AssimilationFactionTriggerman)
		Return ASS_Enum.EFactionTriggermen
	ElseIf a.IsInFaction(RailroadFaction) || a.HasKeyword(AssimilationFactionRailroad)
		Return ASS_Enum.EFactionRailroad
	ElseIf a.IsInFaction(BrotherhoodofSteelFaction) || a.HasKeyword(AssimilationFactionBrotherhoodOfSteel)
		Return ASS_Enum.EFactionBrotherhoodOfSteel
	ElseIf a.IsInFaction(InstituteFaction) || a.HasKeyword(AssimilationFactionInstitute)
		Return ASS_Enum.EFactionInstitute
	ElseIf a.IsInFaction(MinutemenFaction) || c == Minuteman || a.HasKeyword(AssimilationFactionMinutemen)
		Return ASS_Enum.EFactionMinutemen
	ElseIf a.IsInFaction(GunnerFaction) || a.HasKeyword(AssimilationFactionGunner)
		Return ASS_Enum.EFactionGunner
	ElseIf a.IsInFaction(RaiderFaction) || a.IsInFaction(RaiderEnemyFaction) || c == RaiderClass || a.HasKeyword(AssimilationFactionRaider)
		Return ASS_Enum.EFactionRaider
	ElseIf Assimilation_RacesGhoul.HasForm(r) || a.HasKeyword(AssimilationRaceGhoul)
		Return ASS_Enum.EFactionGhoul
	Else
		If d < 0
			Return ASS_Enum.EFactionHuman
		EndIf
		Return d
	EndIf
EndFunction

Int Function DetermineFactionFromFactionRaceClass(Actor a, Race r, Class c)
	If Assimilation_RacesHuman.HasForm(r) || a.HasKeyword(AssimilationRaceHuman)
		Return DetermineHumanFaction(a, r, c)
	ElseIf Assimilation_RacesFeralGhoul.HasForm(r) || c == FeralGhoulClass || a.HasKeyword(AssimilationRaceFeralGhoul)
		Return ASS_Enum.EFactionFeralGhoul
	ElseIf Assimilation_RacesMutant.HasForm(r) || c == SupermutantClass || a.HasKeyword(AssimilationRaceMutant)
		Return ASS_Enum.EFactionMutant
	ElseIf Assimilation_RacesSynth.HasForm(r) || c == CourserClass || a.HasKeyword(AssimilationRaceSynth)
		Return ASS_Enum.EFactionInstitute
	ElseIf Assimilation_RacesRobot.HasForm(r) || c == RobotClass || a.HasKeyword(AssimilationRaceRobot)
		Return DetermineHumanFaction(a, r, c, ASS_Enum.EFactionRobot)
	ElseIf Assimilation_RacesAnimal.HasForm(r) || a.HasKeyword(AssimilationRaceAnimal)
		Return ASS_Enum.EFactionAnimal
	ElseIf Assimilation_RacesAlien.HasForm(r) || a.HasKeyword(AssimilationRaceAlien)
		Return ASS_Enum.EFactionAlien
	ElseIf Assimilation_RacesBug.HasForm(r) || a.HasKeyword(AssimilationRaceBug)
		Return ASS_Enum.EFactionBug
	ElseIf Assimilation_RacesSea.HasForm(r) || a.HasKeyword(AssimilationRaceSea)
		Return ASS_Enum.EFactionSea
	Else
		Return ASS_Enum.EFactionOther
	EndIf
EndFunction

Int Function DetermineHumanFactionFromDisplayName(String s)
	If StringContains(s, "ATOM CAT") || StringContains(s, "Atom Cat") || StringContains(s, "atom cat")
		Return ASS_Enum.EFactionAtomCat
	ElseIf StringContains(s, "RUST DEVIL") || StringContains(s, "Rust Devil") || StringContains(s, "rust devil")
		Return ASS_Enum.EFactionRustDevil
	ElseIf StringContains(s, "TRAPPER") || StringContains(s, "Trapper") || StringContains(s, "trapper")
		Return ASS_Enum.EFactionTrapper
	ElseIf StringContains(s, "OPERATOR") || StringContains(s, "Operator") || StringContains(s, "operator")
		Return ASS_Enum.EFactionOperator
	ElseIf StringContains(s, "PACK") || StringContains(s, "Pack") || StringContains(s, "pack")
		Return ASS_Enum.EFactionPack
	ElseIf StringContains(s, "DISCIPLE") || StringContains(s, "Disciple") || StringContains(s, "disciple")
		Return ASS_Enum.EFactionDisciple
	ElseIf StringContains(s, "FORGED") || StringContains(s, "Forged") || StringContains(s, "forged")
		Return ASS_Enum.EFactionForged
	ElseIf StringContains(s, "HUBOLOGIST") || StringContains(s, "Hubologist") || StringContains(s, "hubologist")
		Return ASS_Enum.EFactionHubologist
	ElseIf StringContains(s, "CHILD OF ATOM") || StringContains(s, "Child of Atom") || StringContains(s, "Child Of Atom") || StringContains(s, "child of atom")
		Return ASS_Enum.EFactionChildrenOfAtom
	ElseIf StringContains(s, "TRIGGERMAN") || StringContains(s, "Triggerman") || StringContains(s, "triggerman")
		Return ASS_Enum.EFactionTriggermen
	ElseIf StringContains(s, "RAILROAD") || StringContains(s, "Railroad") || StringContains(s, "railroad")
		Return ASS_Enum.EFactionRailroad
	ElseIf StringContains(s, "BROTHERHOOD") || StringContains(s, "Brotherhood") || StringContains(s, "Brotherhood") || StringContains(s, "brotherhood")
		Return ASS_Enum.EFactionBrotherhoodOfSteel
	ElseIf StringContains(s, "INSTITUTE") || StringContains(s, "Institute") || StringContains(s, "institute")
		Return ASS_Enum.EFactionInstitute
	ElseIf StringContains(s, "MINUTEMAN") || StringContains(s, "Minuteman") || StringContains(s, "minuteman")
		Return ASS_Enum.EFactionMinutemen
	ElseIf StringContains(s, "GUNNER") || StringContains(s, "Gunner") || StringContains(s, "gunner")
		Return ASS_Enum.EFactionGunner
	ElseIf StringContains(s, "RAIDER") || StringContains(s, "Raider") || StringContains(s, "raider")
		Return ASS_Enum.EFactionRaider
	Else
		Return ASS_Enum.EFactionHuman
	EndIf
EndFunction

Int Function DetermineOtherFactionFromDisplayName(String s)
	If StringContains(s, "FERAL GHOUL") || StringContains(s, "Feral Ghoul") || StringContains(s, "feral ghoul")
		Return ASS_Enum.EFactionFeralGhoul
	ElseIf StringContains(s, "SUPER MUTANT") || StringContains(s, "Super Mutant") || StringContains(s, "super mutant")
		Return ASS_Enum.EFactionMutant
	ElseIf StringContains(s, "SYNTH") || StringContains(s, "Synth") || StringContains(s, "synth")
		Return ASS_Enum.EFactionSynth
	ElseIf StringContains(s, "EYEBOT") || StringContains(s, "Eyebot") || StringContains(s, "eyebot") || StringContains(s, "PROTECTRON") || StringContains(s, "Protectron") || StringContains(s, "protectron") || StringContains(s, "ASSAULTRON") || StringContains(s, "Assaultron") || StringContains(s, "assaultron")
		Return ASS_Enum.EFactionRobot
	Else
		Return ASS_Enum.EFactionOther
	EndIf
EndFunction

Bool Function IsBadWeather()
	Return Assimilation_BadWeatherList.HasForm(Weather.GetCurrentWeather())
EndFunction

Bool Function IsItemWeapon(Form f)
	If f as Weapon
		Return true
	EndIf
	Return false
EndFunction

Bool Function IsItemArmor(Form f)
	If f as Armor
		Return true
	EndIf
	Return false
EndFunction

Bool Function IsItemPotion(Form f)
	If f as Potion
		Return true
	EndIf
	Return false
EndFunction

Bool Function IsItemAmmo(Form f)
	If f as Ammo
		Return true
	EndIf
	Return false
EndFunction

Int Function GetSex(Actor a)
	Return a.GetLeveledActorBase().GetSex()
EndFunction

Bool Function IsMale(Actor a)
	Return GetSex(a) == 0
EndFunction

Bool Function isFemale(Actor a)
	Return GetSex(a) == 1
EndFunction

Int Function GetPlayerSex()
	Return GetSex(Game.GetPlayer())
EndFunction

Bool Function IsPlayerMale()
	Return GetPlayerSex() == 0
EndFunction

Bool Function IsPlayerFemale()
	Return GetPlayerSex() == 1
EndFunction

Function ChangeItems(Actor a, FormList source, FormList dest)
	Int i = 0
	If source != None
		Int sourceSize = source.GetSize()
		While i < source.GetSize()
			Armor kArmor = source.GetAt(i) as Armor
			If kArmor == None || a.GetItemCount(kArmor) == 0
				DetailedDebug("Util: Removing source item Index:" + i)
				source.RemoveAddedForm(kArmor)
			ElseIf (dest == None || dest.Find(kArmor) < 0) && a.IsEquipped(kArmor)
				DetailedDebug("Util: Unequipping source Item:" + kArmor.GetName())
				a.UnequipItem(kArmor, false, true)
			EndIf
			i += 1
		EndWhile
	EndIf
	If dest != None
		i = 0
		Int destSize = dest.GetSize()
		While i < dest.GetSize()
			Armor kArmor = dest.GetAt(i) as Armor
			If kArmor == None || a.GetItemCount(kArmor) == 0
				DetailedDebug("Util: Removing destination item Index:" + i)
				dest.RemoveAddedForm(kArmor)
			ElseIf !a.IsEquipped(kArmor)
				DetailedDebug("Util: Equipping source Item:" + kArmor.GetName())
				a.EquipItem(kArmor, false, true)
			EndIf
			i += 1
		EndWhile
	EndIf
EndFunction

Function SaveItems(Actor a, FormList akItems)
	Keyword[] protectedEquipmentKeywords = GetProtectedEquipmentKeywords()
	Form actorSkin = LL_FourPlay.GetActorBaseSkinForm(a)

	Int i = 0
	While i < iNumItemSlots
		Actor:WornItem wornItem = a.GetWornItem(i)
		If wornItem != None && wornItem.item != None && !SkipSlot(i)
			Armor kArmor = wornItem.item as Armor
			If kArmor != None && kArmor != PipBoy && (actorSkin == None || actorSkin != kArmor) && !akItems.HasForm(kArmor)
				int j = 0
				Bool isValid = true
				If protectedEquipmentKeywords != None
					While j < protectedEquipmentKeywords.Length && isValid
						If kArmor.HasKeyword(protectedEquipmentKeywords[j])
							isValid = false
						EndIf
						j += 1
					EndWhile
				EndIf
				If isValid
					akItems.AddForm(kArmor)
					DetailedDebug("Util: Save SlotIndex:" + i + " Item:" + kArmor.GetName())
				EndIf
			EndIf
		EndIf
		i += 1
	EndWhile
EndFunction

Function UnequipAllSlots(Actor a)
	Keyword[] protectedEquipmentKeywords = GetProtectedEquipmentKeywords()
	Form actorSkin = LL_FourPlay.GetActorBaseSkinForm(a)

	Int i = 0
	While i < iNumItemSlots
		Actor:WornItem wornItem = a.GetWornItem(i)
		If wornItem != None && wornItem.item != None && !SkipSlot(i)
			Armor kArmor = wornItem.item as Armor
			If kArmor != None && kArmor != PipBoy && (actorSkin == None || actorSkin != kArmor)
				int j = 0
				Bool isValid = true
				If protectedEquipmentKeywords != None
					While j < protectedEquipmentKeywords.Length && isValid
						If kArmor.HasKeyword(protectedEquipmentKeywords[j])
							isValid = false
						EndIf
						j += 1
					EndWhile
				EndIf
				If isValid
					a.UnequipItem(kArmor)
					DetailedDebug("Util: Unequip All SlotIndex:" + i + " Item:" + kArmor.GetName())
				EndIf
			EndIf
		EndIf
		i += 1
	EndWhile
EndFunction

Keyword[] Function GetProtectedEquipmentKeywords()
	If AAF_API != None
		Var AAFVar = AAF_API.GetProtectedEquipmentKeywords()
		If AAFVar
			Return Utility.VarToVarArray(AAFVar) as Keyword[]
		EndIf
	EndIf
	Return None
EndFunction

; skip 52 (scalp 22) 53 (decapataion 23) 59 (shield 29) 60 (pipboy 30) 61 (FX 31)
Bool Function SkipSlot(Int i)
	Return i == 22 || i == 23 || i == 29 || i == 30 || i == 31
EndFunction

Function SheathWeapon(Actor a)
	If a.IsWeaponDrawn() == True
		a.PlayIdle(RaiderSheath)
		Weapon equippedWeapon = a.GetEquippedWeapon()
		If equippedWeapon
			a.UnequipItem(equippedWeapon)
		EndIf
	EndIf
EndFunction

Function ReturnToPowerArmor(Actor a)
	ObjectReference pa = a.GetLinkedRef(LinkPowerArmor)
	If pa
		a.SwitchToPowerArmor(pa)
	EndIf
EndFunction

Function FacePlayer(Actor a)
	ActorFaceActor(a, Game.GetPlayer())  ; Actor face Player
EndFunction

Function FaceActor(Actor a)
	ActorFaceActor(Game.GetPlayer(), a)  ; Player face Actor
EndFunction

Function ActorFaceActor(Actor s, Actor t, Bool f = false)
	If s != None && t != None && s.Is3dLoaded() && t.Is3dLoaded()
		If f
			s.SetAngle(s.GetAngleX(), s.GetAngleY(), s.GetAngleZ() + s.GetHeadingAngle(t))
		Else
			s.TranslateTo(s.X + 0.000001, s.Y + 0.000001, s.Z + 0.000001, s.GetAngleX() + 0.000001, s.GetAngleY() + 0.000001, s.GetAngleZ() + s.GetHeadingAngle(t), 1.0)
		EndIf
	EndIf
EndFunction

Function MoveActorToActor(Actor s, Actor t, Int d)
	If s == None || t == None || d <= 0
		Return
	EndIf
	If t.GetDistance(s) > d
		s.MoveTo(t, d * Math.Sin(t.GetAngleZ()), d * Math.Cos(t.GetAngleZ()))
		s.MoveToNearestNavmeshLocation()
		ActorFaceActor(s, t)
	EndIf
	If s.Is3DLoaded()
		s.PlayIdle(InitializeMTGraphInstant)
	EndIf
EndFunction

Function ConditionalActorKeyword(Bool cond, Actor a, Keyword k, Bool rm = false)
	If cond
		ActorKeyword(a, k, rm)
	EndIf
EndFunction

Function ActorKeyword(Actor a, Keyword k, Bool rm = false)
	String s = " Keyword:" + k + " on Actor:" + a
	If a == None
		Debug("Util: No actor for" + s)
		Return
	EndIf
	If rm
		If a.HasKeyword(k)
			a.RemoveKeyword(k)
		Else
			DetailedDebug("Util: No need to remove" + s)
			Return
		EndIf
	Else
		If !a.HasKeyword(k)
			a.AddKeyword(k)
		Else
			DetailedDebug("Util: No need to add" + s)
			Return
		EndIf
	EndIf
	If a.HasKeyword(k)
		If rm
			Debug("Util: Failed to Remove" + s)
		Else
			Debug("Util: Added" + s)
		EndIf
	Else
		If rm
			Debug("Util: Removed" + s)
		Else
			Debug("Util: Failed to Add" + s)
		EndIf
	EndIf
EndFunction

Function EvaluateActorPackage(Actor a)
	If a != None
		a.EvaluatePackage(true)
	EndIf
EndFunction

Function StopCombat(Actor a = None, Bool abStopPlayer = true)
	Weapon w
	If a
		a.StopCombat()
		a.StopCombatAlarm()
		a.SetAlert(false)
		w = a.GetEquippedWeapon()
		If w
			a.UnequipItem(w)
		EndIf
	EndIf
	If abStopPlayer
		Actor p = Game.GetPlayer()
		p.StopCombat()
		p.StopCombatAlarm()
		p.SetAlert(false)
		w = p.GetEquippedWeapon()
		If w
			p.UnequipItem(w)
		EndIf
	EndIf
EndFunction