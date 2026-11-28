Scriptname Assimilation:ASS_Relocate extends Quest

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Messages script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group GameAssets
	ObjectReference Property RedRocketMapMarkerHeadingRef Auto Const Mandatory
		{Red Rocket Location}
	ObjectReference Property CodsworthTalkMarker Auto Const Mandatory
		{Sanctuary Location}
	ObjectReference Property DiamondCityWorldLocationMarkerREF Auto Const Mandatory
		{Diamond City Location}
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	Idle Property IdleStop Auto Const Mandatory
		{Stop idles idle}
EndGroup

Struct LocationInfo
	String pName
		{name of the location}
	String pFile
		{relocate to a form contained within this plugin filename}
	Int pForm
		{relocate to this form in the plugin}
	ObjectReference pRef
		{the cached reference}
EndStruct

Group LocationsGroup
	LocationInfo[] Property LocationDatabase Auto Const Mandatory
	Int[] Property kMatches Auto Mandatory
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

Function RelocatePlayer(Faction akFaction, Int aiFaction)
	If IsNewLocationNeeded(akFaction)
		ASS_Message.Show(182)
		LocationInfo info = PickNewLocation(aiFaction)
		If info != None && info.pRef != None
			Location from = PlayerRef.GetCurrentLocation()
			Location loc = info.pRef.GetCurrentLocation()
			If loc != None
				loc.Reset()
			EndIf
			Utility.Wait(0.5)
			ASS_Util.Log(GetName() + ": Relocating player to " + info.pName + " Location:" + loc + " for Faction:" + akFaction + "(" + aiFaction + ")")
			RelocateByReference(PlayerRef, info.pRef)
			ASS_API.SLC(aiFaction, info.pRef, from, loc)
			ASS_Message.Show(51)
		Else
			ASS_Util.Log(GetName() + ": Remaining in location as no new location picked")
		EndIf
	EndIf
EndFunction

Function RelocateToDiamondCity(Actor akActor)
	RelocateByReference(akActor, DiamondCityWorldLocationMarkerREF)
EndFunction

Function RelocateToRedRocket(Actor akActor)
	RelocateByReference(akActor, RedRocketMapMarkerHeadingRef)
EndFunction

Function RelocateToSanctuary(Actor akActor)
	RelocateByReference(akActor, CodsworthTalkMarker)
EndFunction

Function RelocateByReference(Actor akActor, ObjectReference akReference)
	akActor.MoveTo(akReference)
	Utility.Wait(0.5)
	akActor.PlayIdle(IdleStop)
	Force3rdPerson(akActor)
EndFunction

Function RelocateByName(Actor akActor, String asName)
	LocationInfo info = GetLocationInfoByName(asName)
	If info != None
		If info.pRef == None && Game.IsPluginInstalled(info.pFile)
			info.pRef = Game.GetFormFromFile(info.pForm, info.pFile) as ObjectReference
		EndIf
		If info.pRef != None
			RelocateByReference(akActor, info.pRef)
		EndIf
	EndIf
EndFunction

LocationInfo Function GetLocationInfoByName(String asName)
	Int i = 0
	While i < LocationDatabase.Length
		If LocationDatabase[i].pName == asName
			Return LocationDatabase[i]
		EndIf
		i += 1
	EndWhile
	Return None
EndFunction

LocationInfo Function PickNewLocation(Int aiFaction)
	Int[] kIndex = GetIndex(aiFaction)
	ASS_Util.Debug(GetName() + ": Pick new location from " + kIndex.Length + " Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")" + " locations")
	Int i = 0
	Int n = 0
	Int iNoPlugin = 0
	Int iNoForm = 0
	Int iNoLocation = 0

	While i < kIndex.Length
		LocationInfo info = LocationDatabase[kIndex[i]]
		If Game.IsPluginInstalled(info.pFile)
			If info.pRef == None
				info.pRef = Game.GetFormFromFile(info.pForm, info.pFile) as ObjectReference
			EndIf
			If info.pRef != None
				Location kNewLoc = info.pRef.GetCurrentLocation()
				If kNewLoc != None
					LocationDatabase[kIndex[i]].pRef = info.pRef
					kMatches[n] = i
					n += 1
				Else
					iNoLocation += 1
					ASS_Util.DetailedDebug(GetName() + ": WARNING: Location Form Not Found. Index:" + i + " Form:" + info.pForm + " File:" + info.pFile + " Name:" + info.pName)
				EndIf
			Else
				iNoForm += 1
				ASS_Util.DetailedDebug(GetName() + ": WARNING: Location Ref Not Found. Index:" + i + " Form:" + info.pForm + " File:" + info.pFile + " Name:" + info.pName)
			EndIf
		Else
			iNoPlugin += 1
			ASS_Util.DetailedDebug(GetName() + ": WARNING: Location Plugin Not Found. Index:" + i + " Form:" + info.pForm + " File:" + info.pFile + " Name:" + info.pName)
		EndIf
		i += 1
	EndWhile

	If n == 0
		ASS_Util.Debug(GetName() + ": Relocate No Matches:" + n + " NoPlugin:" + iNoPlugin + " NoForm:" + iNoForm + " NoLocation:" + iNoLocation)
		Return None
	EndIf

	Int iLocation = kIndex[kMatches[Utility.RandomInt(0, n-1)]]
	ASS_Util.Debug(GetName() + ": Relocate Location:" + iLocation + " Matches:" + n + " NoPlugin:" + iNoPlugin + " NoForm:" + iNoForm + " NoLocation:" + iNoLocation)
	Return LocationDatabase[iLocation]
EndFunction

Bool Function IsNewLocationNeeded(Faction akFaction)
	If ASS_Util.BoolSetting("bRelocateAlways:Assimilation")
		ASS_Util.Debug(GetName() + ": Relocating from Zone forced by user setting.")
		Return true
	EndIf
	If ASS_Util.IntSetting("iRelocateChance:Assimilation") == 0
		ASS_Util.Debug(GetName() + ": Remaining in Zone as relocate chance setting is not set.")
		Return false
	EndIf
	Location kLocation = PlayerRef.GetCurrentLocation()
	If kLocation == None
		ASS_Util.Debug(GetName() + ": Relocating from Location as the current location is invalid.")
		Return true
	EndIf
	EncounterZone kEncounterZone = kLocation.GetEncounterZone()
	If kEncounterZone == None
		ASS_Util.Debug(GetName() + ": Relocating from Zone as the current location does not have an Encounter Zone.")
		Return true
	EndIf
	Actor[] kActors = kEncounterZone.GetActors(None, None)
	If kActors == None
		kActors = new Actor[0]
		Return true
	EndIf
	Int iCountFaction = 0
	Int iCountOther = 0
	Int iIndex = 0
	While iIndex < kActors.Length
		Actor kActor = kActors[iIndex]
		If kActor.GetFactionRank(akFaction) < 0
			iCountOther += 1
		Else
			iCountFaction += 1
		EndIf
		iIndex += 1
	EndWhile
	If iCountFaction <= iCountOther
		If ASS_Util.ChancePasses("iRelocateChance:Assimilation")
			ASS_Util.Debug(GetName() + ": Relocating from Zone as non-faction greater than faction. Faction:" + iCountFaction + " Non-Faction:" + iCountOther)
			Return true
		Else
			ASS_Util.Debug(GetName() + ": Remaining in Zone as relocate chance setting failed. Faction:" + iCountFaction + " Non-Faction:" + iCountOther)
			Return false
		EndIf
	Else
		ASS_Util.Debug(GetName() + ": Remaining in Zone as faction is greater than non-faction. Faction:" + iCountFaction + " Non-Faction:" + iCountOther)
		Return false
	EndIf
EndFunction

Function Force3rdPerson(Actor akActor)
	If akActor == Game.GetPlayer() && Game.GetCameraState() == 0
		Game.ForceThirdPerson()
		Utility.Wait(0.5)
	EndIf
EndFunction