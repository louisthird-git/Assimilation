Scriptname Assimilation:ASS_Player extends ReferenceAlias
	{This script will handle player events}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Hair Property ASS_Hair Auto Const Mandatory
		{Hair script}
	Assimilation:ASS_Body Property ASS_Body Auto Const Mandatory
		{Body script}
	Assimilation:ASS_Apparel Property ASS_Apparel Auto Const Mandatory
		{Apparel script}
	Assimilation:ASS_Face Property ASS_Face Auto Const Mandatory
		{Face script}
	Assimilation:ASS_Skin Property ASS_Skin Auto Const Mandatory
		{Skin script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Dependencies script}
	Assimilation:ASS_Deps_AN76 Property ASS_Deps_AN76 Auto Const Mandatory
		{Advanced Needs 76 script}
	Assimilation:ASS_Behavior Property ASS_Behavior Auto Const Mandatory
		{Behavior script}
	Assimilation:ASS_ClosestBoss Property ASS_ClosestBoss Auto Const Mandatory
		{Closest boss script}
EndGroup

Group GameAssets
	Potion Property Stimpak Auto Const Mandatory
		{Stimpak}
	ActorValue Property HealthAV Auto Const Mandatory
		{Player Health}
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	Form Property Scissors Auto Const Mandatory
		{Base game scissors}
	Sound Property XXXPlaceholderBeeps Auto Const Mandatory
		{Save hairstyle sound from base game}
	Sound Property UISelectOn Auto Const Mandatory
		{Menu selections sound from base game}
	Sound Property NPCHumanLockpickingPickBreak Auto Const Mandatory
		{Lockpick break sound for scissors break}
	Perk Property Cannibal01 Auto Const Mandatory
		{Cannibal Perk 1}
	Perk Property Cannibal02 Auto Const Mandatory
		{Cannibal Perk 2}
	Perk Property Cannibal03 Auto Const Mandatory
		{Cannibal Perk 3}
	Perk Property Ghoulish01 Auto Const Mandatory
		{Ghoulish Perk 1}
	Perk Property Ghoulish02 Auto Const Mandatory
		{Ghoulish Perk 2}
	Perk Property Ghoulish03 Auto Const Mandatory
		{Ghoulish Perk 3}
	Keyword Property ObjectTypeFood Auto Const Mandatory
		{food keyword}
	Keyword Property ObjectTypeDrink Auto Const Mandatory
		{drink keyword}
	Keyword Property ObjectTypeAlcohol Auto Const Mandatory
		{alcohol keyword}
	Keyword Property ObjectTypeNukaCola Auto Const Mandatory
		{cola keyword}

	Keyword Property FurnitureTypePowerArmor Auto Const Mandatory
		{Power Armor Furniture}
	Keyword Property FurnitureClassRelaxation Auto Const Mandatory
		{Relaxing Furniture}
	Keyword Property AnimFurnChairSitAnims Auto Const Mandatory
		{Chair Furniture}
	Keyword Property AnimFurnBedAnims Auto Const Mandatory
		{Bed Furniture}
	Keyword Property AnimFurnFloorBedAnims Auto Const Mandatory
		{Floor Bed Furniture}
EndGroup

Group ModAssets
	Quest Property AssimilationPlayerDetectQuest Auto Const Mandatory
		{Player Detection Quest}
	Quest Property AssimilationBehaviorQuest Auto Const Mandatory
		{Assimilation Behaviors Quest}

	Sound Property Assimilation_ScissorsTrimming Auto Const Mandatory
		{Change to another hairstyle sound}
	Sound Property Assimilation_ScissorsThinning Auto Const Mandatory
		{Change to shorter style sound}
	Keyword Property AssimilationGift Auto Const Mandatory
		{The keyword for assimilation gifts}
	Keyword Property AssimilationPartner Auto Const Mandatory
		{The last partner the player had}
	Keyword Property AssimilationCombat Auto Const Mandatory
		{partner was from combat}
	Keyword Property AssimilationPotion Auto Const Mandatory
		{The keyword for potions from mod}
	Keyword Property AssimilationFurniture Auto Const Mandatory
		{The keyword for furniture from mod}

	ActorValue Property AssimilationHelmetToggle Auto Const Mandatory
		{if your last used helmet is equipped when combat starts and removed when it ends}
	ActorValue Property AssimilationGasMaskToggle Auto Const Mandatory
		{if your last used gas mask is equipped when bad weather starts and removed when it ends}
	FormList Property Assimilation_GasMaskList Auto Const Mandatory
		{the list of gas masks}
	FormList Property Assimilation_HelmetItems Auto Const Mandatory
		{the saved items to switch to during combat}
	FormList Property Assimilation_GasMaskItems Auto Const Mandatory
		{the saved items to switch to during bad weather}
	FormList Property Assimilation_SavedItems Auto Const Mandatory
		{the saved items to switch back to after combat and bad weather is over}
	FormList Property Assimilation_WaterList Auto Const Mandatory
		{water list}
	FormList Property Assimilation_LargeFurnitureList Auto Const Mandatory
		{furniture that makes player large}
	FormList Property Assimilation_MuscularFurnitureList Auto Const Mandatory
		{furniture that makes player muscular}
	FormList Property Assimilation_ThinFurnitureList Auto Const Mandatory
		{furniture that makes player thin}
	FormList Property Assimilation_PotionSkipList Auto Const Mandatory
		{potions that are skipped when modifying the body}
	FormList Property Assimilation_FurnitureSkipList Auto Const Mandatory
		{furniture that is skipped when modifying the body}
	FormList Property Assimilation_RelaxationFurnitureSkipList Auto Const Mandatory
		{furniture that are not relaxation forms}
	FormList Property Assimilation_HolotapeGameList Auto Const Mandatory
		{holotape games}
	FormList Property Assimilation_PlayerInventoryEventFilterList Auto Const Mandatory
		{player inventory event filter}
	FormList Property Assimilation_ToggleFurnitureSkipList Auto Const Mandatory
		{Funiture that is skipped when toggling gear}

	Potion Property AssimilationScissorsPotion Auto Const Mandatory
		{Assimilation Scissors}
	Potion Property AssimilationHolotapeGamePotion Auto Const Mandatory
		{Potion applying Magic Effect}
	MagicEffect Property AssimilationHolotapeGameEffect Auto Const Mandatory
		{+1 Luck Magic Effect}
	Potion Property AssimilationSittingChairPotion Auto Const Mandatory
		{Sitting in Chair Potion}
	Potion Property AssimilationSittingBedPotion Auto Const Mandatory
		{Sleeping in Bed Potion}
	Perk Property AssimilationBodySprintingPerk Auto Const Mandatory
		{Thinner when Sprinting}
	Perk Property AssimilationBodySwimmingPerk Auto Const Mandatory
		{Thinner when Swimming}
	Perk Property AssimilationBodyJumpingPerk Auto Const Mandatory
		{Thinner when Jumping}
	Perk Property AssimilationBodySwimmingNoisePerk Auto Const Mandatory
		{Noise when Swimming}
	Perk Property AssimilationBodyJumpingNoisePerk Auto Const Mandatory
		{Noise when Jumping}

	Int Property ToggleWaitCount Auto Const Mandatory
		{How many times to wait}
	Float Property ToggleWaitAmount Auto Const Mandatory
		{How long to wait}
EndGroup

Bool bScissorsDropped = false
Bool bUsingToggleSkipFurniture = false
Bool bToggle = false

Int[] kHairSlots = None
Int[] kBeardSlots = None
Int[] kPubicSlots = None

; Cached MCM Settings
Int iFaceStimpakHeals
Int iFaceSleepHeals
Int iSkinStimpakHeals
Int iSkinSleepHeals
Int iBodyRadsAffected
Int iHealthLimit
Int iHealthChance
Bool bEnableCombat
Bool bEnable
Bool bUnEquipRegular
Bool bReEquipRegular
Bool bBodyAffectedByActions
Bool bBodyRadsGhoulish
Bool bNoiseSwingBash
Bool bNoiseJump
Bool bNoiseSwim
Bool bRetributionBosses

; ======================================== INITIALIZE

Event OnAliasInit()
	Initialize()
EndEvent

Event OnAliasReset()
	Cleanup()
	Initialize()
EndEvent

Event OnAliasShutdown()
	Cleanup()
EndEvent

Function RefreshOnInit()
	Initialize()
EndFunction

Function RefreshOnLoad()
	Initialize()
EndFunction

Function Initialize()
	ToggleOff()
	UpdateSettings()
	InitSlots()
	AddInventoryEventFilter(Assimilation_PlayerInventoryEventFilterList)
	RegisterForRadiationDamageEvent(PlayerRef)
	RegisterForHitEvent(PlayerRef)
	RegisterForRemoteEvent(Cannibal01, "OnEntryRun")
	RegisterForRemoteEvent(Cannibal02, "OnEntryRun")
	RegisterForRemoteEvent(Cannibal03, "OnEntryRun")
	RegisterForAnimationEvent(PlayerRef, "WeaponSwing")
	RegisterForAnimationEvent(PlayerRef, "BashStart")
	RegisterForPlayerSleep()
	UpdatePlayerPerks()
	HandsUpCheck()
	ResetPlayerDetected()
EndFunction

Function Cleanup()
	ToggleOff()
	ResetPlayerDetected()
	HandsUpCheck()
	RemovePlayerPerks()
	UnregisterForPlayerSleep()
	UnregisterForAnimationEvent(PlayerRef, "BashStart")
	UnregisterForAnimationEvent(PlayerRef, "WeaponSwing")
	UnregisterForRemoteEvent(Cannibal03, "OnEntryRun")
	UnregisterForRemoteEvent(Cannibal02, "OnEntryRun")
	UnregisterForRemoteEvent(Cannibal01, "OnEntryRun")
	UnregisterForHitEvent(PlayerRef)
	UnregisterForRadiationDamageEvent(PlayerRef)
	RemoveInventoryEventFilter(Assimilation_PlayerInventoryEventFilterList)
EndFunction

Function UpdateCombatSettings()
	bEnable = ASS_Util.BoolSetting("bEnable:General")
	bEnableCombat = ASS_Util.BoolSetting("bEnableCombat:General")
	iHealthLimit = ASS_Util.IntSetting("iHealthLimit:General")
	iHealthChance = ASS_Util.IntSetting("iHealthChance:General")
EndFunction

Function UpdateSettings()
	UpdateCombatSettings()
	bNoiseSwingBash = ASS_Util.BoolSetting("bNoiseSwingBash:General")
	bNoiseJump = ASS_Util.BoolSetting("bNoiseJump:General")
	bNoiseSwim = ASS_Util.BoolSetting("bNoiseSwim:General")
	bUnEquipRegular = ASS_Util.BoolSetting("bUnEquipRegular:Areas")
	bReEquipRegular = ASS_Util.BoolSetting("bReEquipRegular:Areas")
	iBodyRadsAffected = ASS_Util.IntSetting("iBodyRadsAffected:Areas")
	bBodyAffectedByActions = ASS_Util.BoolSetting("bBodyAffectedByActions:Areas")
	bBodyRadsGhoulish = ASS_Util.BoolSetting("bBodyRadsGhoulish:Areas")
	iFaceStimpakHeals = ASS_Util.IntSetting("iFaceStimpakHeals:Areas")
	iFaceSleepHeals = ASS_Util.IntSetting("iFaceSleepHeals:Areas")
	iSkinStimpakHeals = ASS_Util.IntSetting("iSkinStimpakHeals:Areas")
	iSkinSleepHeals = ASS_Util.IntSetting("iSkinSleepHeals:Areas")
	bRetributionBosses = ASS_Util.BoolSetting("bRetributionBosses:Retribution")
EndFunction

Function SettingChange(String id)
	If id == "bEnable:General" || id == "bBodyAffectedByActions:Areas" || id == "bNoiseSwingBash:General" || id == "bNoiseJump:General" || id == "bNoiseSwim:General"
		UpdateSettings()
		UpdatePlayerPerks()
	ElseIf id == "bEnableCombat:General" || id == "iHealthLimit:General" || id == "iHealthChance:General" || id == "bUnEquipRegular:Areas" || id == "bReEquipRegular:Areas" || id == "iBodyRadsAffected:Areas" || id == "bBodyRadsGhoulish:Areas" || id == "iFaceStimpakHeals:Areas" || id == "iFaceSleepHeals:Areas" || id == "iSkinStimpakHeals:Areas" || id == "iSkinSleepHeals:Areas"
		UpdateSettings()
	ElseIf id == "bRetributionBosses:Retribution"
		UpdateSettings()
		If !bRetributionBosses
			ASS_ClosestBoss.StopTracking()
		EndIf
	EndIf
	RegisterEvents(id)
EndFunction

Function RegisterEvents(String id)
	If id == "bEnable:General" || id == "bEnableCombat:General"
		RegisterForRadiationDamageEvent(PlayerRef)
		RegisterForHitEvent(PlayerRef)
	EndIf
EndFunction

Function UpdatePlayerPerks()
	RemovePlayerPerks()
	If !bEnable
		Return
	EndIf
	If bBodyAffectedByActions
		PlayerRef.AddPerk(AssimilationBodySprintingPerk)
		PlayerRef.AddPerk(AssimilationBodySwimmingPerk)
		PlayerRef.AddPerk(AssimilationBodyJumpingPerk)
	EndIf
	If bNoiseSwim
		PlayerRef.AddPerk(AssimilationBodySwimmingNoisePerk)
	EndIf
	If bNoiseJump
		PlayerRef.AddPerk(AssimilationBodyJumpingNoisePerk)
	EndIf
EndFunction

Function RemovePlayerPerks()
	If PlayerRef.HasPerk(AssimilationBodySprintingPerk)
		PlayerRef.RemovePerk(AssimilationBodySprintingPerk)
	EndIf
	If PlayerRef.HasPerk(AssimilationBodySwimmingPerk)
		PlayerRef.RemovePerk(AssimilationBodySwimmingPerk)
	EndIf
	If PlayerRef.HasPerk(AssimilationBodyJumpingPerk)
		PlayerRef.RemovePerk(AssimilationBodyJumpingPerk)
	EndIf
	If PlayerRef.HasPerk(AssimilationBodySwimmingNoisePerk)
		PlayerRef.RemovePerk(AssimilationBodySwimmingNoisePerk)
	EndIf
	If PlayerRef.HasPerk(AssimilationBodyJumpingNoisePerk)
		PlayerRef.RemovePerk(AssimilationBodyJumpingNoisePerk)
	EndIf
EndFunction

Function HandsUpCheck()
	If !AssimilationBehaviorQuest.IsRunning()
		PlayerRef.ChangeAnimFlavor()
	EndIf
EndFunction

Function ResetPlayerDetected()
	If AssimilationPlayerDetectQuest.IsRunning()
		AssimilationPlayerDetectQuest.Stop()
	EndIf
EndFunction

Bool Function PlayerDetected()
	Return AssimilationPlayerDetectQuest.IsRunning() || AssimilationPlayerDetectQuest.Start()
EndFunction

; ======================================== EVENTS

Bool Function IsUsingToggleSkipFurniture()
	Return bUsingToggleSkipFurniture
EndFunction

Event OnAnimationEvent(ObjectReference akSource, string asEventName)
	If !bEnable
		Return
	EndIf
	If bBodyAffectedByActions
		ASS_Body.MuscularSwingBash(PlayerRef)
	EndIf
	If bNoiseSwingBash
		PlayerRef.CreateDetectionEvent(PlayerRef, 1000000000)
	EndIf
EndEvent

Event OnSit(ObjectReference akFurniture)
	If !bEnable
		Return
	EndIf
	Form kBaseObject = akFurniture.GetBaseObject()
	If Assimilation_ToggleFurnitureSkipList.HasForm(kBaseObject)
		bUsingToggleSkipFurniture = true
	EndIf
	If akFurniture.HasKeyword(AnimFurnChairSitAnims)
		PlayerRef.EquipItem(AssimilationSittingChairPotion, false, true)   ; +1 Endurance/HealRate reward already included in Potion effect
	EndIf

	If !bBodyAffectedByActions || kBaseObject.HasKeyword(AssimilationFurniture) || kBaseObject.HasKeyword(FurnitureTypePowerArmor) || Assimilation_FurnitureSkipList.Find(kBaseObject) >= 0
		Return
	EndIf
	If Assimilation_ThinFurnitureList.Find(kBaseObject) >= 0
		ASS_Body.Thin(PlayerRef)
	ElseIf Assimilation_MuscularFurnitureList.Find(kBaseObject) >= 0
		ASS_Body.Muscular(PlayerRef)
	ElseIf Assimilation_LargeFurnitureList.HasForm(kBaseObject) || (kBaseObject.HasKeyword(FurnitureClassRelaxation) && Assimilation_RelaxationFurnitureSkipList.Find(kBaseObject) < 0)
		ASS_Body.Large(PlayerRef)
	EndIf
EndEvent

Event OnGetUp(ObjectReference akFurniture)
	bUsingToggleSkipFurniture = false
EndEvent

Event OnPlayerSleepStop(bool abInterrupted, ObjectReference akBed)
	If !bEnable
		Return
	EndIf
	If !abInterrupted
		If !akBed.HasKeyword(AnimFurnFloorBedAnims)
			If iFaceSleepHeals > 0
				ASS_Face.HealDamage(iFaceSleepHeals)
			EndIf
			If iSkinSleepHeals > 0
				ASS_Skin.HealDamage(iSkinSleepHeals)
			EndIf
		EndIf
		If akBed.HasKeyword(AnimFurnBedAnims)
			PlayerRef.EquipItem(AssimilationSittingBedPotion, false, true)   ; +1 Endurance/HealRate reward already included in Potion effect
		EndIf
	EndIf
EndEvent

Event OnItemEquipped(Form akBaseObject, ObjectReference akReference)
	If !bEnable
		Return
	EndIf
	If akBaseObject == Stimpak
		If iFaceStimpakHeals > 0
			ASS_Face.HealDamage(iFaceStimpakHeals)
		EndIf
		If iSkinStimpakHeals > 0
			ASS_Skin.HealDamage(iSkinStimpakHeals)
		EndIf
		Return
	EndIf
	If Assimilation_HolotapeGameList.HasForm(akBaseObject) && !PlayerRef.HasMagicEffect(AssimilationHolotapeGameEffect)
		PlayerRef.EquipItem(AssimilationHolotapeGamePotion, false, true)  ; +1 Luck reward already included in Potion effect
		Return
	EndIf
	If !bBodyAffectedByActions || akBaseObject.HasKeyword(AssimilationPotion) || Assimilation_PotionSkipList.Find(akBaseObject) >= 0
		Return
	EndIf
	If ASS_Deps.IsSmokingForm(akBaseObject)
		ASS_Body.ThinSmoke(PlayerRef)
	ElseIf akBaseObject.HasKeyword(ObjectTypeNukaCola)
		ASS_Body.LargeCola(PlayerRef)
	ElseIf akBaseObject.HasKeyword(ObjectTypeAlcohol)
		ASS_Body.LargeAlcohol(PlayerRef)
	ElseIf akBaseObject.HasKeyword(ObjectTypeFood)
		ASS_Body.LargeFood(PlayerRef)
	ElseIf akBaseObject.HasKeyword(ObjectTypeDrink) && Assimilation_WaterList.Find(akBaseObject) < 0
		ASS_Body.LargeDrink(PlayerRef)
	EndIf
EndEvent

Event Perk.OnEntryRun(Perk akSender, int auiEntryID, ObjectReference akTarget, Actor akOwner)
	If !bEnable
		Return
	EndIf
	If bBodyAffectedByActions
		ASS_Body.LargeCannibal(PlayerRef)
	EndIf
EndEvent

Event OnLocationChange(Location akOldLoc, Location akNewLoc)
	ASS_Body.UpdateBodyPerks(PlayerRef)
	bUsingToggleSkipFurniture = false
EndEvent

Event OnItemAdded(Form akBaseItem, Int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
	If bScissorsDropped && (akBaseItem == Scissors || akBaseItem == AssimilationScissorsPotion) && akSourceContainer == None
		If akItemReference == None || !akItemReference.HasKeyword(AssimilationGift)
			OnScissors(akBaseItem, akItemReference)
		Else
			akItemReference.RemoveKeyword(AssimilationGift)
		EndIf
	EndIf
	bScissorsDropped = false
EndEvent

Event OnItemRemoved(Form akBaseItem, Int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
	If (akBaseItem == Scissors || akBaseItem == AssimilationScissorsPotion)
		bScissorsDropped = true
	EndIf
EndEvent

Bool Function GhoulishAffected()
	If PlayerRef.HasPerk(Ghoulish01) || PlayerRef.HasPerk(Ghoulish02) || PlayerRef.HasPerk(Ghoulish03)
		Return bBodyRadsGhoulish
	EndIf
	Return true
EndFunction

Event OnRadiationDamage(ObjectReference akTarget, bool abIngested)
	If !bEnable
		Return
	EndIf
	If bBodyAffectedByActions && akTarget == PlayerRef
		Float fDiff = ASS_Hair.Radiation(abIngested)
		If GhoulishAffected()
			If iBodyRadsAffected == 1
				ASS_Body.ThinRads(PlayerRef, fDiff)
			ElseIf iBodyRadsAffected == 2
				ASS_Body.MuscularRads(PlayerRef, fDiff)
			ElseIf iBodyRadsAffected == 3
				ASS_Body.LargeRads(PlayerRef, fDiff)
			EndIf
		EndIf
	EndIf
	RegisterForRadiationDamageEvent(PlayerRef)
EndEvent

Event OnHit(ObjectReference akTarget, ObjectReference akAggressor, Form akSource, Projectile akProjectile, Bool abPowerAttack, Bool abSneakAttack, Bool abBashAttack, Bool abHitBlocked, string apMaterial)
	If !bEnable || !bEnableCombat
		Return
	EndIf
	Actor kActor = akTarget as Actor
	Actor kEnemy = akAggressor as Actor
	If (akSource as Spell) == None
		Float fHealthPercent = (PlayerRef.GetValuePercentage(HealthAV) * 100) as Float
		Float fHealthLimit = iHealthLimit as Float
		Bool b = fHealthPercent < fHealthLimit
		String h = " Health=" + fHealthPercent + " < " + fHealthLimit + " is " + b
		If b && ASS_Util.PercentPasses(iHealthChance)
			StartBehavior(kEnemy, h)
		Else
			ASS_Util.DetailedDebug("ASS_Player.OnHit: Threshold not met. Actor:" + kActor + " Enemy:" + kEnemy + h)
		EndIf
		RegisterForHitEvent(kActor)
	Else
		RegisterForHitEvent(kActor, akSourceFilter = akSource, abMatch = false)
	EndIf
EndEvent

Function StartBehavior(Actor akEnemy, String h = "")
	If !bEnable
		Return
	EndIf
	Int iFaction = ASS_Util.DetermineFaction(akEnemy)
	String e
	If akEnemy == None
		e = "None"
	Else
		e = akEnemy.GetDisplayName()
	EndIf
	String s = " Enable:" + bEnable + " EnableCombat:" + bEnableCombat + " Enemy:" + akEnemy + " Name:" + e + " Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ")" + h
	If akEnemy != None && !akEnemy.IsDead() && !PlayerRef.IsDead() && !akEnemy.HasKeyword(AssimilationPartner) && iFaction > 0
		If !AssimilationBehaviorQuest.IsRunning()
			ASS_Util.StopCombat(akEnemy, true)
			ASS_Util.Debug("ASS_Player.StartBehavior: AFFECT!" + s)
			ASS_Util.ActorKeyword(akEnemy, AssimilationPartner)
			ASS_Util.ActorKeyword(akEnemy, AssimilationCombat)
			AssimilationBehaviorQuest.Start()
		Else
			ASS_Util.DetailedDebug("ASS_Player.StartBehavior: Add Combatant." + s)
			ASS_Behavior.AddCombatant(akEnemy)
		EndIf
	Else
		ASS_Util.DetailedDebug("ASS_Player.StartBehavior: Skip affect." + s)
	EndIf
EndFunction

Event OnCombatStateChanged(Actor akTarget, Int aeCombatState)
	If !bEnable
		Return
	EndIf

	UpdateCombatSettings()

	If bBodyAffectedByActions && aeCombatState != 0
		ASS_Body.ThinCombat(PlayerRef)
	EndIf

	ToggleHelmet(aeCombatState)

	If bRetributionBosses
		If aeCombatState == 1
			ASS_ClosestBoss.StartTracking()
		ElseIf aeCombatState == 0
			ASS_ClosestBoss.StopTracking()
		EndIf
	EndIf
EndEvent

Function ToggleHelmet(Int aeCombatState)
	If !bEnable
		Return
	EndIf
	If !ASS_Apparel.SkipHelmetToggle(PlayerRef)
		If aeCombatState == 0
			RemoveHelmet()
		Else
			EquipHelmet()
		EndIf
	EndIf
EndFunction

; ======================================== SCISSORS

Int[] Function GetHairSlots()
	Return kHairSlots
EndFunction

Int[] Function GetBeardSlots()
	Return kBeardSlots
EndFunction

Int[] Function GetPubicSlots()
	Return kPubicSlots
EndFunction

Int[] Function NewSlotArray()
	Int[] kSlots = new Int[5]
	kSlots[0] = -1
	kSlots[1] = -1
	kSlots[2] = -1
	kSlots[3] = -1
	kSlots[4] = -1
	Return kSlots
EndFunction

Function InitSlots()
	If kHairSlots == None
		kHairSlots = NewSlotArray()
	EndIf
	If kBeardSlots == None
		kBeardSlots = NewSlotArray()
	EndIf
	If kPubicSlots == None
		kPubicSlots = NewSlotArray()
	EndIf
EndFunction

Bool Function OnScissors(Form akBaseItem, ObjectReference akItemReference)
	If !bEnable
		Return false
	EndIf

	Bool b

	Int iAction = ASS_Message.Show(115)
	If iAction == 0
		b = false
	ElseIf iAction == 1
		b = ScissorsAction(kHairSlots, ASS_Enum.EAreaHairHead)
	ElseIf iAction == 2
		b = ScissorsAction(kBeardSlots, ASS_Enum.EAreaHairFacial)
	ElseIf iAction == 3
		b = ScissorsAction(kPubicSlots, ASS_Enum.EAreaHairPubic)
	EndIf

	If b && ASS_Util.ChancePasses("iScissorsBreak:Areas")
		NPCHumanLockpickingPickBreak.Play(PlayerRef)
		If akItemReference != None
			PlayerRef.RemoveItem(akItemReference, 1, true)
		ElseIf akBaseItem != None
			PlayerRef.RemoveItem(akBaseItem, 1, true)
		EndIf
		ASS_Message.Show(203)
	EndIf

	Return b
EndFunction

Bool Function ScissorsAction(Int[] akSlots, Int aiArea)
	Int iAction = ASS_Message.Show(116)
	If iAction == 0
		Return false
	ElseIf iAction == 1
		Return Restore(akSlots, aiArea)
	ElseIf iAction == 2
		Save(akSlots, aiArea)
		Return false
	ElseIf iAction == 3
		Return Shorten(aiArea)
	EndIf
EndFunction

Bool Function Shorten(Int aiArea)
	If aiArea == ASS_Enum.EAreaHairPubic && PlayerDetected()
		ASS_Message.Show(198)
		Return false
	EndIf
	ASS_Message.Show(123)
	If ASS_Hair.ShortenHairArea(aiArea)
		Assimilation_ScissorsTrimming.Play(GetActorRef())
		Return true
	EndIf
	Return false
EndFunction

Bool Function Restore(Int[] akSlots, Int aiArea)
	If aiArea == ASS_Enum.EAreaHairPubic && PlayerDetected()
		ASS_Message.Show(198)
		Return false
	EndIf
	Int iSlot = ASS_Message.Show(117)
	If iSlot == 0
		Return false
	EndIf
	iSlot -= 1
	If akSlots[iSlot] < 0
		ASS_Message.Show(118)
	Else
		Int iPos = akSlots[iSlot]
		Int iLen = ASS_Hair.GetLenPos(iPos)
		Int iCurrentLen = ASS_Hair.GetLen(aiArea)
		If iLen <= iCurrentLen
			ASS_Message.Show(125)
			ASS_Hair.ChangeHairArea(-1, aiArea, iPos)
			ASS_Hair.Pick(aiArea, true)
			ASS_Hair.PickStart()
			Assimilation_ScissorsThinning.Play(GetActorRef())
			Return true
		Else
			ASS_Message.Show(121)
		EndIf
	EndIf
	Return false
EndFunction

Bool Function Save(Int[] akSlots, Int aiArea)
	Int iSlot = ASS_Message.Show(117)
	If iSlot == 0
		Return false
	EndIf
	iSlot -= 1
	If akSlots[iSlot] < 0
		Return SavePos(akSlots, iSlot, aiArea)
	Else
		Int iOverwrite = ASS_Message.Show(119)
		If iOverwrite == 1
			Return SavePos(akSlots, iSlot, aiArea)
		EndIf
	EndIf
	Return false
EndFunction

Bool Function SavePos(Int[] akSlots, Int iSlot, Int aiArea)
	Int iPos = ASS_Hair.GetPos(aiArea)
	If iPos >= 0
		ASS_Message.Show(126)
		akSlots[iSlot] = iPos
		XXXPlaceholderBeeps.Play(GetActorRef())
		Return true
	Else
		ASS_Message.Show(120)
	EndIf
	Return false
EndFunction

Bool Function Saved(Int aiArea, Int aiPos)
	Return SavedPos(aiArea, aiPos) >= 0
EndFunction

Int Function SavedPos(Int aiArea, Int aiPos)
	Int[] kSlots
	If ASS_Enum.IsHairAreaHead(aiArea)
		kSlots = kHairSlots
	ElseIf ASS_Enum.IsHairAreaBeard(aiArea)
		kSlots = kBeardSlots
	ElseIf ASS_Enum.IsHairAreaPubic(aiArea)
		kSlots = kPubicSlots
	Else
		Return -1
	EndIf
	Return kSlots.Find(aiPos)
EndFunction

; ======================================== COMBAT GEAR

Function EquipHelmet()
	WaitForToggle()
	String s = "Player: Skip combat gear equip as "
	If ASS_Util.CheckDebug(Assimilation_HelmetItems.GetSize() == 0, s + "none saved to switch to") || ASS_Util.CheckDebug(PlayerRef.IsDead(), s + "player is dead") || ASS_Util.CheckDebug(bUsingToggleSkipFurniture, s + "player is using furniture")
		Return
	EndIf
	If ASS_Deps.IsBusyPlayerAN76()
		ASS_Util.DetailedDebug(s + "player is busy with AN76")
		Return
	EndIf
	If ASS_Apparel.IsGasMaskNeeded(PlayerRef)
		ASS_Util.DetailedDebug(s + "Bad Weather Gear is needed")
		Return
	EndIf
	ToggleOn()
	If bUnEquipRegular
		ASS_Util.DetailedDebug("Player: Change Gear: Regular => Combat")
		ASS_Util.ChangeItems(PlayerRef, Assimilation_SavedItems, Assimilation_HelmetItems)
	Else
		ASS_Util.DetailedDebug("Player: Change Gear: None => Combat")
		ASS_Util.ChangeItems(PlayerRef, None, Assimilation_HelmetItems)
	EndIf
	ToggleOff()
EndFunction

Function RemoveHelmet()
	WaitForToggle()
	String s = "Player: Skip combat gear unequip as "
	If ASS_Util.CheckDebug(Assimilation_HelmetItems.GetSize() == 0, "none saved to switch from") || ASS_Util.CheckDebug(PlayerRef.IsDead(), s + "player is dead") || ASS_Util.CheckDebug(bUsingToggleSkipFurniture, s + "player is using furniture")
		Return
	EndIf
	If ASS_Deps.IsBusyPlayerAN76()
		ASS_Util.DetailedDebug(s + "player is busy with AN76")
		Return
	EndIf
	If ASS_Apparel.IsGasMaskNeeded(PlayerRef)
		ASS_Util.DetailedDebug(s + "Bad Weather Gear is needed")
		Return
	EndIf
	ToggleOn()
	If bReEquipRegular
		ASS_Util.DetailedDebug("Player: Change Gear: Combat => Regular")
		ASS_Util.ChangeItems(PlayerRef, Assimilation_HelmetItems, Assimilation_SavedItems)
	Else
		ASS_Util.DetailedDebug("Player: Change Gear: Combat => None")
		ASS_Util.ChangeItems(PlayerRef, Assimilation_HelmetItems, None)
	EndIf
	ToggleOff()
EndFunction

Function SaveHelmet()
	WaitForToggle()
	ToggleOn()
	UISelectOn.Play(GetActorRef())
	Assimilation_HelmetItems.Revert()
	If PlayerRef.GetValue(AssimilationHelmetToggle) != 0.0
		ASS_Util.DetailedDebug("Player: Saving Combat Gear")
		ASS_Message.Show(140)
		ASS_Util.SaveItems(PlayerRef, Assimilation_HelmetItems)
	Else
		ASS_Util.DetailedDebug("Player: Clearing Combat Gear")
		ASS_Message.Show(147)
	EndIf
	XXXPlaceholderBeeps.Play(PlayerRef)
	ToggleOff()
EndFunction

; ======================================== BAD WEATHER GEAR

Function EquipGasMask()
	WaitForToggle()
	String s = "Player: Skip bad weather gear equip as "
	If ASS_Util.CheckDebug(Assimilation_GasMaskItems.GetSize() == 0, s + "none saved to switch to") || ASS_Util.CheckDebug(PlayerRef.IsDead(), s + "player is dead") || ASS_Util.CheckDebug(bUsingToggleSkipFurniture, s + "player is using furniture")
		Return
	EndIf
	If ASS_Deps.IsBusyPlayerAN76()
		ASS_Util.DetailedDebug(s + "player is busy with AN76")
		Return
	EndIf
	ToggleOn()
	Bool bIsInCombat
	bIsInCombat = PlayerRef.IsInCombat()
	bIsInCombat = PlayerRef.IsInCombat()
	If bIsInCombat
		ASS_Util.DetailedDebug("Player: Change Gear: Combat => Bad Weather")
		ASS_Util.ChangeItems(PlayerRef, Assimilation_HelmetItems, Assimilation_GasMaskItems)
	Else
		If bUnEquipRegular
			ASS_Util.DetailedDebug("Player: Change Gear: Regular => Bad Weather")
			ASS_Util.ChangeItems(PlayerRef, Assimilation_SavedItems, Assimilation_GasMaskItems)
		Else
			ASS_Util.DetailedDebug("Player: Change Gear: None => Bad Weather")
			ASS_Util.ChangeItems(PlayerRef, None, Assimilation_GasMaskItems)
		EndIf
	EndIf
	ToggleOff()
EndFunction

Function RemoveGasMask()
	WaitForToggle()
	String s = "Player: Skip bad weather gear unequip as "
	If ASS_Util.CheckDebug(Assimilation_GasMaskItems.GetSize() == 0, s + "none saved to switch from") || ASS_Util.CheckDebug(PlayerRef.IsDead(), s + "player is dead") || ASS_Util.CheckDebug(bUsingToggleSkipFurniture, s + "player is using furniture")
		Return
	EndIf
	If ASS_Deps.IsBusyPlayerAN76()
		ASS_Util.DetailedDebug(s + "player is busy with AN76")
		Return
	EndIf
	ToggleOn()
	Bool bIsInCombat
	bIsInCombat = PlayerRef.IsInCombat()
	bIsInCombat = PlayerRef.IsInCombat()
	If bIsInCombat
		ASS_Util.DetailedDebug("Player: Change Gear: Bad Weather => Combat")
		ASS_Util.ChangeItems(PlayerRef, Assimilation_GasMaskItems, Assimilation_HelmetItems)
	Else
		If bReEquipRegular
			ASS_Util.DetailedDebug("Player: Change Gear: Bad Weather => Regular")
			ASS_Util.ChangeItems(PlayerRef, Assimilation_GasMaskItems, Assimilation_SavedItems)
		Else
			ASS_Util.DetailedDebug("Player: Change Gear: Bad Weather => None")
			ASS_Util.ChangeItems(PlayerRef, Assimilation_GasMaskItems, None)
		EndIf
	EndIf
	ToggleOff()
EndFunction

Function SaveGasMask()
	WaitForToggle()
	ToggleOn()
	UISelectOn.Play(GetActorRef())
	Assimilation_GasMaskItems.Revert()
	If PlayerRef.GetValue(AssimilationGasMaskToggle) != 0.0
		ASS_Util.DetailedDebug("Player: Saving Bad Weather Gear")
		ASS_Message.Show(143)
		ASS_Util.SaveItems(PlayerRef, Assimilation_GasMaskItems)
	Else
		ASS_Util.DetailedDebug("Player: Clearing Bad Weather Gear")
		ASS_Message.Show(148)
	EndIf
	XXXPlaceholderBeeps.Play(PlayerRef)
	ToggleOff()
EndFunction

; ======================================== REGULAR GEAR

Function SaveRegular()
	WaitForToggle()
	ToggleOn()
	UISelectOn.Play(GetActorRef())
	Assimilation_SavedItems.Revert()
	If PlayerRef.GetValue(AssimilationHelmetToggle) != 0.0 || PlayerRef.GetValue(AssimilationGasMaskToggle) != 0.0
		ASS_Util.DetailedDebug("Player: Saving Regular Gear")
		ASS_Message.Show(146)
		ASS_Util.SaveItems(PlayerRef, Assimilation_SavedItems)
	Else
		ASS_Util.DetailedDebug("Player: Clearing Regular Gear")
		ASS_Message.Show(149)
	EndIf
	XXXPlaceholderBeeps.Play(PlayerRef)
	ToggleOff()
EndFunction

; ======================================== OTHER GEAR

Function ClearAllGear()
	WaitForToggle()
	ToggleOn()
	Assimilation_HelmetItems.Revert()
	Assimilation_GasMaskItems.Revert()
	Assimilation_SavedItems.Revert()
	ToggleOff()
EndFunction

Function WaitForToggle()
	Int n = ToggleWaitCount
	Int i = 0
	While bToggle && i < n
		Utility.Wait(ToggleWaitAmount)
		i += 1
	EndWhile
EndFunction

Function ToggleOn()
	bToggle = true
EndFunction

Function ToggleOff()
	bToggle = false
EndFunction