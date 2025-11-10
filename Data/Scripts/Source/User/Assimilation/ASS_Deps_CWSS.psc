Scriptname Assimilation:ASS_Deps_CWSS extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group ModAssets
	FormList Property Assimilation_ToggleFurnitureSkipList Auto Const Mandatory
		{Furniture skipped when toggling gear}
EndGroup

Group PluginNames
	String Property CWSS = "CWSS Redux.esp" AutoReadOnly
		{CWSS by Steve40}
EndGroup

Group CWSS
	FormList Property CWSS_Amenities Auto
	FormList Property CWSS_Amenities_Bubblers Auto
	FormList Property CWSS_LayBaths Auto
	FormList Property CWSS_PhoenixShowers Auto
	FormList Property CWSS_SanctuaryShowers Auto
	FormList Property CWSS_ShowerTanks Auto
	FormList Property CWSS_Toilets Auto
EndGroup

Bool Function GetForms()
	CWSS_Amenities = Game.GetFormFromFile(0x01004791, CWSS) as FormList
	ASS_Deps.InjectList(Assimilation_ToggleFurnitureSkipList, CWSS_Amenities) as FormList

	CWSS_Amenities_Bubblers = Game.GetFormFromFile(0x010027F2, CWSS) as FormList
	ASS_Deps.InjectList(Assimilation_ToggleFurnitureSkipList, CWSS_Amenities_Bubblers) as FormList

	CWSS_LayBaths = Game.GetFormFromFile(0x01005698, CWSS) as FormList
	ASS_Deps.InjectList(Assimilation_ToggleFurnitureSkipList, CWSS_LayBaths) as FormList

	CWSS_PhoenixShowers = Game.GetFormFromFile(0x0100AB15, CWSS) as FormList
	ASS_Deps.InjectList(Assimilation_ToggleFurnitureSkipList, CWSS_PhoenixShowers) as FormList

	CWSS_SanctuaryShowers = Game.GetFormFromFile(0x0100AB14, CWSS) as FormList
	ASS_Deps.InjectList(Assimilation_ToggleFurnitureSkipList, CWSS_SanctuaryShowers) as FormList

	CWSS_ShowerTanks = Game.GetFormFromFile(0x0100208B, CWSS) as FormList
	ASS_Deps.InjectList(Assimilation_ToggleFurnitureSkipList, CWSS_ShowerTanks) as FormList

	CWSS_Toilets = Game.GetFormFromFile(0x0100660F, CWSS) as FormList
	ASS_Deps.InjectList(Assimilation_ToggleFurnitureSkipList, CWSS_Toilets) as FormList

	Return CWSS_Amenities && CWSS_Amenities_Bubblers && CWSS_LayBaths && CWSS_PhoenixShowers && CWSS_SanctuaryShowers && CWSS_ShowerTanks && CWSS_Toilets
EndFunction


