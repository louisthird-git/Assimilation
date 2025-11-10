Scriptname Assimilation:ASS_Deps_AN76 extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group ModAssets
	FormList Property Assimilation_AidGiftList Auto Const Mandatory
		{Medical Aid}
	FormList Property Assimilation_FoodGiftList Auto Const Mandatory
		{Food}
	FormList Property Assimilation_DrinkGiftList Auto Const Mandatory
		{Drink}
	FormList Property Assimilation_ToggleFurnitureSkipList Auto Const Mandatory
		{Furniture skipped when toggling gear}
EndGroup

Group PluginNames
	String Property AdvancedNeeds76 = "Flashy_PersonalEssentials.esp" AutoReadOnly
		{Advanced Needs 76 by Flashy}
EndGroup

Group AdvancedNeeds76
	Armor Property Flashy_FishermansOutfit01 Auto
	Armor Property Flashy_FishermansOutfit02 Auto
	Armor Property Flashy_Armor_SanitaryNapkin Auto
	Weapon Property Flashy_Weapon_Hatchet Auto
	Weapon Property Flashy_Weapon_Wrench Auto
	MiscObject Property Flashy_Misc_FishingBait Auto
	Potion Property Flashy_Equip_FishingRod Auto
	Potion Property Flashy_Hygiene_Toothbrush Auto
	Potion Property Flashy_Potion_Bandages Auto
	Potion Property Flashy_Potion_Antibiotics Auto
	Potion Property Flashy_Potion_PainAway Auto
	Potion Property Flashy_Potion_FoodPoisonCure Auto
	Potion Property Flashy_Potion_SplintKit Auto
	Potion Property Flashy_Consumable_SiltBeanCoffee Auto
	Potion Property Flashy_Consumable_BrahminMilk Auto
	Potion Property Flashy_Consumable_RadFishRaw Auto
	Potion Property Flashy_Consumable_RadFishRaw_Quantum Auto
	Potion Property Flashy_Consumable_RadFishRaw_Diseased Auto
	Potion Property Flashy_Consumable_RadFishRaw_Glowing Auto
	Potion Property Flashy_Consumable_GarraRufaRaw Auto
	Potion Property Flashy_Consumable_MirelurkHatchlingRaw Auto
	Potion Property Flashy_Consumable_SilverShadRaw Auto
	Potion Property Flashy_SpoiledFood_Meat Auto
	Potion Property Flashy_SpoiledFood_Produce Auto
	Furniture Property Flashy_Furniture_HoboToilet Auto
	Furniture Property Flashy_Furniture_InstituteToilet Auto
	Furniture Property Flashy_Furniture_Outhouse Auto
	Furniture Property Flashy_Furniture_PostwarToilet Auto
	Keyword Property Flashy_Keyword_BusyPlayer Auto
EndGroup

Bool Function GetForms()
	Flashy_Keyword_BusyPlayer = Game.GetFormFromFile(0x0703B904, AdvancedNeeds76) as Keyword
	Flashy_Weapon_Hatchet = Game.GetFormFromFile(0x0700e77c, AdvancedNeeds76) as Weapon
	Flashy_Weapon_Wrench = Game.GetFormFromFile(0x07021eb4, AdvancedNeeds76) as Weapon

	Flashy_Misc_FishingBait = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700e777, AdvancedNeeds76)) as MiscObject

	Flashy_FishermansOutfit01 = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x07008439, AdvancedNeeds76)) as Armor
	Flashy_FishermansOutfit02 = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700843a, AdvancedNeeds76)) as Armor
	Flashy_Armor_SanitaryNapkin = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07034edc, AdvancedNeeds76)) as Armor

	Flashy_Equip_FishingRod = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700c13e, AdvancedNeeds76)) as Potion
	Flashy_Hygiene_Toothbrush = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07033021, AdvancedNeeds76)) as Potion
	Flashy_Potion_Bandages = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07001F08, AdvancedNeeds76)) as Potion
	Flashy_Potion_Antibiotics = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07007B75, AdvancedNeeds76)) as Potion
	Flashy_Potion_PainAway = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07034ED3, AdvancedNeeds76)) as Potion
	Flashy_Potion_FoodPoisonCure = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07001F26, AdvancedNeeds76)) as Potion
	Flashy_Potion_SplintKit = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07070B8E, AdvancedNeeds76)) as Potion
	Flashy_Consumable_SiltBeanCoffee = ASS_Deps.Inject(Assimilation_DrinkGiftList, Game.GetFormFromFile(0x07003647, AdvancedNeeds76)) as Potion
	Flashy_Consumable_BrahminMilk = ASS_Deps.Inject(Assimilation_DrinkGiftList, Game.GetFormFromFile(0x07007499, AdvancedNeeds76)) as Potion
	Flashy_Consumable_RadFishRaw = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700AA57, AdvancedNeeds76)) as Potion
	Flashy_Consumable_RadFishRaw_Quantum = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700D832, AdvancedNeeds76)) as Potion
	Flashy_Consumable_RadFishRaw_Diseased = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700DFD4, AdvancedNeeds76)) as Potion
	Flashy_Consumable_RadFishRaw_Glowing = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700D830, AdvancedNeeds76)) as Potion
	Flashy_Consumable_GarraRufaRaw = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700C8E0, AdvancedNeeds76)) as Potion
	Flashy_Consumable_MirelurkHatchlingRaw = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700C8D6, AdvancedNeeds76)) as Potion
	Flashy_Consumable_SilverShadRaw = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700C8DB, AdvancedNeeds76)) as Potion
	Flashy_SpoiledFood_Meat = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700CF89, AdvancedNeeds76)) as Potion
	Flashy_SpoiledFood_Produce = ASS_Deps.Inject(Assimilation_FoodGiftList, Game.GetFormFromFile(0x0700CF87, AdvancedNeeds76)) as Potion

	Flashy_Furniture_HoboToilet = ASS_Deps.Inject(Assimilation_ToggleFurnitureSkipList, Game.GetFormFromFile(0x0700A2A2, AdvancedNeeds76)) as Furniture
	Flashy_Furniture_InstituteToilet = ASS_Deps.Inject(Assimilation_ToggleFurnitureSkipList, Game.GetFormFromFile(0x0703FD70, AdvancedNeeds76)) as Furniture
	Flashy_Furniture_Outhouse = ASS_Deps.Inject(Assimilation_ToggleFurnitureSkipList, Game.GetFormFromFile(0x07005D23, AdvancedNeeds76)) as Furniture
	Flashy_Furniture_PostwarToilet = ASS_Deps.Inject(Assimilation_ToggleFurnitureSkipList, Game.GetFormFromFile(0x07005D22, AdvancedNeeds76)) as Furniture

	Return Flashy_Keyword_BusyPlayer && Flashy_Weapon_Hatchet && Flashy_Weapon_Wrench && Flashy_FishermansOutfit01 && Flashy_FishermansOutfit02 && Flashy_Armor_SanitaryNapkin && Flashy_Misc_FishingBait && Flashy_Equip_FishingRod && Flashy_Hygiene_Toothbrush && Flashy_Potion_Bandages && Flashy_Potion_Antibiotics && Flashy_Potion_PainAway && Flashy_Potion_FoodPoisonCure && Flashy_Potion_SplintKit && Flashy_Consumable_SiltBeanCoffee && Flashy_Consumable_BrahminMilk && Flashy_Consumable_RadFishRaw && Flashy_Consumable_RadFishRaw_Quantum && Flashy_Consumable_RadFishRaw_Diseased && Flashy_Consumable_RadFishRaw_Glowing && Flashy_Consumable_GarraRufaRaw && Flashy_Consumable_MirelurkHatchlingRaw && Flashy_Consumable_SilverShadRaw && Flashy_SpoiledFood_Meat && Flashy_SpoiledFood_Produce && Flashy_Furniture_HoboToilet && Flashy_Furniture_InstituteToilet && Flashy_Furniture_Outhouse && Flashy_Furniture_PostwarToilet
EndFunction

Bool Function IsBusyPlayer()
	Return Game.GetPlayer().HasKeyword(Flashy_Keyword_BusyPlayer)
EndFunction

