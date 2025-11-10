Scriptname Assimilation:ASS_Theft extends Quest Conditional
	{Quest to steal the player gear}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
	Assimilation:ASS_Apparel Property ASS_Apparel Auto Const Mandatory
		{Apparel script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	Sound Property DRScWoodCrateOpen Auto Const Mandatory
		{Crate open sound when player gear container created}
EndGroup

Group ModAssets
	GlobalVariable Property AssimilationTheftUnlocked Auto Const Mandatory
		{if player gear container is unlocked}
	Float Property LockedValue Auto Const Mandatory
		{the value for the global variable where the player gear is locked}
	Float Property UnlockedValue Auto Const Mandatory
		{the value for the global variable where the player gear it is unlocked}

	ReferenceAlias Property PlayerGearRef Auto Const Mandatory
		{player gear container}
	Keyword Property AssimilationGift Auto Const Mandatory
		{assimilation gift}
	FormList Property Assimilation_TheftSkipList Auto Const Mandatory
		{the list of items skipped during theft}

	Container Property AssimilationWoodBarrel Auto Const Mandatory
		{player gear stored in wood barrel container}
	Int Property ChestDistanceX Auto Const Mandatory
		{the distance out that is used for X placement of chest}
	Int Property ChestDistanceY Auto Const Mandatory
		{the distance out that is used for Y placement of chest}
	Int Property LockLevel Auto Const Mandatory
		{the level for the lock, should be 255}

	Int Property StartingStage Auto Const Mandatory
		{the quest starting stage}
	Int Property TheftStage Auto Const Mandatory
		{the stage where the player gear is stolden}
	Int Property LockedStage Auto Const Mandatory
		{the stage where the player gear is locked}
	Int Property UnlockedStage Auto Const Mandatory
		{the stage after the player gear is unlocked}

	Bool Property bStealing Auto Conditional
		{true if in the process of stealing}
EndGroup

Bool Function IsStealing()
	Return IsRunning() && bStealing
EndFunction

; ======================================== EVENTS

Event OnQuestInit()
	If PlayerRef.IsDead() || !ASS_Faction.Assimilated()
		SetStage(UnlockedStage)
		Return
	EndIf

	ObjectReference kContainer = PlayerRef.PlaceAtMe(AssimilationWoodBarrel, 1, true, true, true)
	If kContainer == None
		SetStage(UnlockedStage)
		Return
	EndIf

	Int iFaction = ASS_Faction.GetAssimilatedFactionEnum()

	kContainer.MoveTo(PlayerRef, ChestDistanceX, ChestDistanceY, 0, true)
	kContainer.MoveToNearestNavmeshLocation()
	PlayerGearRef.ForceRefTo(kContainer)
	kContainer.SetLockLevel(LockLevel)

	StealInitial(iFaction)
EndEvent

Event OnQuestShutdown()
EndEvent

; ======================================== UTILITY

ObjectReference Function GetContainer()
	Return PlayerGearRef.GetReference()
EndFunction

Function StealInitial(Int aiFaction)
	bStealing = true

	ASS_API.SITB(aiFaction, GetContainer())

	ASS_Util.DetailedDebug(GetName() + ": Starting initial Theft for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")")

	ASS_Faction.IncThefts(aiFaction)

	LockStolenGear()

	Steal(aiFaction)

	SetStage(TheftStage)

	ASS_API.SITE(aiFaction, GetContainer())

	bStealing = false
EndFunction

Function StealRepeat(Int aiFaction, Bool abInitial = false)
	bStealing = true

	ASS_API.SRTB(aiFaction, GetContainer())

	ASS_Util.DetailedDebug(GetName() + ": Starting repeat Theft for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ")")

	ASS_Faction.IncTheftRepeats(aiFaction)

	If abInitial
		SetObjectiveDisplayed(0, true, true)
		LockStolenGear()
	EndIf

	Steal(aiFaction)

	If abInitial
		SetObjectiveDisplayed(10, true, true)
	EndIf

	ASS_API.SRTE(aiFaction, GetContainer())

	bStealing = false
EndFunction

Function Steal(Int aiFaction)
	MoveActorGearToContainer(aiFaction, PlayerRef, GetContainer())
	Float fPercent =  ASS_Util.IntSetting("iTheftCapsPercentAssimilation:Theft") as Float
	StealCapsPercent(PlayerRef, fPercent)
EndFunction

Function StealCapsPercent(Actor akActor, Float afPercent)
	If akActor == None	|| !ASS_Util.BoolSetting("bTheftCaps:Theft") || afPercent <= 0.0
		ASS_Util.DetailedDebug(GetName() + ": No Caps stolen from Actor:" + akActor)
		Return
	EndIf

	StealCaps(akActor, Math.Floor(akActor.GetItemCount(Game.GetCaps()) * (afPercent / 100.0)))
EndFunction

Function StealCapsRange(Actor akActor, Int aiMin, Int aiMax)
	If akActor == None	|| !ASS_Util.BoolSetting("bTheftCaps:Theft") || aiMin < 0 || aiMax < 0 || aiMax < aiMin
		ASS_Util.DetailedDebug(GetName() + ": No Caps stolen from Actor:" + akActor)
		Return
	EndIf

	StealCaps(akActor, Utility.RandomInt(aiMin, aiMax))
EndFunction

Function StealCaps(Actor akActor, Int aiAmount)
	If akActor == None	|| !ASS_Util.BoolSetting("bTheftCaps:Theft") || aiAmount <= 0
		ASS_Util.DetailedDebug(GetName() + ": No Caps stolen from Actor:" + akActor)
		Return
	EndIf

	Int iCaps = akActor.GetItemCount(Game.GetCaps())

	ASS_Util.DetailedDebug(GetName() + ": Steal Actor:" + akActor + " Caps:" + iCaps + " Amount:" + aiAmount)
	If iCaps <= 0 || aiAmount <= 0
		ASS_Util.DetailedDebug(GetName() + ": None of the " + iCaps + " Caps were stolen from Actor:" + akActor)
	ElseIf iCaps <= aiAmount
		ASS_Message.Show(161)
		Game.RemovePlayerCaps(iCaps)
		ASS_API.STC(iCaps, akActor)
		ASS_Util.DetailedDebug(GetName() + ": All of the " + iCaps + " Caps were stolen from Actor:" + akActor)
	Else
		ASS_Message.Show(160, aiAmount)
		Game.RemovePlayerCaps(aiAmount)
		ASS_API.STC(aiAmount, akActor)
		ASS_Util.DetailedDebug(GetName() + ": " + aiAmount + " of the " + iCaps + " Caps were stolen from Actor:" + akActor)
	EndIf
EndFunction

Bool Function IsUnlocked()
	Return AssimilationTheftUnlocked.GetValue() == UnlockedValue
EndFunction

Function LockStolenGear()
	String s = GetName() + ": PlayerGearRef is "
	ObjectReference kContainer = GetContainer()
	If kContainer == None
		ASS_Util.Debug(s + "None")
		Return
	Else
		ASS_Util.Debug(s + kContainer)
	EndIf

	If !kContainer.IsEnabled()
		kContainer.Enable(true)
		DRScWoodCrateOpen.PlayAndWait(kContainer)
	EndIf

	AssimilationTheftUnlocked.SetValue(LockedValue)

	If !kContainer.IsLocked()
		kContainer.Lock()
		ASS_Util.Debug(s + "now locked")
	Else
		ASS_Util.Debug(s + "already locked")
	EndIf
EndFunction

Function UnlockStolenGear(Actor akActor)
	String s = GetName() + ": PlayerGearRef is "
	ObjectReference kContainer = GetContainer()
	If kContainer == None
		ASS_Util.Debug(s + "None")
		Return
	Else
		ASS_Util.Debug(s + kContainer)
	EndIf

	If !kContainer.IsEnabled()
		kContainer.Enable(true)
	EndIf

	AssimilationTheftUnlocked.SetValue(UnlockedValue)

	If kContainer.IsLocked()
		ASS_Util.Debug(s + "now unlocked")
	Else
		ASS_Util.Debug(s + "already unlocked")
	EndIf

	If GetStage() != LockedStage
		SetStage(LockedStage)
	EndIf

	SetActive()

	ASS_API.SFTB(ASS_Faction.GetAssimilatedFactionEnum(), kContainer, akActor)
EndFunction

Function MovePlayerGearFromContainer()
	MoveActorGearFromContainer(PlayerRef)
EndFunction

Function MoveActorGearFromContainer(Actor akActor)
	ObjectReference kContainer = GetContainer()
	If kContainer != None && !kContainer.IsLocked()
		kContainer.RemoveAllItems(akActor)
		Utility.Wait(1.0)
		kContainer.Disable(true)
		kContainer.Delete()
	EndIf

	ASS_API.SFTE(ASS_Faction.GetAssimilatedFactionEnum(), kContainer, akActor)
EndFunction

Bool Function AllowMove(Int aiFaction, Actor akActor, Form akItem, Bool abWeapon, Bool abArmor, Bool abPotion, Bool abAmmo)
	If Assimilation_TheftSkipList.Find(akItem) >= 0 || akItem.HasKeyword(AssimilationGift)
		Return false
	EndIf
	If (abWeapon && ASS_Util.IsItemWeapon(akItem)) || (abArmor && ASS_Util.IsItemArmor(akItem) && !ASS_Apparel.IsFactionArmor(aiFaction, akItem as Armor) && (!ASS_Deps.IsDeviousDevice(akItem as Armor) || !akActor.IsEquipped(akItem))) || (abPotion && ASS_Util.IsItemPotion(akItem)) || (abAmmo && ASS_Util.IsItemAmmo(akItem))
		Return true
	EndIf
	Return false
EndFunction

Function MoveActorGearToContainer(Int aiFaction, Actor akActor, ObjectReference akContainer, Bool abSilent = true)
	If akContainer == None
		Return
	EndIf
	ASS_Message.Show(162)
	Bool bWeapon = ASS_Util.BoolSetting("bTheftWeapon:Theft")
	Bool bArmor = ASS_Util.BoolSetting("bTheftArmor:Theft")
	Bool bPotion = ASS_Util.BoolSetting("bTheftPotion:Theft")
	Bool bAmmo = ASS_Util.BoolSetting("bTheftAmmo:Theft")
	Form[] kItems = akActor.GetInventoryItems()
	Int i = 0
	Int n = kItems.Length
	While i < n
		If AllowMove(aiFaction, akActor, kItems[i], bWeapon, bArmor, bPotion, bAmmo)
			MoveItemsToContainer(akActor, kItems[i], akContainer, abSilent)
		EndIf
		ASS_Message.Progress(213, i+1, n)
		i += 1
	EndWhile
EndFunction

Function MoveItemsToContainer(Actor akActor, Form akItem, ObjectReference akContainer = None, Bool abSilent = true)
	If akContainer == None
		akContainer = GetContainer()
	EndIf
	If akContainer != None
		Int iCount = akActor.GetItemCount(akItem)
		While iCount > 0
			akActor.RemoveItem(akItem, iCount, abSilent, akContainer)
			iCount = akActor.GetItemCount(akItem)
		EndWhile
	EndIf
EndFunction

Function MoveItemToContainer(Actor akActor, Form akItem, ObjectReference akContainer = None, Bool abSilent = true)
	If akContainer == None
		akContainer = GetContainer()
	EndIf
	If akContainer != None
		akActor.RemoveItem(akItem, 1, abSilent, akContainer)
	EndIf
EndFunction

Function StealMostExpensiveInventoryItem()
	If !IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Theft Quest not running")
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Stealing most expensive inventory item")

	Bool bSavedStealing = bStealing
	bStealing = true

	Form[] items = PlayerRef.GetInventoryItems()
	If items.Length == 0
		ASS_Util.DetailedDebug(GetName() + ": No inventory items available")
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": " + items.Length + " items before sort")

	Form[] sortedItems = ASS_Util.QuickSortGoldValue(items, 0, items.Length - 1)

	ASS_Util.DetailedDebug(GetName() + ": " + sortedItems.Length + " items after sort")

	Int i = sortedItems.Length - 1

	ASS_Util.Debug(GetName() + ": Stealing Item:" + sortedItems[i] + " Name:" + sortedItems[i].GetName())

	MoveItemToContainer(PlayerRef, sortedItems[i], None, false)

	bStealing = bSavedStealing
EndFunction
