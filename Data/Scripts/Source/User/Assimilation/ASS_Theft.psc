Scriptname Assimilation:ASS_Theft extends Quest Conditional
	{Quest to steal the player gear or caps}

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
	ReferenceAlias Property AssimilatorRef Auto Const Mandatory
		{same actor reference from assimilation quest filled in this quest}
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

; Theft settings
Int iTheftCapsPercentAssimilation
Bool bTheftCaps
Bool bTheftWeapon
Bool bTheftArmor
Bool bTheftPotion
Bool bTheftAmmo

; ======================================== SETTINGS

Function ReadSettings()
	iTheftCapsPercentAssimilation = ASS_Util.IntSetting("iTheftCapsPercentAssimilation:Theft")
	bTheftCaps = ASS_Util.BoolSetting("bTheftCaps:Theft")
	bTheftWeapon = ASS_Util.BoolSetting("bTheftWeapon:Theft")
	bTheftArmor = ASS_Util.BoolSetting("bTheftArmor:Theft")
	bTheftPotion = ASS_Util.BoolSetting("bTheftPotion:Theft")
	bTheftAmmo = ASS_Util.BoolSetting("bTheftAmmo:Theft")
EndFunction

Function SettingChange(String id)
	If id == "iTheftCapsPercentAssimilation:Theft" || id == "bTheftCaps:Theft" || id == "bTheftWeapon:Theft" || id == "bTheftArmor:Theft" || id == "bTheftPotion:Theft" || id == "bTheftAmmo:Theft"
		ReadSettings()
	EndIf
EndFunction

Function Update()
	; Nothing to do for now
EndFunction

Function RefreshOnInit()
	ReadSettings()
EndFunction

Function RefreshOnLoad()
	ReadSettings()
EndFunction

; ======================================== EVENTS

Bool Function IsStealing()
	Return IsRunning() && bStealing
EndFunction

; ======================================== EVENTS

Event OnQuestInit()
	If PlayerRef.IsDead() || !ASS_Faction.Assimilated()
		SetStage(UnlockedStage)
		Return
	EndIf

	ReadSettings()
	CreateContainer()

	StealInitial(GetAssimilator(), ASS_Faction.GetAssimilatedFactionEnum())
EndEvent

Event OnQuestShutdown()
EndEvent

; ======================================== UTILITY

Actor Function GetAssimilator()
	Return AssimilatorRef.GetActorRef()
EndFunction

ObjectReference Function GetContainer()
	Return PlayerGearRef.GetReference()
EndFunction

Function CreateContainer()
	ObjectReference kContainer = PlayerRef.PlaceAtMe(AssimilationWoodBarrel, 1, true, true, true)
	If kContainer == None
		SetStage(UnlockedStage)
		Return
	EndIf

	kContainer.MoveTo(PlayerRef, ChestDistanceX, ChestDistanceY, 0, true)
	kContainer.MoveToNearestNavmeshLocation()
	PlayerGearRef.ForceRefTo(kContainer)
	kContainer.SetLockLevel(LockLevel)
EndFunction

Function StealInitial(Actor akActor, Int aiFaction)
	bStealing = true

	ASS_API.SITB(aiFaction, GetContainer(), akActor)

	ASS_Util.DetailedDebug(GetName() + ": Starting initial Theft for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ") Actor:" + akActor)

	ASS_Faction.IncThefts(aiFaction)

	LockStolenGear()

	Steal(akActor, aiFaction)

	SetStage(TheftStage)

	ASS_API.SITE(aiFaction, GetContainer(), akActor)

	bStealing = false
EndFunction

Function StealRepeat(Actor akActor, Int aiFaction, Bool abInitial = false)
	bStealing = true

	ASS_API.SRTB(aiFaction, GetContainer(), akActor)

	ASS_Util.DetailedDebug(GetName() + ": Starting repeat Theft for Faction:" + ASS_Enum.GetFactionName(aiFaction) + "(" + aiFaction + ") Actor:" + akActor)

	ASS_Faction.IncTheftRepeats(aiFaction)

	If abInitial
		SetObjectiveDisplayed(0, true, true)
		LockStolenGear()
	EndIf

	Steal(akActor, aiFaction)

	If abInitial
		SetObjectiveDisplayed(10, true, true)
	EndIf

	ASS_API.SRTE(aiFaction, GetContainer(), akActor)

	bStealing = false
EndFunction

Function Steal(Actor akActor, Int aiFaction)
	ASS_Util.DetailedDebug(GetName() + ": Stealing player gear")
	MoveActorGearToContainer(akActor, aiFaction, PlayerRef, GetContainer())

	Float fPercent =  iTheftCapsPercentAssimilation as Float
	ASS_Util.DetailedDebug(GetName() + ": Stealing " + fPercent + " percent of caps")
	StealCapsPercent(akActor, fPercent)
EndFunction

Function StealCapsPercent(Actor akActor, Float afPercent)
	If !bTheftCaps || afPercent <= 0.0
		ASS_Util.DetailedDebug(GetName() + ": No Caps stolen by Actor:" + akActor + " Percent:" + afPercent)
		Return
	EndIf

	Float fCaps = PlayerRef.GetItemCount(Game.GetCaps());
	Int iAmount = Math.Floor(fCaps * (afPercent / 100.0)) as Int
	ASS_Util.DetailedDebug(GetName() + ": Stealing " + afPercent + " percent of " + fCaps + " caps which is " + iAmount + " caps")
	StealCaps(akActor, iAmount)
EndFunction

Function StealCapsRange(Actor akActor, Int aiMin, Int aiMax)
	If !bTheftCaps || aiMin < 0 || aiMax < 0 || aiMax < aiMin
		ASS_Util.DetailedDebug(GetName() + ": No Caps stolen by Actor:" + akActor)
		Return
	EndIf

	StealCaps(akActor, Utility.RandomInt(aiMin, aiMax))
EndFunction

Function StealCaps(Actor akActor, Int aiAmount)
	If !bTheftCaps || aiAmount <= 0 || (akActor != None && akActor.IsDead())
		ASS_Util.DetailedDebug(GetName() + ": No Caps stolen by Actor:" + akActor)
		Return
	EndIf

	Int iCaps = PlayerRef.GetItemCount(Game.GetCaps())

	ASS_Util.DetailedDebug(GetName() + ": Steal Actor:" + akActor + " Caps:" + iCaps + " Amount:" + aiAmount)
	If iCaps <= 0 || aiAmount <= 0
		ASS_Util.DetailedDebug(GetName() + ": None of the " + iCaps + " Caps were stolen by Actor:" + akActor)
	ElseIf iCaps <= aiAmount
		ASS_Message.Show(161)
		Game.RemovePlayerCaps(iCaps)
		ASS_API.STC(iCaps, akActor)
		ASS_Util.DetailedDebug(GetName() + ": All of the " + iCaps + " Caps were stolen by Actor:" + akActor)
	Else
		ASS_Message.Show(160, aiAmount)
		Game.RemovePlayerCaps(aiAmount)
		ASS_API.STC(aiAmount, akActor)
		ASS_Util.DetailedDebug(GetName() + ": " + aiAmount + " of the " + iCaps + " Caps were stolen by Actor:" + akActor)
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

; moves all the items from a container to an actor
Function MoveActorGearFromContainer(Actor akActor)
	ObjectReference kContainer = GetContainer()
	If kContainer != None && !kContainer.IsLocked()
		ASS_Util.Debug(GetName() + ": Moving actor gear from container")
		kContainer.RemoveAllItems(akActor)
		Utility.Wait(1.0)
		kContainer.Disable(true)
		kContainer.Delete()
	EndIf

	ASS_API.SFTE(ASS_Faction.GetAssimilatedFactionEnum(), kContainer, akActor)
EndFunction

; determines if an item is allowed to be moved by the given boolean options
Bool Function AllowMove(Int aiFaction, Actor akSourceActor, Form akItem, Bool abWeapon, Bool abArmor, Bool abPotion, Bool abAmmo)
	If Assimilation_TheftSkipList.Find(akItem) >= 0 || akItem.HasKeyword(AssimilationGift) || ASS_Deps.IsDeviousDevice(akItem as Armor) || ASS_Deps.IsRealHandcuffsItem(akItem as Armor)
		Return false
	EndIf
	If (abWeapon && ASS_Util.IsItemWeapon(akItem)) || (abArmor && ASS_Util.IsItemArmor(akItem) && !ASS_Apparel.IsFactionArmor(aiFaction, akItem as Armor) && (!ASS_Deps.IsDeviousDevice(akItem as Armor) || !akSourceActor.IsEquipped(akItem))) || (abPotion && ASS_Util.IsItemPotion(akItem)) || (abAmmo && ASS_Util.IsItemAmmo(akItem))
		Return true
	EndIf
	Return false
EndFunction

; gets the inventory items as array and moves all the items of each type if allowed
Function MoveActorGearToContainer(Actor akActor, Int aiFaction, Actor akSourceActor, ObjectReference akContainer, Bool abSilent = true)
	If akSourceActor == None || akContainer == None
		ASS_Util.DetailedDebug(GetName() + ": SourceActor or Container is None. SourceActor:" + akSourceActor + " Container:" + akContainer)
		Return
	EndIf
	ASS_Message.Show(162)
	ASS_Util.Debug(GetName() + ": Moving actor gear to container")
	Form[] kItems = akSourceActor.GetInventoryItems()
	Int i = 0
	Int n = kItems.Length
	Int b = Math.Max(10, n / 10) as Int
	While i < n
		If akActor != None && akActor.IsDead()
			Return
		EndIf
		If AllowMove(aiFaction, akSourceActor, kItems[i], bTheftWeapon, bTheftArmor, bTheftPotion, bTheftAmmo)
			MoveItemsToContainer(akActor, akSourceActor, kItems[i], akContainer, abSilent)
		EndIf
		ASS_Message.Progress(213, i+1, n)
		If i > 0 && (i % b) == 0
			Utility.Wait(0.0)
		EndIf
		i += 1
	EndWhile
EndFunction

; moves all the items of a particular type to a container
Function MoveItemsToContainer(Actor akActor, Actor akSourceActor, Form akItem, ObjectReference akContainer = None, Bool abSilent = true)
	If akSourceActor == None
		Return
	EndIf
	If akContainer == None
		akContainer = GetContainer()
	EndIf
	If akContainer != None
		Int iCount = akSourceActor.GetItemCount(akItem)
		While iCount > 0
			If akActor != None && akActor.IsDead()
				Return
			EndIf
			akSourceActor.RemoveItem(akItem, iCount, abSilent, akContainer)
			iCount = akSourceActor.GetItemCount(akItem)
		EndWhile
	EndIf
EndFunction

; moves a single item of a particular type to a container
Function MoveItemToContainer(Actor akActor, Actor akSourceActor, Form akItem, ObjectReference akContainer = None, Bool abSilent = true)
	If akContainer == None
		akContainer = GetContainer()
	EndIf
	If akContainer != None
		If akActor != None && akActor.IsDead()
			Return
		EndIf
		akSourceActor.RemoveItem(akItem, 1, abSilent, akContainer)
	EndIf
EndFunction

; get the inventory items as array and steals a random item
Function StealRandomInventoryItem(Actor akActor = None)
	If !IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Theft Quest not running")
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Stealing random inventory item")

	Form[] items = PlayerRef.GetInventoryItems()
	If items.Length == 0
		ASS_Util.DetailedDebug(GetName() + ": No inventory items available")
		Return
	EndIf

	Bool bSavedStealing = bStealing
	bStealing = true

	ASS_Util.DetailedDebug(GetName() + ": " + items.Length + " items in inventory")

	Int i = Utility.RandomInt(0, items.Length-1)

	ASS_Util.Debug(GetName() + ": Stealing Item:" + items[i] + " Name:" + items[i].GetName())

	MoveItemToContainer(akActor, PlayerRef, items[i], None, false)

	bStealing = bSavedStealing
EndFunction

; gets the inventory items as array, quicksorts the array by value, and steals the most valuable item
Function StealMostExpensiveInventoryItem(Actor akActor = None)
	If !IsRunning()
		ASS_Util.DetailedDebug(GetName() + ": Theft Quest not running")
		Return
	EndIf

	ASS_Util.DetailedDebug(GetName() + ": Stealing most expensive inventory item")

	Form[] items = PlayerRef.GetInventoryItems()
	If items.Length == 0
		ASS_Util.DetailedDebug(GetName() + ": No inventory items available")
		Return
	EndIf

	Bool bSavedStealing = bStealing
	bStealing = true

	ASS_Util.DetailedDebug(GetName() + ": " + items.Length + " items before sort")

	Form[] sortedItems = ASS_Util.QuickSortGoldValue(items, 0, items.Length - 1)

	ASS_Util.DetailedDebug(GetName() + ": " + sortedItems.Length + " items after sort")

	Int i = sortedItems.Length - 1

	ASS_Util.Debug(GetName() + ": Stealing Item:" + sortedItems[i] + " Name:" + sortedItems[i].GetName())

	MoveItemToContainer(akActor, PlayerRef, sortedItems[i], None, false)

	bStealing = bSavedStealing
EndFunction
