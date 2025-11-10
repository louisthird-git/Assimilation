Scriptname Assimilation:ASS_Deps_MilitarizedMinutemen extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group ModAssets
	FormList Property Assimilation_GlassesList Auto Mandatory
		{Glasses}
	FormList Property Assimilation_HelmetOnlyList Auto Mandatory
		{Helmets}
	FormList Property Assimilation_HatOnlyList Auto Mandatory
		{Hats}
	FormList Property Assimilation_GasMaskList Auto Mandatory
		{Gas Masks}
	FormList Property Assimilation_TheftSkipList Auto Mandatory
		{items skipped during theft}
EndGroup

Group PluginNames
	String Property MilitarizedMinutemen = "MilitarizedMinutemen.esp" AutoReadOnly
		{Militarized Minutemen by Corvalho1}
EndGroup

Group MilitarizedMinutemen
	Armor Property MilMin_Armor_Helmet Auto
	Armor Property MilMin_Armor_Helmet_Elite Auto
	Armor Property MilMin_Armor_Helmet_Medic Auto
	Armor Property MilMin_Armor_GasMask Auto
	Armor Property MilMin_Armor_Goggles Auto
	Armor Property MilMin_Armor_Aviators Auto
	Armor Property MilMin_Armor_CavalryHat Auto
	Armor Property MilMin_Armor_OfficerCap Auto
	Armor Property MilMin_Armor_OfficerCap_Commander Auto
	Armor Property MilMin_Armor_SideCap Auto
	Armor Property MilMin_Armor_TricornHat Auto
	Armor Property MilMin_Armor_Hood Auto
	Armor Property MilMin_Armor_Hood_Ghost Auto
	Armor Property MilMin_Armor_Hood_Pyro Auto
EndGroup

Bool Function GetForms(FormList akGMOWkList)
	MilMin_Armor_GasMask = ASS_Deps.Inject(akGMOWkList, ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GasMaskList, Game.GetFormFromFile(0x07010CBC, MilitarizedMinutemen)))) as Armor

	MilMin_Armor_Helmet = ASS_Deps.Inject(Assimilation_HelmetOnlyList, Game.GetFormFromFile(0x0700DE73, MilitarizedMinutemen)) as Armor
	MilMin_Armor_Helmet_Elite = ASS_Deps.Inject(Assimilation_HelmetOnlyList, Game.GetFormFromFile(0x070217F6, MilitarizedMinutemen)) as Armor
	MilMin_Armor_Helmet_Medic = ASS_Deps.Inject(Assimilation_HelmetOnlyList, Game.GetFormFromFile(0x070217D6, MilitarizedMinutemen)) as Armor

	MilMin_Armor_Goggles = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07016FD6, MilitarizedMinutemen))) as Armor
	MilMin_Armor_Aviators = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x0700FD7E, MilitarizedMinutemen))) as Armor

	MilMin_Armor_CavalryHat = ASS_Deps.Inject(Assimilation_HatOnlyList, Game.GetFormFromFile(0x07011BF0, MilitarizedMinutemen)) as Armor
	MilMin_Armor_OfficerCap = ASS_Deps.Inject(Assimilation_HatOnlyList, Game.GetFormFromFile(0x0701683A, MilitarizedMinutemen)) as Armor
	MilMin_Armor_OfficerCap_Commander = ASS_Deps.Inject(Assimilation_HatOnlyList, Game.GetFormFromFile(0x070217E7, MilitarizedMinutemen)) as Armor
	MilMin_Armor_SideCap = ASS_Deps.Inject(Assimilation_HatOnlyList, Game.GetFormFromFile(0x070132C4, MilitarizedMinutemen)) as Armor
	MilMin_Armor_TricornHat = ASS_Deps.Inject(Assimilation_HatOnlyList, Game.GetFormFromFile(0x0700F5B6, MilitarizedMinutemen)) as Armor
	MilMin_Armor_Hood = ASS_Deps.Inject(Assimilation_HatOnlyList, Game.GetFormFromFile(0x070141FF, MilitarizedMinutemen)) as Armor
	MilMin_Armor_Hood_Ghost = ASS_Deps.Inject(Assimilation_HatOnlyList, Game.GetFormFromFile(0x070217FB, MilitarizedMinutemen)) as Armor
	MilMin_Armor_Hood_Pyro = ASS_Deps.Inject(Assimilation_HatOnlyList, Game.GetFormFromFile(0x07001ED5, MilitarizedMinutemen)) as Armor

	Return MilMin_Armor_Helmet && MilMin_Armor_Helmet_Elite && MilMin_Armor_Helmet_Medic && MilMin_Armor_GasMask && MilMin_Armor_Goggles && MilMin_Armor_Aviators && MilMin_Armor_CavalryHat && MilMin_Armor_OfficerCap && MilMin_Armor_OfficerCap_Commander && MilMin_Armor_SideCap && MilMin_Armor_TricornHat && MilMin_Armor_Hood && MilMin_Armor_Hood_Ghost && MilMin_Armor_Hood_Pyro
EndFunction


