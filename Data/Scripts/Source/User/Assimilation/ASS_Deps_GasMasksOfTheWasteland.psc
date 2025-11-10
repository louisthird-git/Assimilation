Scriptname Assimilation:ASS_Deps_GasMasksOfTheWasteland extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group ModAssets
	FormList Property Assimilation_GasMaskList Auto Mandatory
		{Gas Masks}
	FormList Property Assimilation_TheftSkipList Auto Mandatory
		{skipped items during theft}
EndGroup

Group PluginNames
	String Property GasMasksOfTheWasteland = "Gas Masks of the Wasteland.esp" AutoReadOnly
		{Fallout 2287 - Gas Masks of the Wasteland by D1v1ne122}
EndGroup

Group GasMasksOfTheWasteland
	Potion Property GasMask_GearFilter Auto
	FormList Property GasMask_List Auto
	FormList Property GasMask_List_Children Auto
	Armor Property Armor_Gasmask_Children Auto
	Armor Property Armor_Metro_M17_Gas_Mask Auto
	Armor Property Armor_Metro_PMK1_Gas_Mask Auto
	Armor Property Armor_Metro_PPM88_Gas_Mask Auto
	Armor Property Armor_Raider_Gasmask_Children Auto
	Armor Property GasMask_Dogtooth_Gasmask Auto
	Armor Property Armor_GP5 Auto
	Armor Property Armor_GP5_Hats Auto
	Armor Property Armor_GP5_HoseBag Auto
	Armor Property Armor_GP5_HoseBag_Hats Auto
EndGroup

Bool Function GetForms()
	GasMask_List = Game.GetFormFromFile(0x0700F4D9, GasMasksOfTheWasteland) as FormList
	GasMask_List_Children = Game.GetFormFromFile(0x0700A883, GasMasksOfTheWasteland) as FormList

	GasMask_GearFilter = ASS_Deps.Inject(Assimilation_TheftSkipList, Game.GetFormFromFile(0x07002E2E, GasMasksOfTheWasteland)) as Potion

	Armor_Gasmask_Children = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x0700A0E4, GasMasksOfTheWasteland))) as Armor
	Armor_Metro_M17_Gas_Mask = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x07002672, GasMasksOfTheWasteland))) as Armor
	Armor_Metro_PMK1_Gas_Mask = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x070035A7, GasMasksOfTheWasteland))) as Armor
	Armor_Metro_PPM88_Gas_Mask = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x0700928E, GasMasksOfTheWasteland))) as Armor
	Armor_Raider_Gasmask_Children = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x0700A0E5, GasMasksOfTheWasteland))) as Armor
	GasMask_Dogtooth_Gasmask = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x07007A77, GasMasksOfTheWasteland))) as Armor
	Armor_GP5 = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x07000F99, GasMasksOfTheWasteland))) as Armor
	Armor_GP5_Hats = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x07002DFF, GasMasksOfTheWasteland))) as Armor
	Armor_GP5_HoseBag = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x07007A5F, GasMasksOfTheWasteland))) as Armor
	Armor_GP5_HoseBag_Hats = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x0700A980, GasMasksOfTheWasteland))) as Armor

	Return GasMask_GearFilter && GasMask_List && GasMask_List_Children && Armor_Gasmask_Children && Armor_Metro_M17_Gas_Mask && Armor_Metro_PMK1_Gas_Mask && Armor_Metro_PPM88_Gas_Mask && Armor_Raider_Gasmask_Children && GasMask_Dogtooth_Gasmask && Armor_GP5 && Armor_GP5_Hats && Armor_GP5_HoseBag && Armor_GP5_HoseBag_Hats
EndFunction

