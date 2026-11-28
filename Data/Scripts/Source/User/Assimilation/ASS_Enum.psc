Scriptname Assimilation:ASS_Enum extends Quest

Group EnumFaction
	Int Property EFactionOther = 0 AutoReadOnly
		{Some other faction not identified}
	Int Property EFactionRaider = 1 AutoReadOnly
		{Raider faction}
	Int Property EFactionGunner = 2 AutoReadOnly
		{Gunner faction}
	Int Property EFactionChildrenOfAtom = 3 AutoReadOnly
		{The Children of Atom faction}
	Int Property EFactionTriggermen = 4 AutoReadOnly
		{Triggermen faction}
	Int Property EFactionForged = 5 AutoReadOnly
		{The Forged faction}
	Int Property EFactionRailroad = 6 AutoReadOnly
		{The Railroad faction}
	Int Property EFactionBrotherhoodOfSteel = 7 AutoReadOnly
		{The Brotherhood of Steel faction}
	Int Property EFactionInstitute = 8 AutoReadOnly
		{The Institute faction}
	Int Property EFactionMinutemen = 9 AutoReadOnly
		{The Minutemen faction}
	Int Property EFactionHuman = 10 AutoReadOnly
		{Other Humans faction}
	Int Property EFactionGhoul = 11 AutoReadOnly
		{Non-feral Ghouls faction}
	Int Property EFactionFeralGhoul = 12 AutoReadOnly
		{Feral Ghouls faction}
	Int Property EFactionMutant = 13 AutoReadOnly
		{Super-Mutants faction}
	Int Property EFactionSynth = 14 AutoReadOnly
		{Gen1/Gen2 Synths faction}
	Int Property EFactionRobot = 15 AutoReadOnly
		{Robots faction}
	Int Property EFactionAnimal = 16 AutoReadOnly
		{Animals faction}
	Int Property EFactionAlien = 17 AutoReadOnly
		{Aliens faction}
	Int Property EFactionBug = 18 AutoReadOnly
		{Bugs faction}
	Int Property EFactionSea = 19 AutoReadOnly
		{Sea Creatures faction}
	Int Property EFactionRustDevil = 20 AutoReadOnly
		{Rust Devils faction}
	Int Property EFactionTrapper = 21 AutoReadOnly
		{Trappers faction}
	Int Property EFactionOperator = 22 AutoReadOnly
		{The Operators faction}
	Int Property EFactionPack = 23 AutoReadOnly
		{The Pack faction}
	Int Property EFactionDisciple = 24 AutoReadOnly
		{The Disciples faction}
	Int Property EFactionHubologist = 25 AutoReadOnly
		{The Hubologists faction}
	Int Property EFactionAtomCat = 26 AutoReadOnly
		{The Atom Cats faction}
EndGroup

Group EnumSex
	Int Property ESexMale = 0 AutoReadOnly
		{For Males}
	Int Property ESexFemale = 1 AutoReadOnly
		{For Females}
	Int Property ESexBoth = 2 AutoReadOnly
		{For Both Sexes}
EndGroup

Group EnumArea
	Int Property EAreaNone = 0 AutoReadOnly
		{No area is affected}
	Int Property EAreaHair = 1 AutoReadOnly
		{Hair is affected}
	Int Property EAreaApparel = 2 AutoReadOnly
		{Apparel is affected}
	Int Property EAreaBody = 3 AutoReadOnly
		{Body is affected}
	Int Property EAreaSkin = 4 AutoReadOnly
		{Skin is affected}
	Int Property EAreaFaction = 5 AutoReadOnly
		{Player is assimilated into faction}
	Int Property EAreaFEV = 6 AutoReadOnly
		{Player is affected by FEV}
EndGroup

Group EnumHairArea
	Int Property EAreaHairNone = 0 AutoReadOnly
		{No hair area is affected}
	Int Property EAreaHairHead = 1 AutoReadOnly
		{Player head hair is affected}
	Int Property EAreaHairFacial = 2 AutoReadOnly
		{Player facial hair is affected}
	Int Property EAreaHairPubic = 3 AutoReadOnly
		{Player pubic hair is affected}
	Int Property EAreaHairLocked = 4 AutoReadOnly
		{Player hair is locked to a faction}
	Int Property EAreaHairLockedRads = 5 AutoReadOnly
		{Player is locked to radiation hairstyles}
EndGroup

Group EnumDifficulty
	Int Property EDifficultyNormal = 0 AutoReadOnly
		{Normal difficulty}
	Int Property EDifficultyHard = 1 AutoReadOnly
		{Hard difficulty}
EndGroup

Group EnumConstantLimits
	Int Property ENumFactions = 27 AutoReadOnly
		{The number of different factions supported in EnumFaction}
	Int Property ENumHairArea = 6 AutoReadOnly
		{The number of different hair areas supported in EnumHairArea}
	Int Property ENumSex = 3 AutoReadOnly
		{The number of different sex types}
	Int Property ENumDifficulty = 2 AutoReadOnly
		{The number of different difficulty levels}
EndGroup

Group EnumConstantNames
	String[] Property kFactionNames Auto Const Mandatory
	String[] Property kHairAreaNames Auto Const Mandatory
	String[] Property kSexNames Auto Const Mandatory
	String[] Property kDifficultyNames Auto Const Mandatory
EndGroup

Group EnumStates
	Bool[] Property bAssimilationFaction Auto Const Mandatory
EndGroup

; ========================================

Bool Function IsHairAreaLocked(Int aiArea)
	Return aiArea == EAreaHairLocked
EndFunction

Bool Function IsLocked(Int aiArea)
	Return aiArea == EAreaHairLocked
EndFunction

Bool Function IsHairAreaLockedRads(Int aiArea)
	Return aiArea == EAreaHairLockedRads
EndFunction

Bool Function IsLockedRads(Int aiArea)
	Return aiArea == EAreaHairLockedRads
EndFunction

Bool Function IsHairAreaHead(Int aiArea)
	Return aiArea == EAreaHairHead
EndFunction

Bool Function IsHead(Int aiArea)
	Return aiArea == EAreaHairHead
EndFunction

Bool Function IsHairAreaBeard(Int aiArea)
	Return aiArea == EAreaHairFacial
EndFunction

Bool Function IsBeard(Int aiArea)
	Return aiArea == EAreaHairFacial
EndFunction

Bool Function IsHairAreaPubic(Int aiArea)
	Return aiArea == EAreaHairPubic
EndFunction

Bool Function IsPubic(Int aiArea)
	Return aiArea == EAreaHairPubic
EndFunction

Bool Function InvalidHairArea(Int aiArea)
	Return aiArea < 0 || aiArea > ENumHairArea-1
EndFunction

String Function N(Int aiArea)
	Return GetHairAreaName(aiArea)
EndFunction

String Function GetHairAreaName(Int aiArea)
	If InvalidHairArea(aiArea)
		Return "Unknown"
	EndIf
	Return kHairAreaNames[aiArea]
EndFunction

Bool Function InvalidFaction(Int aiFaction)
	Return aiFaction < 0 || aiFaction > ENumFactions-1
EndFunction

String[] Function GetFactionNames()
	Return kFactionNames
EndFunction

String Function FN(Int aiFaction)
	Return GetFactionName(aiFaction)
EndFunction

Bool Function IsAssimilationFaction(Int aiFaction)
	If InvalidFaction(aiFaction)
		Return False
	EndIf
	Return bAssimilationFaction[aiFaction]
EndFunction

String Function GetFactionName(Int aiFaction)
	If InvalidFaction(aiFaction)
		Return "Unknown"
	EndIf
	Return kFactionNames[aiFaction]
EndFunction

Bool Function InvalidSex(Int aiSex)
	Return aiSex < 0 || aiSex > ENumSex-1
EndFunction

String Function GetSexName(Int aiSex)
	If InvalidSex(aiSex)
		Return "Unknown"
	EndIf
	Return kSexNames[aiSex]
EndFunction

Bool Function InvalidDifficulty(Int aiDifficulty)
	Return aiDifficulty < 0 || aiDifficulty > ENumDifficulty-1
EndFunction

String Function GetDifficultyName(Int aiDifficulty)
	If InvalidDifficulty(aiDifficulty)
		Return "Unknown"
	EndIf
	Return kDifficultyNames[aiDifficulty]
EndFunction
