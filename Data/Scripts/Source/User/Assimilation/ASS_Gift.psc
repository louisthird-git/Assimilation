Scriptname Assimilation:ASS_Gift extends Quest
	{Give a gift to the player while assimilated}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Dependencies script}
	Assimilation:ASS_Apparel Property ASS_Apparel Auto Const Mandatory
		{Apparel script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
	Assimilation:ASS_Greeting Property ASS_Greeting Auto Const Mandatory
		{Greeting script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	MiscObject Property Soap Auto Const Mandatory
		{Soap}
	Potion Property RadAway Auto Const Mandatory
		{Rad-away}
	Potion Property Stimpak Auto Const Mandatory
		{Stimpak}
	MiscObject Property Caps001 Auto Const Mandatory
		{Bottlecap}
	MiscObject Property BobbyPin Auto Const Mandatory
		{BobbyPin}
	ActorValue Property Rads Auto Const Mandatory
		{Player radiation level}
	ActorValue Property Health Auto Const Mandatory
		{Player health level}
	Perk Property Scrapper01 Auto Const Mandatory
		{Scrapper Perk Level 1}
EndGroup

Group ModAssets
	FormList Property Assimilation_GasMaskList Auto Const Mandatory
		{Gas Masks}
	FormList Property Assimilation_AidGiftList Auto Const Mandatory
		{Medical Aid}
	FormList Property Assimilation_FoodGiftList Auto Const Mandatory
		{Food}
	FormList Property Assimilation_DrinkGiftList Auto Const Mandatory
		{Drinks}
	FormList Property Assimilation_DefaultGiftList Auto Const Mandatory
		{Default Gifts}
	FormList Property Assimilation_DDKeyList Auto Const Mandatory
		{Devious Device Keys}
	FormList Property Assimilation_GiftKeywords Auto Const Mandatory
		{List of gift keywords}

	ReferenceAlias Property Giftor Auto Const Mandatory
		{The actor giving a gift to the player}

	Keyword Property AssimilationGift Auto Const Mandatory
		{The keyword for assimilation gifts}
	Keyword Property AssimilationGiftorCombat Auto Const Mandatory
		{The combat actor giving a gift to the player}
	Keyword Property AssimilationGiftorHelp Auto Const Mandatory
		{The helped actor giving a gift to the player}
	Keyword Property AssimilationGiftorSex Auto Const Mandatory
		{The sex actor giving a gift to the player}
	Keyword Property AssimilationGiftorInitial Auto Const Mandatory
		{The actor giving an initial gift to the player}
	Keyword Property AssimilationGiftorTalk Auto Const Mandatory
		{The talk actor giving a gift to the player}

	ActorValue Property AssimilationInfoGiftAidAV Auto Const Mandatory
		{the number of times an actor has given or the total times the player has received an aid gift}
	ActorValue Property AssimilationInfoGiftDrinkAV Auto Const Mandatory
		{the number of times an actor has given or the total times the player has received an drink gift}
	ActorValue Property AssimilationInfoGiftFoodAV Auto Const Mandatory
		{the number of times an actor has given or the total times the player has received an food gift}
	ActorValue Property AssimilationInfoGiftMiscAV Auto Const Mandatory
		{the number of times an actor has given or the total times the player has received an misc gift}

	Int Property StartingStage Auto Const Mandatory
		{the quest starting stage}
EndGroup

Bool bGifting = false
Actor kSavedGiftor

; ======================================== REFERENCES

Bool Function IsGifting()
	Return IsRunning() && bGifting
EndFunction

Actor Function GetSavedGiftor()
	Return kSavedGiftor
EndFunction

Actor Function SetSavedGiftor(Actor akActor)
	kSavedGiftor = akActor
	Return akActor
EndFunction

Actor Function GetGiftor()
	Actor kActor = Giftor.GetActorRef()
	If kActor == None
		kActor = GetSavedGiftor()
	EndIf
	Return kActor
EndFunction

Actor Function SetGiftor(Actor akActor)
	If akActor
		SetSavedGiftor(akActor)
		Giftor.ForceRefTo(akActor)
		akActor.EvaluatePackage(true)
	EndIf
	Return akActor
EndFunction

Function EvaluateActorRef()
	Actor kActor = GetGiftor()
	If kActor
		kActor.EvaluatePackage(true)
	EndIf
EndFunction
		
Function ClearActorRef()
	Giftor.Clear()
	SetSavedGiftor(None)
EndFunction

Actor Function GetActorRef()
	Return GetGiftor()
EndFunction

Actor Function SetActorRef(Actor akActor)
	Return SetGiftor(akActor)
EndFunction

Bool Function SkipKeyword(Keyword akKeyword, Keyword[] akSkipped = None)
	Return akSkipped != None && akSkipped.Find(akKeyword) >= 0
EndFunction

Function RemoveKeywords(Actor akActor = None, Keyword[] akSkipped = None)
	If akActor == None
		akActor = GetGiftor()
	EndIf
	ASS_Util.Debug(GetName() + ": Removing keywords")
	Int i = 0
	While i < Assimilation_GiftKeywords.GetSize()
		Keyword k = Assimilation_GiftKeywords.GetAt(i) as Keyword
		ASS_Util.ConditionalActorKeyword(!SkipKeyword(k, akSkipped), akActor, k, true)
		i += 1
	EndWhile
EndFunction

; ======================================== EVENTS

Function TimeoutCheck()
	If GetStage() == StartingStage
		Stop()
	EndIf
EndFunction

Event Assimilation:ASS_Greeting.OnForceGreetTimeout(Assimilation:ASS_Greeting akSender, Var[] akArgs)
	TimeoutCheck()
EndEvent

Event OnQuestInit()
	ASS_Util.DetailedDebug(GetName() + ": Init")
	RegisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
EndEvent

Event OnQuestShutdown()
	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
	UnregisterForCustomEvent(ASS_Greeting, "OnForceGreetTimeout")
	RemoveKeywords()
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

; ======================================== GIFT

Function GiveGift()
	Actor kActor = GetGiftor()
	If kActor == None
		ASS_Util.Debug(GetName() + ": Faction gift skipped as Actor is none")
		Return
	EndIf

	bGifting = true

	ASS_API.SGB(kActor)

	FormList kGiftList = GetGiftList(kActor)

	Bool bInitial = false
	If kActor.HasKeyword(AssimilationGiftorInitial)
		ASS_Util.Debug(GetName() + ": Initial gift")
		bInitial = true
	Else
		ASS_Util.Debug(GetName() + ": Repeat gift")
	EndIf

	Float fChance = ASS_Faction.GetAssimilatedRepPercent() * 100.0
	ASS_Util.Debug(GetName() + ": Assimilated Reputation Percent Chance:" + fChance)

	BadWeatherGearGift(kActor, fChance, bInitial)
	HealthGift(kActor, fChance, bInitial)

	; adjust for faction rep
	Int iGiftCount = GetGiftCount()
	Int iIndex = 0
	While iIndex < iGiftCount
		If kActor.IsDead()
			Return
		EndIf
		Int iType = Utility.RandomInt(1, 4)
		If iType == 1
			AidGift(kActor, false, 1)
		ElseIf iType == 2
			FoodGift(kActor, false, 1)
		ElseIf iType == 3
			DrinkGift(kActor, false, 1)
		ElseIf iType == 4
			MiscGift(kActor, false, 1, kGiftList)
		EndIf
		iIndex += 1
	EndWhile

	ASS_API.SGE(kActor)

	bGifting = false
EndFunction

FormList Function GetGiftList(Actor kActor = None)
	FormList kGiftList = None
	If kActor != None
		If kActor.IsDead()
			ASS_Util.Debug(GetName() + ": Faction gift skipped as Actor is dead")
			Return None
		Else
			Int iFaction = ASS_Util.DetermineFaction(kActor)
			If ASS_Util.InvalidFaction(iFaction, "Gift")
				ASS_Util.Debug(GetName() + ": Faction gift skipped as invalid faction")
			Else
				kGiftList = ASS_Faction.GetFactionGifts(iFaction)
			EndIf
		EndIf
	EndIf
	If kGiftList == None
		kGiftList = Assimilation_DefaultGiftList
	EndIf
	If ASS_Deps.IsAdvancedNeeds76Available()
		If kGiftList.Find(ASS_Deps.Flashy_Weapon_Hatchet) < 0
			kGiftList.AddForm(ASS_Deps.Flashy_Weapon_Hatchet)
		EndIf
		If kActor != None && kActor.HasPerk(Scrapper01)
			If kGiftList.Find(ASS_Deps.Flashy_Weapon_Wrench) < 0
				kGiftList.AddForm(ASS_Deps.Flashy_Weapon_Wrench)
			EndIf
		EndIf
	EndIf
	Return kGiftList
EndFunction

Int Function MiscGift(Actor akActor = None, Bool abCharge = true, Int aiCount = 1, FormList akList = None)
	ASS_Util.DetailedDebug(GetName() + ": Start misc gift Charge:" + abCharge + " Count:" + aiCount)
	Bool bSavedGifting = bGifting
	bGifting = true
	Int iCount = 0
	If akActor != None && !akActor.IsDead()
		If akList == None
			akList = GetGiftList(akActor)
		EndIf
		If akList != None
			Form kKey = None
			If Assimilation_DDKeyList != None
				kKey = Assimilation_DDKeyList.GetAt(Utility.RandomInt(0, Assimilation_DDKeyList.GetSize() - 1))
			EndIf
			If kKey != None && akList.Find(kKey) < 0
				akList.AddForm(kKey)
			EndIf
			akActor.ModValue(AssimilationInfoGiftMiscAV, 1)
			PlayerRef.ModValue(AssimilationInfoGiftMiscAV, 1)
			iCount = RandomGift(akActor, akList, abCharge, aiCount)
		EndIf
	EndIf
	bGifting = bSavedGifting
	ASS_Util.DetailedDebug(GetName() + ": Finish misc gift Count:" + iCount)
	Return iCount
EndFunction

Int Function FoodGift(Actor akActor = None, Bool abCharge = true, Int aiCount =1)
	ASS_Util.DetailedDebug(GetName() + ": Start food gift Charge:" + abCharge + " Count:" + aiCount)
	Bool bSavedGifting = bGifting
	bGifting = true
	Int iCount = 0
	If akActor != None && !akActor.IsDead()
		akActor.ModValue(AssimilationInfoGiftFoodAV, 1)
		PlayerRef.ModValue(AssimilationInfoGiftFoodAV, 1)
		iCount = RandomGift(akActor, Assimilation_FoodGiftList, abCharge, aiCount)
	EndIf
	bGifting = bSavedGifting
	ASS_Util.DetailedDebug(GetName() + ": Finish food gift Count:" + iCount)
	Return iCount
EndFunction

Int Function DrinkGift(Actor akActor = None, Bool abCharge = true, Int aiCount = 1)
	ASS_Util.DetailedDebug(GetName() + ": Start drink gift Charge:" + abCharge + " Count:" + aiCount)
	Bool bSavedGifting = bGifting
	bGifting = true
	Int iCount = 0
	If akActor != None && !akActor.IsDead()
		akActor.ModValue(AssimilationInfoGiftDrinkAV, 1)
		PlayerRef.ModValue(AssimilationInfoGiftDrinkAV, 1)
		iCount = RandomGift(akActor, Assimilation_DrinkGiftList, abCharge, aiCount)
	EndIf
	bGifting = bSavedGifting
	ASS_Util.DetailedDebug(GetName() + ": Finish drink gift Count:" + iCount)
	Return iCount
EndFunction

Int Function AidGift(Actor akActor = None, Bool abCharge = true, Int aiCount = 1)
	ASS_Util.DetailedDebug(GetName() + ": Start aid gift Charge:" + abCharge + " Count:" + aiCount)
	Bool bSavedGifting = bGifting
	bGifting = true
	Int iCount = 0
	If akActor != None && !akActor.IsDead()
		akActor.ModValue(AssimilationInfoGiftAidAV, 1)
		PlayerRef.ModValue(AssimilationInfoGiftAidAV, 1)
		iCount = RandomGift(akActor, Assimilation_AidGiftList, abCharge, aiCount)
	EndIf
	bGifting = bSavedGifting
	ASS_Util.DetailedDebug(GetName() + ": Finish aid gift Count:" + iCount)
	Return iCount
EndFunction

Int Function RandomGift(Actor akActor, FormList akGiftList, Bool abCharge = true, Int aiCount = 1)
	bGifting = true
	Int iCapsNeeded = 0
	If akGiftList != None && aiCount > 0
		Int iIndex = 0
		While iIndex < aiCount
			If akActor != None && akActor.IsDead()
				Return iCapsNeeded
			EndIf
			Int iAmount
			Form kForm = ASS_Util.RandomForm(akGiftList)
			If kForm == Caps001
				iAmount = GetRandomAmount("iCapsMin:Gift", "iCapsMax:Gift")
			ElseIf kForm == BobbyPin
				iAmount = GetRandomAmount("iBobbyPinMin:Gift", "iBobbyPinMax:Gift")
			ElseIf ASS_Util.IsItemAmmo(kForm)
				iAmount = GetRandomAmount("iAmmoMin:Gift", "iAmmoMax:Gift")
			ElseIf ASS_Util.IsItemWeapon(kForm) && PlayerRef.GetEquippedWeapon() != None
				iAmount = 0
			Else
				iAmount = 1
			EndIf

			; adjust for faction rep
			iAmount = ASS_Faction.GetAssimilatedRepAmount(iAmount)
			If iAmount > 0
				If abCharge
					iCapsNeeded += Charge(kForm, iAmount)
				EndIf
				GiftItem(akActor, kForm, iAmount)
			EndIf

			iIndex += 1
		EndWhile
	EndIf
	If abCharge
		bGifting = false
	EndIf
	Return iCapsNeeded
EndFunction

Function BadWeatherGearGift(Actor akActor, Float afChance, Bool abForce = false)
	If (ASS_Deps.IsGasMasksOfTheWastelandAvailable() || ASS_Deps.IsAdvancedNeeds2GasmasksAvailable() || ASS_Deps.IsAdvancedNeeds76Available()) && (abForce || ASS_Util.IsBadWeather() || ASS_Util.PercentPasses(afChance))
		ASS_Util.Debug(GetName() + ": Gasmask & Filter gift given")
		FormList kGasMasksList
		If PlayerRef.IsChild() && ASS_Deps.IsGasMasksOfTheWastelandAvailable()
			kGasMasksList = ASS_Deps.GasMask_List_Children
		Else
			kGasMasksList =  Assimilation_GasMaskList
		EndIf
		Bool bAdded = false
		If PlayerRef.GetItemCount(kGasMasksList) == 0
			Armor kGasMask = ASS_Util.RandomForm(kGasMasksList) as Armor
			GiftItem(akActor, kGasMask)
			If ASS_Util.IsBadWeather()
				PlayerRef.EquipItem(kGasMask)
			EndIf
			bAdded = true
		EndIf
		If ASS_Deps.IsGasMasksOfTheWastelandAvailable() && PlayerRef.GetItemCount(ASS_Deps.GasMask_GearFilter) == 0
			Int iFilterCount = GetRandomGiftCount()
			iFilterCount = ASS_Faction.GetAssimilatedRepAmount(iFilterCount)
			GiftItem(akActor, ASS_Deps.GasMask_GearFilter, iFilterCount + 1)
			If ASS_Util.IsBadWeather()
				PlayerRef.EquipItem(ASS_Deps.GasMask_GearFilter)
			EndIf
			bAdded = true
		EndIf
		If bAdded
			ASS_Message.Show(113)
		EndIf
	Else
		ASS_Util.Debug(GetName() + ": No Gasmask & Filter gift")
	EndIf
EndFunction

Function HealthGift(Actor akActor, Float afChance, Bool abForce = false)
	If ASS_Deps.IsGetDirtyAvailable() && PlayerRef.GetItemCount(Soap) == 0 && (abForce || ASS_Util.PercentPasses(afChance))
		ASS_Util.Debug(GetName() + ": Soap gift given")
		GiftItem(akActor, Soap)
		ASS_Message.Show(112)
	Else
		ASS_Util.Debug(GetName() + ": No Soap gift")
	EndIf

	If ASS_Deps.IsAgonyAvailable()
		If PlayerRef.GetItemCount(ASS_Deps.MK_SurgeryKit) == 0 && PlayerRef.GetItemCount(ASS_Deps.MK_FirstAidKit) == 0 && (abForce || ASS_Util.PercentPasses(afChance))
			ASS_Util.Debug(GetName() + ": Surgery Kit gift given")
			GiftItem(akActor, ASS_Deps.MK_SurgeryKit)
			ASS_Message.Show(129)
		Else
			ASS_Util.Debug(GetName() + ": No Surgery Kit gift")
		EndIf
	EndIf

	Float fRads = PlayerRef.GetValue(Rads)
	ASS_Util.Debug(GetName() + ": Player Rads:" + fRads)
	If PlayerRef.GetItemCount(RadAway) == 0 && fRads > 0.0 && (abForce || ASS_Util.PercentPasses(afChance))
		ASS_Util.Debug(GetName() + ": RadAway gift given")
		GiftPotion(akActor, RadAway)
		ASS_Message.Show(106)
	Else
		ASS_Util.Debug(GetName() + ": No RadAway gift")
	EndIf

	Float fHealth = PlayerRef.GetValue(Health)
	Float fBase = PlayerRef.GetBaseValue(Health)
	ASS_Util.Debug(GetName() + ": Player Health:" + fHealth + " Base:" + fBase)
	If PlayerRef.GetItemCount(Stimpak) == 0 && fHealth < fBase && (abForce || ASS_Util.PercentPasses(afChance))
		ASS_Util.Debug(GetName() + ": Stimpak gift given")
		GiftPotion(akActor, Stimpak)
		ASS_Message.Show(107)
	Else
		ASS_Util.Debug(GetName() + ": No Stimpak gift")
	EndIf
EndFunction

; ======================================== UTILITY

Int Function Charge(Form akForm, Int aiAmount)
	; the item value
	Int iValue = Math.Max(0, akForm.GetGoldValue()) as Int

	; calc total cost
	Int iCost = Math.Max(0, iValue * aiAmount) as Int

	; reputation percentage
	Float fRepPercent = ASS_Faction.GetAssimilatedRepPercent()

	; discount for assimilation
	iCost = Math.Max(0, iCost - (iCost * (fRepPercent / 100))) as Int

	; player caps
	Int iCaps = PlayerRef.GetItemCount(Caps001)

	; remove caps
	Int iRemove = Math.Min(iCost, iCaps) as Int
	If iRemove > 0
		Game.RemovePlayerCaps(iRemove)
	EndIf

	; calc owed
	Int iOwed = 0
	If iCost > iCaps
		iOwed = iCost - iCaps
	EndIf

	ASS_Util.Debug(GetName() + ": Charge Item:" + akForm + " Value:" + iValue + " Amount:" + aiAmount + " RepPercent:" + fRepPercent + " GiftCost:" + iCost + " PlayerCaps:" + iCaps + " CapsRemoved:" + iRemove + " CapsOwed:" + iOwed)
	Return iOwed
EndFunction

Int Function GetGiftCount()
	; pick a random number of different gifts
	Int c = GetRandomGiftCount()

	If ASS_Faction.Assimilated()
		; adjust for faction reputation
		c = Math.Max(1, ASS_Faction.GetAssimilatedRepAmount(c)) as Int

		; add up to twice as many gifts based on rep if wearing an outfit like your faction
		If ASS_Apparel.IsFactionArmorEquipped(ASS_Faction.GetAssimilatedFactionEnum())
			ASS_Message.Show(3)

			; adjust for faction reputation
			c += Math.Max(1, ASS_Faction.GetAssimilatedRepAmount(GetRandomGiftCount())) as Int
		Else
			ASS_Message.Show(2)
		EndIf
	EndIf

	Return c
EndFunction

Int Function GetRandomGiftCount()
	Return GetRandomAmount("iMin:Gift", "iMax:Gift")
EndFunction

Int Function GetRandomAmount(String asMinSetting, String asMaxSetting)
	Return Math.Max(1, Utility.RandomInt(ASS_Util.IntSetting(asMinSetting), ASS_Util.IntSetting(asMaxSetting))) as Int
EndFunction

Function GiftItem(Actor akActor, Form akForm, Int aiAmount = 1)
	If aiAmount <= 0
		Return
	EndIf
	If akForm == Caps001
		ASS_Util.Debug(GetName() + ": Gifted " + aiAmount + " caps")
		Game.GivePlayerCaps(aiAmount)
	Else
		If akActor != None && akActor.IsDead()
			Return
		EndIf
		ASS_Util.Debug(GetName() + ": Gifted " + aiAmount + " " + akForm.GetName())
		ObjectReference kGift = PlayerRef.PlaceAtMe(akForm, aiAmount, false, true, true)
		If kGift != None && kGift.IsBoundGameObjectAvailable()
			kGift.AddKeyword(AssimilationGift)
			PlayerRef.AddItem(kGift)
		EndIf
	EndIf
EndFunction

Function GiftPotion(Actor akActor, Potion akPotion)
	If akActor != None && akActor.IsDead()
		Return
	EndIf
	PlayerRef.AddItem(akPotion)
EndFunction