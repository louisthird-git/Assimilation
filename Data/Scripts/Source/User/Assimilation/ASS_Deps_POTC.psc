Scriptname Assimilation:ASS_Deps_POTC extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group PluginNames
	String Property POTC = "dcc-bp-lol.esp" AutoReadOnly
		{Plugs of the Commonwealth by darkconsole}
EndGroup

Group ModAssets
	FormList Property Assimilation_POTCList Auto Const Mandatory
EndGroup

Group POTC
	Keyword Property dcc_bp_KeywordModSpecial Auto

	Armor Property dcc_bp_ArmoPlugBabyRattle Auto
	Armor Property dcc_bp_ArmoPlugBabyRattleAlt Auto
	Armor Property dcc_bp_ArmoPlugBaseballBat Auto
	Armor Property dcc_bp_ArmoPlugBowlingPin Auto
	Armor Property dcc_bp_ArmoPlugBowlingPinAlt Auto
	Armor Property dcc_bp_ArmoPlugCarrot Auto
	Armor Property dcc_bp_ArmoPlugCola Auto
	Armor Property dcc_bp_ArmoPlugColaCherry Auto
	Armor Property dcc_bp_ArmoPlugColaQuantum Auto
	Armor Property dcc_bp_ArmoPlugDuster Auto
	Armor Property dcc_bp_ArmoPlugFusionCore Auto
	Armor Property dcc_bp_ArmoPlugInstituteCauterizer Auto
	Armor Property dcc_bp_ArmoPlugInstituteExaminer Auto
	Armor Property dcc_bp_ArmoPlugInstituteExaminerAlt Auto
	Armor Property dcc_bp_ArmoPlugInstituteSensor Auto
	Armor Property dcc_bp_ArmoPlugInstituteTritool Auto
	Armor Property dcc_bp_ArmoPlugMagnifyGlass Auto
	Armor Property dcc_bp_ArmoPlugMilk Auto
	Armor Property dcc_bp_ArmoPlugMiniNuke Auto
	Armor Property dcc_bp_ArmoPlugMissile Auto
	Armor Property dcc_bp_ArmoPlugPaintbrush Auto
	Armor Property dcc_bp_ArmoPlugPlunger Auto
	Armor Property dcc_bp_ArmoPlugPlungerAlt Auto
	Armor Property dcc_bp_ArmoPlugToothbrush Auto
EndGroup

Bool Function GetForms()
	dcc_bp_KeywordModSpecial = Game.GetFormFromFile(0x01000FF5, POTC) as Keyword

	dcc_bp_ArmoPlugBabyRattle = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x0100082B, POTC)) as Armor
	dcc_bp_ArmoPlugBabyRattleAlt = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x0100082E, POTC)) as Armor
	dcc_bp_ArmoPlugBaseballBat = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000819, POTC)) as Armor
	dcc_bp_ArmoPlugBowlingPin = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000816, POTC)) as Armor
	dcc_bp_ArmoPlugBowlingPinAlt = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000831, POTC)) as Armor
	dcc_bp_ArmoPlugCarrot = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x0100080A, POTC)) as Armor
	dcc_bp_ArmoPlugCola = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000810, POTC)) as Armor
	dcc_bp_ArmoPlugColaCherry = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000813, POTC)) as Armor
	dcc_bp_ArmoPlugColaQuantum = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000801, POTC)) as Armor
	dcc_bp_ArmoPlugDuster = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x0100080D, POTC)) as Armor
	dcc_bp_ArmoPlugFusionCore = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000804, POTC)) as Armor
	dcc_bp_ArmoPlugInstituteCauterizer = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x0100083A, POTC)) as Armor
	dcc_bp_ArmoPlugInstituteExaminer = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x0100083D, POTC)) as Armor
	dcc_bp_ArmoPlugInstituteExaminerAlt = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000840, POTC)) as Armor
	dcc_bp_ArmoPlugInstituteSensor = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000843, POTC)) as Armor
	dcc_bp_ArmoPlugInstituteTritool = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000846, POTC)) as Armor
	dcc_bp_ArmoPlugMagnifyGlass = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x0100081F, POTC)) as Armor
	dcc_bp_ArmoPlugMilk = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000822, POTC)) as Armor
	dcc_bp_ArmoPlugMiniNuke = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000807, POTC)) as Armor
	dcc_bp_ArmoPlugMissile = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x0100081C, POTC)) as Armor
	dcc_bp_ArmoPlugPaintbrush = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000825, POTC)) as Armor
	dcc_bp_ArmoPlugPlunger = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000834, POTC)) as Armor
	dcc_bp_ArmoPlugPlungerAlt = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000837, POTC)) as Armor
	dcc_bp_ArmoPlugToothbrush = ASS_Deps.Inject(Assimilation_POTCList, Game.GetFormFromFile(0x01000828, POTC)) as Armor

	Return dcc_bp_KeywordModSpecial != None && Assimilation_POTCList.GetSize() > 0
EndFunction

Bool Function IsAnyEquipped(Actor akActor)
	Return akActor != None && akActor.WornHasKeyword(dcc_bp_KeywordModSpecial)
EndFunction

Bool Function HasAnyItem(Actor akActor)
	Return akActor != None && akActor.GetItemCount(dcc_bp_KeywordModSpecial)
EndFunction

Armor Function GetItem(Actor akActor)
	If akActor == None || !HasAnyItem(akActor)
		Return None
	EndIf
	Int n = Assimilation_POTCList.GetSize()
	Int i = 0
	While i < n
		Armor a = Assimilation_POTCList.GetAt(i) as Armor
		If akActor.GetItemCount(a) > 0
			Return a
		EndIf
		i += 1
	EndWhile
	Return None
EndFunction
	
Function EquipItem(Actor akActor)
	If akActor == None
		Return
	EndIf
	Armor a = GetItem(akActor)
	If a == None
		a = GetRandomItem()
		akActor.AddItem(a)
	EndIf
	If !akActor.IsEquipped(a)
		akActor.EquipItem(a)
	EndIf
EndFunction

Armor Function GetRandomItem()
	Return Assimilation_POTCList.GetAt(Utility.RandomInt(0, Assimilation_POTCList.GetSize() - 1)) as Armor
EndFunction