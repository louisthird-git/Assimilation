Scriptname Assimilation:ASS_Apparel extends Quest
	{Apparel change script}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enumerations script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Messages script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Dependencies script}
	Assimilation:ASS_Player Property ASS_Player Auto Const Mandatory
		{Player script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	Sound Property FXMeleePunchMedium Auto Const Mandatory
		{Medium Punch Sound}
EndGroup

Group ModAssets
	Quest Property AssimilationBehaviorQuest Auto Const Mandatory
		{Behavior Quest}
	ActorValue Property AssimilationHelmetToggle Auto Mandatory
		{if your last used helmet is equipped when combat starts and removed when it ends}
	ActorValue Property AssimilationGasMaskToggle Auto Mandatory
		{if your last used gas mask is equipped when bad weather starts and removed when it ends}
	FormList Property Assimilation_GasMaskList Auto Mandatory
		{This form list indicates the armor items that are gas masks}
	Int Property WeatherCheckIntervalMin Auto Const Mandatory
		{the minimum interval to check for bad weather allowed}
	Int Property WeatherCheckIntervalMax Auto Const Mandatory
		{the maximum interval to check for bad weather allowed}
	Float Property PickTimerDelay Auto Const Mandatory
		{the amount of time to delay before picking again}
EndGroup

Struct ApparelInfo
	String pName
		{apparel name}
	Int pFormId
		{DECIMAL form id}
	String pFilename
		{plugin filename with the form id}
	Int pSex
		{0=male, 1=female, 2=both}
	Bool pDamage
		{armor gives player damage like dismemberment}
	Armor pArmor
		{cached armor item}
EndStruct

Group ApparelGroup
	ApparelInfo[] Property kApparel Auto Const Mandatory
	Armor[] Property kArmors Auto Mandatory
	Int[] Property kPicks Auto Mandatory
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

Bool bMatching = false
Int iPickTimerId = 1

Armor kLastEquippedArmor = None
Int iLastEquippedArmorTimerId = 123456789

Int iWeatherCheckTimerId = 987654321
Int iLastWeatherBad = -1  ; -1=unknown, 0=good, 1=bad

; Apparel settings
Bool bWeatherNotifications = true
Int iWeatherCheckInterval = 5
Bool bEnableGearSwap = false
Bool bEnable = true
Bool bAreaNotifications = true
Int iFactionAffected = 0
Int iApparelLock = 0

; ========================================

Function ReadSettings()
	bEnable = ASS_Util.BoolSetting("bEnable:General")
	bAreaNotifications = ASS_Util.BoolSetting("bAreaNotifications:General")
	iApparelLock = ASS_Util.IntSetting("iApparelLock:Areas")
	bEnableGearSwap = ASS_Util.BoolSetting("bEnableGearSwap:Areas")
	iFactionAffected = ASS_Util.IntSetting("iFactionAffected:Areas")
	bWeatherNotifications = ASS_Util.BoolSetting("bWeatherNotifications:General")
	iWeatherCheckInterval = ASS_Util.BoundedIntSetting("iWeatherCheckInterval:Areas", WeatherCheckIntervalMin, WeatherCheckIntervalMax)

	iLastWeatherBad = -1
	StartOrCancelWeatherCheckTimer()
EndFunction

Function SettingChange(String id)
	If id == "bEnable:General" || id == "bAreaNotifications:General" || id == "iApparelLock:Areas" || id == "bEnableGearSwap:Areas" || id == "iFactionAffected:Areas" || id == "bWeatherNotifications:General" || id == "iWeatherCheckInterval:Areas"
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
	If kMatches == None || kMatches.Length != kApparel.Length
		kMatches = new Int[kApparel.Length]
		Int i = 0
		While i < kApparel.Length
			kMatches[i] = -1
			i += 1
		EndWhile
	EndIf

	If kArmors == None  || kArmors.Length != kApparel.Length
		kArmors = new Armor[kApparel.Length]
		Int i = 0
		While i < kApparel.Length
			kArmors[i] = None
			kMatches[i] = -1
			i += 1
		EndWhile
	EndIf
EndFunction

Function InitPicks(Bool abForce = false)
	Int f = 0
	While f < kPicks.Length
		If kPicks[f] < 0 || abForce
			Int n = MatchArmors(f, kArmors)
			kPicks[f] = PickRandomArmor(n, true)
			ASS_Util.DetailedDebug("Apparel: Cached Matches:" + n + " Armor:" + kPicks[f] + " for Faction:" + ASS_Enum.GetFactionName(f) + "(" + f + ")")
		EndIf
		f += 1
	EndWhile
	ASS_Util.Debug("Apparel: Cached Picks:" + kPicks)
EndFunction

; ======================================== EVENTS

Event OnQuestInit()
	ReadSettings()
EndEvent

Event OnTimer(int aiTimerID)
	If aiTimerID == iPickTimerId
		InitPicks()
	ElseIf aiTimerID == iLastEquippedArmorTimerId
		kLastEquippedArmor = None
		UnregisterForRemoteEvent(PlayerRef, "OnItemUnequipped")
		ASS_API.SAU()
	ElseIf aiTimerID == iWeatherCheckTimerId
		ToggleGasMask(PlayerRef)
		StartWeatherCheckTimer()
	EndIf
EndEvent

Bool Function ConflictingApparel(Actor akActor)
	Return ASS_Deps.IsWearingRealHandcuffs(akActor) || ASS_Deps.IsWearingDeviousDevicesOnBody(akActor) || ASS_Deps.IsCombatStripped() || ASS_Deps.IsBoundInPublic() || ASS_Player.IsUsingToggleSkipFurniture() || ASS_Deps.IsBusyPlayerAN76()
EndFunction

Event Actor.OnItemUnequipped(Actor akSender, Form akBaseObject, ObjectReference akReference)
	If kLastEquippedArmor != None && kLastEquippedArmor == akBaseObject && PlayerRef.GetItemCount(kLastEquippedArmor) > 0 && !ConflictingApparel(akSender)
		If EquipArmor(kLastEquippedArmor)
			If iApparelLock > 0
				StartLastEquippedArmorTimer()
			Else
				ASS_Util.Debug("Apparel: Re-equipped unequipped apparel " + kLastEquippedArmor.GetName())
			EndIf
		EndIf
	EndIf
EndEvent

; ======================================== TIMERS

Bool Function IsLocked()
	Return kLastEquippedArmor != None
EndFunction

Function StartLastEquippedArmorTimer(Armor akArmor = None)
	If iApparelLock > 0
		If akArmor != None
			ASS_Util.Debug("Apparel: Locking to Apparel:" + akArmor.GetName() + " for " + iApparelLock + " seconds")
			kLastEquippedArmor = akArmor
			RegisterForRemoteEvent(PlayerRef, "OnItemUnequipped")
		Else
			ASS_Util.Debug("Apparel: Re-locking to last equipped apparel for " + iApparelLock + " seconds")
		EndIf
		StartTimer(iApparelLock, iLastEquippedArmorTimerId)
	EndIf
EndFunction

Function StartOrCancelWeatherCheckTimer()
	If bEnable && bEnableGearSwap
		StartWeatherCheckTimer()
	Else
		CancelWeatherCheckTimer()
	EndIf
EndFunction

Function StartWeatherCheckTimer()
	ASS_Util.DetailedDebug("Apparel: Next weather check in " + iWeatherCheckInterval + " seconds")
	StartTimer(iWeatherCheckInterval, iWeatherCheckTimerId)
EndFunction

Function CancelWeatherCheckTimer()
	ASS_Util.DetailedDebug("Apparel: Cancelling weather check")
	CancelTimer(iWeatherCheckTimerId)
EndFunction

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

Function AffectFaction(Int aiFaction, Actor akActor)
	If ASS_Util.InvalidFaction(aiFaction, "Apparel.AffectFaction")
		Return
	EndIf

	If IsLocked()
		ASS_Util.DetailedDebug("Apparel: Affect skipped as still locked")
		Return
	EndIf

	If akActor != None && akActor.IsDead()
		ASS_Util.DetailedDebug("Apparel: Skip affect as actor is dead")
		Return
	EndIf

	If ASS_Faction.Assimilated()
		Int aiAssimilatedFaction = ASS_Faction.GetAssimilatedFactionEnum()
		If iFactionAffected == 1 && aiAssimilatedFaction >= 0
			aiFaction = aiAssimilatedFaction
		EndIf
	EndIf

	Int i = kPicks[aiFaction]
	String s = "Cache:" + i
	If i < 0
		Int n = MatchArmors(aiFaction, kArmors)
		i = PickRandomArmor(n, false)
	EndIf
	If i >= 0
		ApparelInfo h = ApplyArmor(kApparel[i])
		If h != None
			ASS_Util.Log("Apparel: Changed Armor " + s + " Pick:" + i + " Name:" + h.pName + " for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")")

			kPicks[aiFaction] = -1
			StartTimer(PickTimerDelay, iPickTimerId)

			ASS_API.SAC(aiFaction, akActor, h.pArmor)

			If h.pDamage
				FXMeleePunchMedium.PlayAndWait(PlayerRef)
			EndIf

			If bAreaNotifications
				ASS_Message.Show(45)
			EndIf
		EndIf
	Else
		ASS_Util.UnequipAllSlots(PlayerRef)
		ASS_Util.Log("Apparel: Unequipped All Faction:" + aiFaction)

		ASS_API.SAC(aiFaction, akActor, None)

		If bAreaNotifications
			ASS_Message.Show(172)
		EndIf
	EndIf
EndFunction

ApparelInfo Function ApplyArmor(ApparelInfo h)
	If h.pArmor == None
		h.pArmor = Game.GetFormFromFile(h.pFormId, h.pFilename) as Armor
	EndIf
	If !ActorHasArmor(PlayerRef, h.pArmor)
		If h.pArmor == None
			Return None
		EndIf
		PlayerRef.AddItem(h.pArmor, 1, true)
	EndIf
	If h.pArmor == None
		Return None
	EndIf
	If !PlayerRef.IsEquipped(h.pArmor) && EquipArmor(h.pArmor)
		Return h
	EndIf
	Return None
EndFunction

; starts with seeing if the player has the apparel and otherwise picks a random apparel
Int Function PickRandomArmor(Int n, Bool p)
	If n == 0
		Return -1
	EndIf

	Int i = -1
	If !p
		i = ActorHasArmorMatchList(PlayerRef, kMatches, n)
	EndIf
	If i < 0
		i = Utility.RandomInt(0, n-1)
		ASS_Util.DetailedDebug("Apparel: Picked Randomly Match:" + i + " Apparel Pos:" + kMatches[i])
	Else
		ASS_Util.DetailedDebug("Apparel: Picked Existing Match:" + i + " Apparel Pos:" + kMatches[i])
	EndIf

	Return kMatches[i]
EndFunction

Int Function MatchArmors(Int aiFaction, Armor[] akArmors, Bool abDamage = false)
	If ASS_Util.InvalidFaction(aiFaction, "MatchArmors")
		Return 0
	EndIf

	If bMatching
		ASS_Util.Debug("Apparel: Skip match as already matching")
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

	ASS_Util.Debug("Apparel: Matching against " + kIndex.Length + " items for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")" + " Sex:" + ASS_Enum.GetSexName(iSex) + "(" + iSex + ") Damage:" + abDamage)

	Int i = 0
	Int n = 0
	While i < kIndex.Length
		ApparelInfo h = kApparel[kIndex[i]]

		Bool bInstalled = ASS_Deps.IsInstalled(h.pFilename)
		String sMatch = "No Match"
		If bInstalled && (h.pSex == ASS_Enum.ESexBoth || h.pSex == iSex) && (!abDamage || h.pDamage)
			If h.pArmor == None
				h.pArmor = Game.GetFormFromFile(h.pFormId, h.pFilename) as Armor
			EndIf
			If h.pArmor != None
				akArmors[n] = h.pArmor
				kMatches[n] = kIndex[i]
				n += 1
				sMatch = "MATCH"
			Else
				ASS_Util.Log("Apparel: ERROR: Form not found. Pos:" + i + " Sex:" + h.pSex + " Installed:" + bInstalled + " Damage:" + h.pDamage + " File:" + h.pFilename + " Form:" + h.pFormId)
			EndIf
		EndIf
		ASS_Util.DetailedDebug("Apparel: " + sMatch + " for Pos:" + i + " Sex:" + h.pSex + " Installed:" + bInstalled + " Damage:" + h.pDamage)
		i += 1
	EndWhile

	ASS_Util.Debug("Apparel: Found " + n + " matches completed in " + (Utility.GetCurrentRealTime() - fTimeStart) + " seconds.")

	bMatching = false
	
	Return n
EndFunction

Bool Function IsFactionArmorEquipped(Int aiFaction)    ; only ASS_Gift uses this
	Int n = MatchArmors(aiFaction, kArmors)
	If n == 0
		Return false
	EndIf
	Armor kArmor = ActorHasArmorList(PlayerRef, kArmors, n)
	Return kArmor != None && PlayerRef.IsEquipped(kArmor)
EndFunction

Bool Function IsFactionArmor(Int aiFaction, Armor akArmor)   ; only ASS_Theft uses this
	Int n = MatchArmors(aiFaction, kArmors)
	If n == 0
		Return false
	EndIf
	Return IsInArmors(kArmors, akArmor, n)
EndFunction

Bool Function EquipArmor(Armor akArmor)
	If ASS_Deps.IsWearingDeviousDevicesOnBody(PlayerRef)   ; wearing DD boots, chastity belt/bra, gloves, harness, or suit
		ASS_Util.DetailedDebug("Apparel: Skip equipping " + akArmor.GetName() + " on body due to equipped Devious Devices")
		Return false
	EndIf
	PlayerRef.EquipItem(akArmor, false, true)
	Return true
EndFunction

Armor Function RandomArmor(Armor[] akArmors, Int n)
	Return akArmors[Utility.RandomInt(0, n-1)] as Armor
EndFunction

Int Function ActorHasArmorMatchList(Actor akActor, Int[] akMatches, Int n)
	If akActor == None || akMatches == None || akMatches.Length == 0 || n == 0
		Return -1
	EndIf
	Int i = 0
	While i < n
		If ActorHasArmor(akActor, kApparel[akMatches[i]].pArmor)
			Return i
		EndIf
		i += 1
	EndWhile
	Return -1
EndFunction

Armor Function ActorHasArmorList(Actor akActor, Armor[] akArmors, Int n)
	If akActor == None || akArmors == None || akArmors.Length == 0 || n == 0
		Return None
	EndIf
	Int i = 0
	While i < n
		If ActorHasArmor(akActor, akArmors[i])
			Return akArmors[i]
		EndIf
		i += 1
	EndWhile
	Return None
EndFunction

Armor Function ActorHasArmorFormList(Actor akActor, FormList akArmors)
	If akActor == None || akArmors == None
		Return None
	EndIf
	Int i = 0
	While i < akArmors.GetSize()
		Armor kArmor = akArmors.GetAt(i) as Armor
		If ActorHasArmor(akActor, kArmor)
			Return kArmor
		EndIf
		i += 1
	EndWhile
	Return None
EndFunction

Bool Function IsInArmors(Armor[] akArmorList, Armor akArmor, Int aiArmorCount)
	If akArmor == None || akArmorList == None || akArmorList.Length == 0 || aiArmorCount == 0
		Return false
	EndIf
	Int i = 0
	While i < aiArmorCount
		If akArmorList[i] == akArmor
			Return true
		EndIf
		i += 1
	EndWhile
	Return false
EndFunction

Bool Function ActorHasArmor(Actor akActor, Armor akArmor)
	If akActor == None || akArmor == None
		Return false
	EndIf
	Return akActor.GetItemCount(akArmor) != 0
EndFunction

Bool Function IsEquipped(Actor akActor, FormList akList)
	If akActor == None || akList == None
		Return false
	EndIf
	Int i = 0
	While i < akList.GetSize()
		If akActor.IsEquipped(akList.GetAt(i))
			Return true
		EndIf
		i += 1
	EndWhile
	Return false
EndFunction

Bool Function IsGasMaskNeeded(Actor akActor)
	Return akActor != None && !akActor.IsInInterior() && ASS_Util.IsBadWeather()
EndFunction

; ======================================== TOGGLE

Bool Function SkipHelmetToggle(Actor akSender)   ; used by ASS_Player script
	Bool bDisabled = akSender.GetValue(AssimilationHelmetToggle) == 0.0
	Bool bPowerArmor = akSender.IsInPowerArmor()
	Bool bBadWeather =  ASS_Util.IsBadWeather()
	Bool bGoodWeatherOnly = ASS_Util.BoolSetting("bGoodWeatherOnly:Areas")
	Bool bBusy = ASS_Deps.IsActorBusy(akSender)
	Bool bDDEquipped = ASS_Deps.IsWearingDeviousDevices(akSender)
	Bool bBehavior = AssimilationBehaviorQuest.IsRunning()
	If !bEnable || !bEnableGearSwap || bDisabled || bPowerArmor || (bBadWeather && bGoodWeatherOnly) || bBusy || bDDEquipped || bBehavior
		ASS_Util.DetailedDebug("Apparel: Skipping combat gear toggle. Enable:" + bEnable + " EnableGearSwap:" + bEnableGearSwap + " Disabled:" + bDisabled + " PowerArmor:" + bPowerArmor + " BadWeather:" + bBadWeather + " GoodWeatherOnly:" + bGoodWeatherOnly + " Busy:" + bBusy + " DDEquipped:" + bDDEquipped + " Behavior:" + bBehavior)
		Return true
	EndIf
	Return false
EndFunction

Bool Function SkipGasMaskToggle(Actor akSender)
	Bool bDisabled = akSender.GetValue(AssimilationGasMaskToggle) == 0.0
	Bool bPowerArmor = akSender.IsInPowerArmor()
	Bool bBusy = ASS_Deps.IsActorBusy(akSender)
	Bool bDDEquipped = ASS_Deps.IsWearingDeviousDevices(akSender)
	Bool bBehavior = AssimilationBehaviorQuest.IsRunning()
	If !bEnable || !bEnableGearSwap || bDisabled || bPowerArmor || bBusy || bDDEquipped || bBehavior
		ASS_Util.DetailedDebug("Apparel: Skipping bad weather gear toggle. Enable:" + bEnable + " EnableGearSwap:" + bEnableGearSwap + " Disabled:" + bDisabled + " PowerArmor:" + bPowerArmor + " Busy:" + bBusy + " DDEquipped:" + bDDEquipped + " Behavior:" + bBehavior)
		Return true
	EndIf
	Return false
EndFunction

Function ToggleGasMask(Actor akSender)
	If akSender == None || SkipGasMaskToggle(akSender)
		Return
	EndIf
	Bool bInInterior = akSender.IsInInterior()
	Bool bBadWeather = ASS_Util.IsBadWeather()
	ASS_Util.DetailedDebug(GetName() + ": WeatherNotifications:" + bWeatherNotifications + " BadWeather:" + bBadWeather + " InInterior:" + bInInterior + " LastWeatherBad:" + iLastWeatherBad)
	If bWeatherNotifications
		BadWeatherMessage(bBadWeather, bInInterior)
	EndIf
	Bool bGasMaskEquipped = IsEquipped(akSender, Assimilation_GasMaskList)
	If (!bBadWeather || bInInterior) && bGasMaskEquipped
		ASS_Util.Debug("Apparel: GasMaskEquipped:" + bGasMaskEquipped + " Removing bad weather gear due to leaving bad weather")
		ASS_Player.RemoveGasMask()
	ElseIf bBadWeather && !bInInterior && !bGasMaskEquipped
		ASS_Util.Debug("Apparel: GasMaskEquipped:" + bGasMaskEquipped + " Equipping bad weather gear due to entering bad weather")
		ASS_Player.EquipGasMask()
	EndIf
EndFunction

Function ShowBadWeatherMessage(Actor akActor, Bool abForce = false)
	BadWeatherMessage(ASS_Util.IsBadWeather(), akActor.IsInInterior(), abForce)
EndFunction	
	
Function BadWeatherMessage(Bool abBadWeather, Bool abInInterior, Bool abForce = false)
	If abBadWeather
		If iLastWeatherBad == 0
			If abInInterior
				ASS_Message.Show(132)
			Else
				ASS_Message.Show(133)
			EndIf
		ElseIf iLastWeatherBad == -1 || abForce
			If abInInterior
				ASS_Message.Show(136)
			Else
				ASS_Message.Show(137)
			EndIf
		EndIf
		iLastWeatherBad = 1
	Else
		If iLastWeatherBad == 1
			If abInInterior
				ASS_Message.Show(134)
			Else
				ASS_Message.Show(135)
			EndIf
		ElseIf iLastWeatherBad == -1 || abForce
			If abInInterior
				ASS_Message.Show(138)
			Else
				ASS_Message.Show(139)
			EndIf
		EndIf
		iLastWeatherBad = 0
	EndIf
EndFunction