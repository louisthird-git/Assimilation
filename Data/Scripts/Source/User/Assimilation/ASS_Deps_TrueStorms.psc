Scriptname Assimilation:ASS_Deps_TrueStorms extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group ModAssets
	FormList Property Assimilation_BadWeatherList Auto Mandatory
		{Bad Weather Types}
EndGroup

Group PluginNames
	String Property TrueStorms = "TrueStormsFO4.esm" AutoReadOnly
		{True Storms by fadingsignal}
	String Property TrueStormsFH = "TrueStormsFO4-FarHarbor.esp" AutoReadOnly
		{True Storms Far Harbor by fadingsignal}
	String Property TrueStormsNW = "TrueStormsFO4-NukaWorld.esp" AutoReadOnly
		{True Storms Nuka World by fadingsignal}
	String Property TrueStormsNWFH = "TrueStormsFO4-NukaWorld-FH-Compat.esp" AutoReadOnly
		{True Storms Far Harbor & Nuka World by fadingsignal}
EndGroup

Group TrueStorms
	Weather Property TrueStormsFoggyLight Auto
	Weather Property TrueStormsMistyRainyLight Auto
	Weather Property TrueStormsRadStormRainHeavy Auto
	Weather Property TrueStormsRadStormRainLight Auto
	Weather Property TrueStormsRainLight Auto

	Weather Property TS_DLC03_RadFogWeatherHeavy Auto
	Weather Property TS_DLC03_RadFogWeatherHeavy_Rads Auto
	Weather Property TS_DLC03_RadMistWeatherHeavy Auto
	Weather Property TS_DLC03_RadStormRainHeavy Auto
	Weather Property TS_DLC03_RadStormRainLight Auto
	Weather Property TS_DLC03_RainWeatherLight Auto
	Weather Property TS_DLC03_RainWeatherMisty Auto

	Weather Property TS_NukaWorldDustMedium Auto
	Weather Property TS_NukaWorldFoggy Auto
	Weather Property TS_NukaWorldRainLight Auto
EndGroup

Bool Function GetForms()
	TrueStormsFoggyLight = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x07000865, TrueStorms)) as Weather
	TrueStormsMistyRainyLight = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x07000864, TrueStorms)) as Weather
	TrueStormsRadStormRainHeavy = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x07000859, TrueStorms)) as Weather
	TrueStormsRadStormRainLight = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x0700085A, TrueStorms)) as Weather
	TrueStormsRainLight = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x07000862, TrueStorms)) as Weather
	If ASS_Deps.IsInstalled(TrueStormsNWFH)
		TS_DLC03_RadFogWeatherHeavy = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x08000801, TrueStormsNWFH)) as Weather
		TS_DLC03_RadFogWeatherHeavy_Rads = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x08000804, TrueStormsNWFH)) as Weather
		TS_DLC03_RadMistWeatherHeavy = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x08000FF2, TrueStormsNWFH)) as Weather
		TS_DLC03_RadStormRainHeavy = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x08000802, TrueStormsNWFH)) as Weather
		TS_DLC03_RadStormRainLight = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x08000803, TrueStormsNWFH)) as Weather
		TS_DLC03_RainWeatherLight = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x08000800, TrueStormsNWFH)) as Weather
		TS_DLC03_RainWeatherMisty = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x08000807, TrueStormsNWFH)) as Weather
		TS_NukaWorldDustMedium = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x09000802, TrueStormsNWFH)) as Weather
		TS_NukaWorldFoggy = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x09000805, TrueStormsNWFH)) as Weather
		TS_NukaWorldRainLight = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x09000804, TrueStormsNWFH)) as Weather
	ElseIf ASS_Deps.IsInstalled(TrueStormsNW)
		TS_NukaWorldDustMedium = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x09000802, TrueStormsNW)) as Weather
		TS_NukaWorldFoggy = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x09000805, TrueStormsNW)) as Weather
		TS_NukaWorldRainLight = ASS_Deps.Inject(Assimilation_BadWeatherList, Game.GetFormFromFile(0x009000804, TrueStormsNW)) as Weather
	EndIf
	Return TrueStormsFoggyLight && TrueStormsMistyRainyLight && TrueStormsRadStormRainHeavy && TrueStormsRadStormRainLight && TrueStormsRainLight
EndFunction