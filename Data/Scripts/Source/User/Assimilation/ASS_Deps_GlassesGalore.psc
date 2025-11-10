Scriptname Assimilation:ASS_Deps_GlassesGalore extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group ModAssets
	FormList Property Assimilation_GlassesList Auto Mandatory
		{Glasses}
	FormList Property Assimilation_TheftSkipList Auto Const Mandatory
		{the list of items skipped during theft}
EndGroup

Group PluginNames
	String Property GlassesGalore = "Glasses Galore.esp" AutoReadOnly
		{Glasses Galore by Jyasu}
EndGroup

Group GlassesGalore
	Armor Property ClothesFancyGlassesBlue Auto
	Armor Property ClothesFancyGlassesGreen Auto
	Armor Property ClothesFancyGlassesRed Auto
	Armor Property ClothesGlassesBlueTint Auto
	Armor Property ClothesGlassesGunnars Auto
	Armor Property ClothesGlassesRainbow Auto
	Armor Property ClothesGlassesRed Auto
	Armor Property ClothesGlassesRedTint Auto
	Armor Property ClothesGlassesWhite Auto
	Armor Property ClothesGlassesWhiteBlue Auto
EndGroup

Bool Function GetForms()
	ClothesFancyGlassesBlue = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x0700080E, GlassesGalore))) as Armor
	ClothesFancyGlassesGreen = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07000812, GlassesGalore))) as Armor
	ClothesFancyGlassesRed = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07000813, GlassesGalore))) as Armor
	ClothesGlassesBlueTint = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07000800, GlassesGalore))) as Armor
	ClothesGlassesGunnars = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07000801, GlassesGalore))) as Armor
	ClothesGlassesRainbow = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07000802, GlassesGalore))) as Armor
	ClothesGlassesRed = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07000803, GlassesGalore))) as Armor
	ClothesGlassesRedTint = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07000804, GlassesGalore))) as Armor
	ClothesGlassesWhite = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07000805, GlassesGalore))) as Armor
	ClothesGlassesWhiteBlue = ASS_Deps.Inject(Assimilation_TheftSkipList, ASS_Deps.Inject(Assimilation_GlassesList, Game.GetFormFromFile(0x07000806, GlassesGalore))) as Armor
	Return ClothesFancyGlassesBlue && ClothesFancyGlassesGreen && ClothesFancyGlassesRed && ClothesGlassesBlueTint && ClothesGlassesGunnars && ClothesGlassesRainbow && ClothesGlassesRed && ClothesGlassesRedTint && ClothesGlassesWhite && ClothesGlassesWhiteBlue
EndFunction

