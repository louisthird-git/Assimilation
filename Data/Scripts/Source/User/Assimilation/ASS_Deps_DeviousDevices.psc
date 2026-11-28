Scriptname Assimilation:ASS_Deps_DeviousDevices extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group PluginNames
	String Property DeviousDevices = "Devious Devices.esm" AutoReadOnly
		{Devious Devices by Kmy}
EndGroup

Group ModAssets
	FormList Property Assimilation_DDKeywordList Auto Mandatory
		{Devious Device keywords}
	FormList Property Assimilation_DDKeyList Auto Mandatory
		{Devious Device keys}
EndGroup

Group DeviousDevices
	Keyword Property DD_kw_ItemSubType_Armbinder Auto
	Keyword Property DD_kw_ItemSubType_Catsuit Auto
	Keyword Property DD_kw_ItemSubType_CollarHarness Auto
	Keyword Property DD_kw_ItemSubType_Corset Auto
	Keyword Property DD_kw_ItemSubType_HobbleSkirt Auto
	Keyword Property DD_kw_ItemSubType_Straitjacket Auto
	Keyword Property DD_kw_ItemSubType_Yoke Auto

	Keyword Property DD_kw_ItemType_Blindfold Auto
	Keyword Property DD_kw_ItemType_Collar Auto
	Keyword Property DD_kw_ItemType_NipplePiercings Auto
	Keyword Property DD_kw_ItemType_PlugAnal Auto
	Keyword Property DD_kw_ItemType_PlugVaginal Auto
	Keyword Property DD_kw_ItemType_Gag Auto
	Keyword Property DD_kw_ItemType_Hood Auto
	Keyword Property DD_kw_ItemType_WristCuffs Auto
	Keyword Property DD_kw_ItemType_WristCuffsDisconnected Auto
	Keyword Property DD_kw_ItemType_LegCuffs Auto
	Keyword Property DD_kw_ItemType_LegCuffsHobble Auto
	Keyword Property DD_kw_ItemType_Boots Auto
	Keyword Property DD_kw_ItemType_ChastityBelt Auto
	Keyword Property DD_kw_ItemType_ChastityBra Auto
	Keyword Property DD_kw_ItemType_Gloves Auto
	Keyword Property DD_kw_ItemType_Harness Auto
	Keyword Property DD_kw_ItemType_Suit Auto

	Key Property DD_RestraintsKey Auto
	Key Property DD_ChastityKey Auto
	Key Property DD_HighSecurityKey Auto
	Key Property DD_InstituteKey Auto
EndGroup

Bool Function GetForms()
	DD_kw_ItemType_Blindfold = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x04015DEB, DeviousDevices)) as Keyword
	DD_kw_ItemType_Gag = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x04015DE9, DeviousDevices)) as Keyword
	DD_kw_ItemType_Hood = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0401E6AD, DeviousDevices)) as Keyword

	DD_kw_ItemType_LegCuffs = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x04011970, DeviousDevices)) as Keyword
	DD_kw_ItemType_LegCuffsHobble = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x042D8DA3, DeviousDevices)) as Keyword
	DD_kw_ItemType_WristCuffs = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0401196C, DeviousDevices)) as Keyword
	DD_kw_ItemType_WristCuffsDisconnected = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x042D8DA4, DeviousDevices)) as Keyword

	DD_kw_ItemType_Collar = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0401197F, DeviousDevices)) as Keyword
	DD_kw_ItemType_NipplePiercings = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0402F85A, DeviousDevices)) as Keyword
	DD_kw_ItemType_PlugAnal = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0401E6AB, DeviousDevices)) as Keyword
	DD_kw_ItemType_PlugVaginal = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0401E6AA, DeviousDevices)) as Keyword

	DD_kw_ItemType_Boots = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0401A24F, DeviousDevices)) as Keyword
	DD_kw_ItemType_ChastityBra = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x04015DE8, DeviousDevices)) as Keyword
	DD_kw_ItemType_ChastityBelt = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x04004C5A, DeviousDevices)) as Keyword
	DD_kw_ItemType_Gloves = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0401E6AC, DeviousDevices)) as Keyword
	DD_kw_ItemType_Harness = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x04015DEA, DeviousDevices)) as Keyword
	DD_kw_ItemType_Suit = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0401197A, DeviousDevices)) as Keyword

	DD_kw_ItemSubType_Armbinder = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0402F895, DeviousDevices)) as Keyword
	DD_kw_ItemSubType_Catsuit = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0402F898, DeviousDevices)) as Keyword
	DD_kw_ItemSubType_CollarHarness = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x04056077, DeviousDevices)) as Keyword
	DD_kw_ItemSubType_Corset = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0402F894, DeviousDevices)) as Keyword
	DD_kw_ItemSubType_HobbleSkirt = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0402F897, DeviousDevices)) as Keyword
	DD_kw_ItemSubType_Straitjacket = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x04051BCF, DeviousDevices)) as Keyword
	DD_kw_ItemSubType_Yoke = ASS_Deps.Inject(Assimilation_DDKeywordList, Game.GetFormFromFile(0x0402F896, DeviousDevices)) as Keyword

	DD_RestraintsKey = ASS_Deps.Inject(Assimilation_DDKeyList, Game.GetFormFromFile(0x04004C57, DeviousDevices)) as Key
	DD_ChastityKey = ASS_Deps.Inject(Assimilation_DDKeyList, Game.GetFormFromFile(0x04044E9F, DeviousDevices)) as Key
	DD_HighSecurityKey = ASS_Deps.Inject(Assimilation_DDKeyList, Game.GetFormFromFile(0x04044EA1, DeviousDevices)) as Key
	DD_InstituteKey = ASS_Deps.Inject(Assimilation_DDKeyList, Game.GetFormFromFile(0x0427D10F, DeviousDevices)) as Key

	Return DD_kw_ItemType_Blindfold && DD_kw_ItemType_Gag && DD_kw_ItemType_Hood && DD_kw_ItemType_LegCuffs && DD_kw_ItemType_LegCuffsHobble && DD_kw_ItemType_WristCuffs && DD_kw_ItemType_WristCuffsDisconnected && DD_kw_ItemType_PlugAnal && DD_kw_ItemType_PlugVaginal && DD_kw_ItemType_NipplePiercings && DD_kw_ItemType_Collar && DD_kw_ItemType_Boots && DD_kw_ItemType_ChastityBelt && DD_kw_ItemType_ChastityBra && DD_kw_ItemType_Gloves && DD_kw_ItemType_Harness && DD_kw_ItemType_Suit && DD_kw_ItemSubType_Armbinder && DD_kw_ItemSubType_Catsuit && DD_kw_ItemSubType_CollarHarness && DD_kw_ItemSubType_Corset && DD_kw_ItemSubType_HobbleSkirt && DD_kw_ItemSubType_Straitjacket && DD_kw_ItemSubType_Yoke && DD_RestraintsKey && DD_ChastityKey && DD_HighSecurityKey && DD_InstituteKey
EndFunction

Bool Function IsWearingCollar(Actor a)
	Return a && (a.WornHasKeyword(DD_kw_ItemType_Collar) || a.WornHasKeyword(DD_kw_ItemSubType_CollarHarness))
EndFunction

Bool Function IsWearingGag(Actor a)
	Return a && a.WornHasKeyword(DD_kw_ItemType_Gag)
EndFunction

Bool Function IsWearingBlindfold(Actor a)
	Return a && (a.WornHasKeyword(DD_kw_ItemType_Blindfold) || a.WornHasKeyword(DD_kw_ItemType_Hood))
EndFunction

Bool Function IsWearingChastity(Actor a)
	Return a && (a.WornHasKeyword(DD_kw_ItemType_ChastityBra) || a.WornHasKeyword(DD_kw_Itemtype_ChastityBelt))
EndFunction

Bool Function IsWearingWristCuffs(Actor a)
	Return a && (a.WornHasKeyword(DD_kw_Itemtype_WristCuffs) || a.WornHasKeyword(DD_kw_Itemtype_WristCuffsDisconnected) || a.WornHasKeyword(DD_kw_Itemtype_Gloves) || a.WornHasKeyword(DD_kw_ItemSubType_Armbinder) || a.WornHasKeyword(DD_kw_ItemSubType_Straitjacket) || a.WornHasKeyword(DD_kw_ItemSubType_Yoke))
EndFunction

Bool Function IsWearingLegCuffs(Actor a)
	Return a && (a.WornHasKeyword(DD_kw_Itemtype_LegCuffs) || a.WornHasKeyword(DD_kw_Itemtype_LegCuffsHobble) || a.WornHasKeyword(DD_kw_ItemSubType_HobbleSkirt))
EndFunction

Bool Function IsWearingCuffs(Actor a)
	Return IsWearingWristCuffs(a) || IsWearingLegCuffs(a)
EndFunction

Bool Function IsWearingDeviousDevicesOnBody(Actor a)
	Return a && (a.WornHasKeyword(DD_kw_ItemType_Boots) || a.WornHasKeyword(DD_kw_ItemSubType_Corset) || IsWearingChastity(a) || IsWearingCuffs(a) || a.WornHasKeyword(DD_kw_ItemType_Gloves) || a.WornHasKeyword(DD_kw_ItemType_Harness) || a.WornHasKeyword(DD_kw_ItemSubType_CollarHarness) || a.WornHasKeyword(DD_kw_ItemType_Suit) || a.WornHasKeyword(DD_kw_ItemSubType_Catsuit))
EndFunction

Bool Function IsWearingDeviousDevicesOnHead(Actor a)
	Return IsWearingGag(a) || IsWearingBlindfold(a)
EndFunction

Bool Function IsWearingDeviousDevices(Actor a)
	Return IsWearingDeviousDevicesOnHead(a) || IsWearingDeviousDevicesOnBody(a)
EndFunction

Bool Function IsDeviousDevice(Armor a)
	Return a && a.HasKeywordInFormList(Assimilation_DDKeywordList)
EndFunction
