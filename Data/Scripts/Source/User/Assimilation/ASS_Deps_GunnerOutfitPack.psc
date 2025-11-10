Scriptname Assimilation:ASS_Deps_GunnerOutfitPack extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property D Auto Const Mandatory
EndGroup

Group ModAssets
	FormList Property Assimilation_HatOnlyList Auto Mandatory
		{Hats}
	FormList Property Assimilation_HelmetOnlyList Auto Mandatory
		{Helmets}
	FormList Property Assimilation_GlassesList Auto Mandatory
		{Glasses}
	FormList Property Assimilation_GasMaskList Auto Mandatory
		{Gas Masks}
	FormList Property Assimilation_TheftSkipList Auto Mandatory
		{items skipped during theft}
EndGroup

Group PluginNames
	String Property GunnerOutfitPack = "DT_GunnerOutfitPack.esp" AutoReadOnly
		{Gunner Outfit Pack by Defalt the Fixer}
EndGroup

Group GunnerOutfitPack
	Armor Property DT_GunnerBalaclavaHeadset Auto
	Armor Property DT_GunnerBalaclavaHeadsetGoggles Auto
	Armor Property DT_GunnerBalaclavaHeadsetV2 Auto
	Armor Property DT_GunnerBalaclavaHeadsetV2Goggles Auto
	Armor Property DT_GunnerBaseballCap Auto
	Armor Property DT_GunnerBaseballCapBackwards Auto
	Armor Property DT_GunnerBaseballCapBackwardsBalaclavaHeadset Auto
	Armor Property DT_GunnerBaseballCapBackwardsBalaclavaHeadsetGlasses Auto
	Armor Property DT_GunnerBaseballCapBackwardsGasmask Auto
	Armor Property DT_GunnerBaseballCapBackwardsGasmaskHeadset Auto
	Armor Property DT_GunnerBaseballCapBackwardsGasmaskHeadsetLH Auto
	Armor Property DT_GunnerBaseballCapBackwardsGasmaskLH Auto
	Armor Property DT_GunnerBaseballCapBackwardsHeadset Auto
	Armor Property DT_GunnerBaseballCapBackwardsHeadsetLH Auto
	Armor Property DT_GunnerBaseballCapBackwardsLH Auto
	Armor Property DT_GunnerBaseballCapBalaclava Auto
	Armor Property DT_GunnerBaseballCapBalaclavaBackwards Auto
	Armor Property DT_GunnerBaseballCapBalaclavaBackwardsGlasses Auto
	Armor Property DT_GunnerBaseballCapBalaclavaGlasses Auto
	Armor Property DT_GunnerBaseballCapBalaclavaHeadset Auto
	Armor Property DT_GunnerBaseballCapBalaclavaHeadsetGlasses Auto
	Armor Property DT_GunnerBaseballCapCM Auto
	Armor Property DT_GunnerBaseballCapGasmask Auto
	Armor Property DT_GunnerBaseballCapGasmaskHeadset Auto
	Armor Property DT_GunnerBaseballCapGasmaskHeadsetLH Auto
	Armor Property DT_GunnerBaseballCapGasmaskLH Auto
	Armor Property DT_GunnerBaseballCapHeadset Auto
	Armor Property DT_GunnerBaseballCapHeadsetCM Auto
	Armor Property DT_GunnerBaseballCapHeadsetLH Auto
	Armor Property DT_GunnerBaseballCapLH Auto
	Armor Property DT_GunnerBeanie Auto
	Armor Property DT_GunnerBeanieGasmask Auto
	Armor Property DT_GunnerBeanieGasmaskHeadset Auto
	Armor Property DT_GunnerBeanieHeadset Auto
	Armor Property DT_GunnerBeret Auto
	Armor Property DT_GunnerBeretCommon Auto
	Armor Property DT_GunnerBeretCommonGasmask Auto
	Armor Property DT_GunnerBeretGasmask Auto
	Armor Property DT_GunnerBoonieHat Auto
	Armor Property DT_GunnerBoonieHatGasmask Auto
	Armor Property DT_GunnerBreacherHelmet Auto
	Armor Property DT_GunnerCap Auto
	Armor Property DT_GunnerCapGasmask Auto
	Armor Property DT_GunnerCombatHelmet Auto
	Armor Property DT_GunnerCombatHelmetBalaclava Auto
	Armor Property DT_GunnerCombatHelmetBalaclavaGlasses Auto
	Armor Property DT_GunnerCombatHelmetBalaclavaGoggles Auto
	Armor Property DT_GunnerCombatHelmetBalaclavaGogglesUp Auto
	Armor Property DT_GunnerCombatHelmetBalaclavaNVG Auto
	Armor Property DT_GunnerCombatHelmetBalaclavaNVGUp Auto
	Armor Property DT_GunnerCombatHelmetBandage Auto
	Armor Property DT_GunnerCombatHelmetFaceMask Auto
	Armor Property DT_GunnerCombatHelmetFaceMaskFatigues Auto
	Armor Property DT_GunnerCombatHelmetFaceMaskGoggles Auto
	Armor Property DT_GunnerCombatHelmetFaceMaskGogglesFatigues Auto
	Armor Property DT_GunnerCombatHelmetFaceMaskGogglesTransparent Auto
	Armor Property DT_GunnerCombatHelmetFaceMaskGogglesTransparentFatigues Auto
	Armor Property DT_GunnerCombatHelmetFaceMaskGogglesUp Auto
	Armor Property DT_GunnerCombatHelmetFaceMaskGogglesUpFatigues Auto
	Armor Property DT_GunnerCombatHelmetGasMask Auto
	Armor Property DT_GunnerCombatHelmetGoggles Auto
	Armor Property DT_GunnerCombatHelmetGogglesTransparent Auto
	Armor Property DT_GunnerCombatHelmetGogglesUp Auto
	Armor Property DT_GunnerCombatHelmetGogglesV2 Auto
	Armor Property DT_GunnerCombatHelmetMask Auto
	Armor Property DT_GunnerCombatHelmetMaskSkull Auto
	Armor Property DT_GunnerCombatHelmetMaskV2 Auto
	Armor Property DT_GunnerCombatHelmetMaskV2Skull Auto
	Armor Property DT_GunnerCombatHelmetNVG Auto
	Armor Property DT_GunnerCombatHelmetNVGUp Auto
	Armor Property DT_GunnerCombatHelmetRecon Auto
	Armor Property DT_GunnerCombatHelmetReconMK2 Auto
	Armor Property DT_GunnerCombatHelmetThermal Auto
	Armor Property DT_GunnerCombatHelmetThermalBalaclava Auto
	Armor Property DT_GunnerCombatHelmetThermalBalaclavaUp Auto
	Armor Property DT_GunnerCombatHelmetThermalUp Auto
	Armor Property DT_GunnerCombatHelmetVisor Auto
	Armor Property DT_GunnerCombatMask Auto
	Armor Property DT_GunnerCombatMaskSkull Auto
	Armor Property DT_GunnerCombatMaskSkullTransparent Auto
	Armor Property DT_GunnerCombatMaskTransparent Auto
	Armor Property DT_GunnerConscriptHelmet Auto
	Armor Property DT_GunnerEnforcerHelmet Auto
	Armor Property DT_GunnerEnforcerHelmetGasmask Auto
	Armor Property DT_GunnerEnforcerHelmetGasmaskLowered Auto
	Armor Property DT_GunnerEnforcerHelmetLowered Auto
	Armor Property DT_GunnerFaceMask Auto
	Armor Property DT_GunnerFaceMaskFatigues Auto
	Armor Property DT_GunnerFaceMaskLowered Auto
	Armor Property DT_GunnerFaceMaskLoweredFatigues Auto
	Armor Property DT_GunnerGasMask Auto
	Armor Property DT_GunnerGoggles Auto
	Armor Property DT_GunnerGogglesTransparent Auto
	Armor Property DT_GunnerHazmatSuit Auto
	Armor Property DT_GunnerHazmatSuitSkull Auto
	Armor Property DT_GunnerHeadset Auto
	Armor Property DT_GunnerHeadsetV2 Auto
	Armor Property DT_GunnerHeavyHelmet Auto
	Armor Property DT_GunnerHeavyHelmetV2 Auto
	Armor Property DT_GunnerHeavyHelmetVisor Auto
	Armor Property DT_GunnerHelmet Auto
	Armor Property DT_GunnerHelmetGoggles Auto
	Armor Property DT_GunnerHelmetGogglesUp Auto
	Armor Property DT_GunnerHelmetMask Auto
	Armor Property DT_GunnerHelmetMaskNoGoggles Auto
	Armor Property DT_GunnerHelmetMaskNoGogglesSkull Auto
	Armor Property DT_GunnerHelmetMaskV1Skull Auto
	Armor Property DT_GunnerLightHelmet Auto
	Armor Property DT_GunnerLightHelmetGoggles Auto
	Armor Property DT_GunnerLightHelmetGogglesUp Auto
	Armor Property DT_GunnerLightHelmetMask Auto
	Armor Property DT_GunnerMedicHelmet Auto
	Armor Property DT_GunnerMedicHelmetVisor Auto
	Armor Property DT_GunnerOperatorOutfitBaseballCap Auto
	Armor Property DT_GunnerOperatorOutfitHoodDown Auto
	Armor Property DT_GunnerOperatorOutfitHoodUpBeanie Auto
	Armor Property DT_GunnerOperatorOutfitMask Auto
	Armor Property DT_GunnerPilotHelmet Auto
	Armor Property DT_GunnerSpecOpsBeret Auto
	Armor Property DT_GunnerSpecOpsBeretMask Auto
	Armor Property DT_GunnerSpecOpsCombatHelmetCommander Auto
	Armor Property DT_GunnerSpecOpsCombatHelmetGasMask Auto
	Armor Property DT_GunnerSpecOpsCombatHelmetGasMaskV2 Auto
	Armor Property DT_GunnerSpecOpsCombatHelmetGoggles Auto
	Armor Property DT_GunnerSpecOpsCombatHelmetGogglesUp Auto
	Armor Property DT_GunnerSpecOpsGasMask Auto
	Armor Property DT_GunnerSpecOpsHeavyHelmet Auto
	Armor Property DT_GunnerSpecOpsMask Auto
	Armor Property DT_GunnerSupervisorCap Auto
	Armor Property DT_GunnerSurvivalistsHeadbandage Auto
EndGroup

Form Function F(int aiFormID)
	Return Game.GetFormFromFile(aiFormID, GunnerOutfitPack)
EndFunction

Armor Function Hat(int aiFormID)
	Return D.I(Assimilation_HatOnlyList, F(aiFormID)) as Armor
EndFunction

Armor Function Helmet(int aiFormID)
	Return D.I(Assimilation_HelmetOnlyList, F(aiFormID)) as Armor
EndFunction

Armor Function Glasses(int aiFormID)
	Return D.I(Assimilation_TheftSkipList, D.I(Assimilation_GlassesList, F(aiFormID))) as Armor
EndFunction

Armor Function GasMask(FormList akGMOWkList, int aiFormID)
	Return D.I(Assimilation_TheftSkipList, D.I(Assimilation_GasMaskList, F(aiFormID))) as Armor
EndFunction

Armor Function GlassesHat(int aiFormID)
	Return D.I(Assimilation_TheftSkipList, D.I(Assimilation_GlassesList, Hat(aiFormID))) as Armor
EndFunction

Armor Function GlassesHelmet(int aiFormID)
	Return D.I(Assimilation_TheftSkipList, D.I(Assimilation_GlassesList, Helmet(aiFormID))) as Armor
EndFunction

Armor Function GasMaskHat(FormList akGMOWkList, int aiFormID)
	Return D.I(Assimilation_TheftSkipList, D.I(Assimilation_GasMaskList, Hat(aiFormID))) as Armor
EndFunction

Armor Function GasMaskHelmet(FormList akGMOWkList, int aiFormID)
	Return D.I(Assimilation_TheftSkipList, D.I(Assimilation_GasMaskList, Helmet(aiFormID))) as Armor
EndFunction

Bool Function GetForms(FormList akGMOWkList)

	DT_GunnerBalaclavaHeadset = Hat(0x082164E9)
	DT_GunnerBalaclavaHeadsetGoggles = GlassesHat(0x082164E2)
	DT_GunnerBalaclavaHeadsetV2 = Hat(0x0830DFD4)
	DT_GunnerBalaclavaHeadsetV2Goggles = GlassesHat(0x0803808D)
	DT_GunnerBaseballCap = Hat(0x080090EA)
	DT_GunnerBaseballCapBackwards = Hat(0x081CDB5A)
	DT_GunnerBaseballCapBackwardsBalaclavaHeadset = Hat(0x08285560)
	DT_GunnerBaseballCapBackwardsBalaclavaHeadsetGlasses = GlassesHat(0x08285562)
	DT_GunnerBaseballCapBackwardsGasmask = GasMaskHat(akGMOWkList, 0x081DA853)
	DT_GunnerBaseballCapBackwardsGasmaskHeadset = GasMaskHat(akGMOWkList, 0x0828556E)
	DT_GunnerBaseballCapBackwardsGasmaskHeadsetLH = GasMaskHat(akGMOWkList, 0x08285570)
	DT_GunnerBaseballCapBackwardsGasmaskLH = GasMaskHat(akGMOWkList, 0x081DA855)
	DT_GunnerBaseballCapBackwardsHeadset = Hat(0x08285568)
	DT_GunnerBaseballCapBackwardsHeadsetLH = Hat(0x0828556C)
	DT_GunnerBaseballCapBackwardsLH = Hat(0x081D1FB0)
	DT_GunnerBaseballCapBalaclava = Hat(0x082164DA)
	DT_GunnerBaseballCapBalaclavaBackwards = Hat(0x082164DD)
	DT_GunnerBaseballCapBalaclavaBackwardsGlasses = GlassesHat(0x082164E0)
	DT_GunnerBaseballCapBalaclavaGlasses = GlassesHat(0x082164DC)
	DT_GunnerBaseballCapBalaclavaHeadset = Hat(0x0828555C)
	DT_GunnerBaseballCapBalaclavaHeadsetGlasses = GlassesHat(0x0828555E)
	DT_GunnerBaseballCapCM = Hat(0x08100BB6)
	DT_GunnerBaseballCapGasmask = GasMaskHat(akGMOWkList, 0x08151E0B)
	DT_GunnerBaseballCapGasmaskHeadset = GasMaskHat(akGMOWkList, 0x08285572)
	DT_GunnerBaseballCapGasmaskHeadsetLH = GasMaskHat(akGMOWkList, 0x08285574)
	DT_GunnerBaseballCapGasmaskLH = GasMaskHat(akGMOWkList, 0x08151E0D)
	DT_GunnerBaseballCapHeadset = Hat(0x08285564)
	DT_GunnerBaseballCapHeadsetCM = Hat(0x0828556A)
	DT_GunnerBaseballCapHeadsetLH = Hat(0x08285566)
	DT_GunnerBaseballCapLH = Hat(0x080090EC)
	DT_GunnerBeanie = Hat(0x0800D53B)
	DT_GunnerBeanieGasmask = GasMaskHat(akGMOWkList, 0x0801A245)
	DT_GunnerBeanieGasmaskHeadset = GasMaskHat(akGMOWkList, 0x0801A247)
	DT_GunnerBeanieHeadset = Hat(0x0800D53D)
	DT_GunnerBeret = Hat(0x0800D53B)
	DT_GunnerBeretCommon = Hat(0x08100BB3)
	DT_GunnerBeretCommonGasmask = GasMaskHat(akGMOWkList, 0x08151E13)
	DT_GunnerBeretGasmask = GasMaskHat(akGMOWkList, 0x08151E11)
	DT_GunnerBoonieHat = Hat(0x08100BB9)
	DT_GunnerBoonieHatGasmask = GasMaskHat(akGMOWkList, 0x08151E0F)
	DT_GunnerBreacherHelmet = GasMaskHelmet(akGMOWkList, 0x08026F40)
	DT_GunnerCap = Hat(0x0811A5E0)
	DT_GunnerCapGasmask = GasMaskHat(akGMOWkList, 0x08151E15)
	DT_GunnerCombatHelmet = Helmet(0x08100BA7)
	DT_GunnerCombatHelmetBalaclava = Helmet(0x082097DE)
	DT_GunnerCombatHelmetBalaclavaGlasses = GlassesHelmet(0x082097E0)
	DT_GunnerCombatHelmetBalaclavaGoggles = GlassesHelmet(0x08212087)
	DT_GunnerCombatHelmetBalaclavaGogglesUp = Helmet(0x082097E2)
	DT_GunnerCombatHelmetBalaclavaNVG = GlassesHelmet(0x082565BF)
	DT_GunnerCombatHelmetBalaclavaNVGUp = Helmet(0x082565C1)
	DT_GunnerCombatHelmetBandage = Helmet(0x082E78E6)
	DT_GunnerCombatHelmetFaceMask = Helmet(0x080DE90A)
	DT_GunnerCombatHelmetFaceMaskFatigues = Helmet(0x081740AC)
	DT_GunnerCombatHelmetFaceMaskGoggles = GlassesHelmet(0x08100BA1)
	DT_GunnerCombatHelmetFaceMaskGogglesFatigues = GlassesHelmet(0x0814955F)
	DT_GunnerCombatHelmetFaceMaskGogglesTransparent = GlassesHelmet(0x08100BA4)
	DT_GunnerCombatHelmetFaceMaskGogglesTransparentFatigues = GlassesHelmet(0x08149561)
	DT_GunnerCombatHelmetFaceMaskGogglesUp = Helmet(0x08100BB0)
	DT_GunnerCombatHelmetFaceMaskGogglesUpFatigues = Helmet(0x08149563)
	DT_GunnerCombatHelmetGasMask = GasMaskHelmet(akGMOWkList, 0x080090E4)
	DT_GunnerCombatHelmetGoggles = GlassesHelmet(0x080090D6)
	DT_GunnerCombatHelmetGogglesTransparent = GlassesHelmet(0x08100BBC)
	DT_GunnerCombatHelmetGogglesUp = Helmet(0x08100BBF)
	DT_GunnerCombatHelmetGogglesV2 = GlassesHelmet(0x080090D8)
	DT_GunnerCombatHelmetMask = Helmet(0x080090DA)
	DT_GunnerCombatHelmetMaskSkull = Helmet(0x08084E36)
	DT_GunnerCombatHelmetMaskV2 = Helmet(0x0805A309)
	DT_GunnerCombatHelmetMaskV2Skull = Helmet(0x08084E34)
	DT_GunnerCombatHelmetNVG = GlassesHelmet(0x082565C3)
	DT_GunnerCombatHelmetNVGUp = Helmet(0x082565C5)
	DT_GunnerCombatHelmetRecon = Helmet(0x08100BC8)
	DT_GunnerCombatHelmetReconMK2 = Helmet(0x08026F43)
	DT_GunnerCombatHelmetThermal = GlassesHelmet(0x082D678E)
	DT_GunnerCombatHelmetThermalBalaclava = Helmet(0x082D6794)
	DT_GunnerCombatHelmetThermalBalaclavaUp = Helmet(0x082D6796)
	DT_GunnerCombatHelmetThermalUp = Helmet(0x082D6790)
	DT_GunnerCombatHelmetVisor = Helmet(0x082966C3)
	DT_GunnerCombatMask = Helmet(0x08100BAA)
	DT_GunnerCombatMaskSkull = Helmet(0x08100BC2)
	DT_GunnerCombatMaskSkullTransparent = Helmet(0x08100BC5)
	DT_GunnerCombatMaskTransparent = Helmet(0x08100BAD)
	DT_GunnerConscriptHelmet = Helmet(0x08004C81)
	DT_GunnerEnforcerHelmet = Helmet(0x080090DC)
	DT_GunnerEnforcerHelmetGasmask = GasMaskHelmet(akGMOWkList, 0x08151E17)
	DT_GunnerEnforcerHelmetGasmaskLowered = Helmet(0x08151E19)
	DT_GunnerEnforcerHelmetLowered = Helmet(0x08100BCB)
	DT_GunnerFaceMask = Helmet(0x08078142)
	DT_GunnerFaceMaskFatigues = Helmet(0x080F82F1)
	DT_GunnerFaceMaskLowered = Helmet(0x080E2D5C)
	DT_GunnerFaceMaskLoweredFatigues = Helmet(0x080F82F3)
	DT_GunnerGasMask = GasMask(akGMOWkList, 0x080090EE)
	DT_GunnerGoggles = Glasses(0x0829AB19)
	DT_GunnerGogglesTransparent = Glasses(0x08044D83)
	DT_GunnerHazmatSuit = GasMaskHelmet(akGMOWkList, 0x08004C63)
	DT_GunnerHazmatSuitSkull = GasMaskHelmet(akGMOWkList, 0x08004C65)
	DT_GunnerHeadset = Hat(0x0829AB16)
	DT_GunnerHeadsetV2 = Hat(0x082C11F2)
	DT_GunnerHeavyHelmet = Helmet(0x080090E0)
	DT_GunnerHeavyHelmetV2 = Helmet(0x081CDB58)
	DT_GunnerHeavyHelmetVisor = Helmet(0x080090E2)
	DT_GunnerHelmet = Helmet(0x08015DF0)
	DT_GunnerHelmetGoggles = GlassesHelmet(0x082632C1)
	DT_GunnerHelmetGogglesUp = Helmet(0x082632C3)
	DT_GunnerHelmetMask = Helmet(0x08015DF4)
	DT_GunnerHelmetMaskNoGoggles = Helmet(0x08015DF6)
	DT_GunnerHelmetMaskNoGogglesSkull = Helmet(0x0814D9B8)
	DT_GunnerHelmetMaskV1Skull = Helmet(0x08015DF8)
	DT_GunnerLightHelmet = Helmet(0x0827885D)
	DT_GunnerLightHelmetGoggles = GlassesHelmet(0x08278860)
	DT_GunnerLightHelmetGogglesUp = Helmet(0x08278862)
	DT_GunnerLightHelmetMask = Helmet(0x082F8A35)
	DT_GunnerMedicHelmet = Helmet(0x08004C80)
	DT_GunnerMedicHelmetVisor = Helmet(0x08004C7E)
	DT_GunnerOperatorOutfitBaseballCap = Hat(0x082DF03A)
	DT_GunnerOperatorOutfitHoodDown = Hat(0x082F8A32)
	DT_GunnerOperatorOutfitHoodUpBeanie = Hat(0x082DF03C)
	DT_GunnerOperatorOutfitMask = Hat(0x082DF03E)
	DT_GunnerPilotHelmet = Helmet(0x080090DE)
	DT_GunnerSpecOpsBeret = Hat(0x08100BF0)
	DT_GunnerSpecOpsBeretMask = Hat(0x08100BEE)
	DT_GunnerSpecOpsCombatHelmetCommander = Helmet(0x081EFDF7)
	DT_GunnerSpecOpsCombatHelmetGasMask = GasMaskHelmet(akGMOWkList, 0x08100BE7)
	DT_GunnerSpecOpsCombatHelmetGasMaskV2 = GasMaskHelmet(akGMOWkList, 0x082B00AC)
	DT_GunnerSpecOpsCombatHelmetGoggles = GlassesHelmet(0x08100BE3)
	DT_GunnerSpecOpsCombatHelmetGogglesUp = Helmet(0x08100BE5)
	DT_GunnerSpecOpsGasMask = GasMask(akGMOWkList, 0x081DA859)
	DT_GunnerSpecOpsHeavyHelmet = Helmet(0x08100BDF)
	DT_GunnerSpecOpsMask = Hat(0x08100BEB)
	DT_GunnerSupervisorCap = Hat(0x080090E8)
	DT_GunnerSurvivalistsHeadbandage = Hat(0x082E3493)
	
	Return DT_GunnerBalaclavaHeadset && DT_GunnerBalaclavaHeadsetGoggles && DT_GunnerBalaclavaHeadsetV2 && DT_GunnerBalaclavaHeadsetV2Goggles && DT_GunnerBaseballCap && DT_GunnerBaseballCapBackwards && DT_GunnerBaseballCapBackwardsBalaclavaHeadset && DT_GunnerBaseballCapBackwardsBalaclavaHeadsetGlasses && 	DT_GunnerBaseballCapBackwardsGasmask && DT_GunnerBaseballCapBackwardsGasmaskHeadset && DT_GunnerBaseballCapBackwardsGasmaskHeadsetLH && 	DT_GunnerBaseballCapBackwardsGasmaskLH && DT_GunnerBaseballCapBackwardsHeadset && DT_GunnerBaseballCapBackwardsHeadsetLH && DT_GunnerBaseballCapBackwardsLH && DT_GunnerBaseballCapBalaclava && DT_GunnerBaseballCapBalaclavaBackwards && DT_GunnerBaseballCapBalaclavaBackwardsGlasses && DT_GunnerBaseballCapBalaclavaGlasses && DT_GunnerBaseballCapBalaclavaHeadset && DT_GunnerBaseballCapBalaclavaHeadsetGlasses && DT_GunnerBaseballCapCM && DT_GunnerBaseballCapGasmask && DT_GunnerBaseballCapGasmaskHeadset && DT_GunnerBaseballCapGasmaskHeadsetLH && DT_GunnerBaseballCapGasmaskLH && DT_GunnerBaseballCapHeadset && DT_GunnerBaseballCapHeadsetCM && DT_GunnerBaseballCapHeadsetLH && DT_GunnerBaseballCapLH && DT_GunnerBeanie && DT_GunnerBeanieGasmask && DT_GunnerBeanieGasmaskHeadset && DT_GunnerBeanieHeadset && DT_GunnerBeret && DT_GunnerBeretCommon && DT_GunnerBeretCommonGasmask && DT_GunnerBeretGasmask && DT_GunnerBoonieHat && DT_GunnerBoonieHatGasmask && DT_GunnerBreacherHelmet && DT_GunnerCap && DT_GunnerCapGasmask && DT_GunnerCombatHelmet && DT_GunnerCombatHelmetBalaclava && DT_GunnerCombatHelmetBalaclavaGlasses && DT_GunnerCombatHelmetBalaclavaGoggles && DT_GunnerCombatHelmetBalaclavaGogglesUp && DT_GunnerCombatHelmetBalaclavaNVG && DT_GunnerCombatHelmetBalaclavaNVGUp && DT_GunnerCombatHelmetBandage && DT_GunnerCombatHelmetFaceMask && DT_GunnerCombatHelmetFaceMaskFatigues && DT_GunnerCombatHelmetFaceMaskGoggles && DT_GunnerCombatHelmetFaceMaskGogglesFatigues && DT_GunnerCombatHelmetFaceMaskGogglesTransparent && DT_GunnerCombatHelmetFaceMaskGogglesTransparentFatigues && DT_GunnerCombatHelmetFaceMaskGogglesUp && DT_GunnerCombatHelmetFaceMaskGogglesUpFatigues && DT_GunnerCombatHelmetGasMask && DT_GunnerCombatHelmetGoggles && DT_GunnerCombatHelmetGogglesTransparent && DT_GunnerCombatHelmetGogglesUp && DT_GunnerCombatHelmetGogglesV2 && DT_GunnerCombatHelmetMask && DT_GunnerCombatHelmetMaskSkull && DT_GunnerCombatHelmetMaskV2 && DT_GunnerCombatHelmetMaskV2Skull && DT_GunnerCombatHelmetNVG && DT_GunnerCombatHelmetNVGUp && DT_GunnerCombatHelmetRecon && DT_GunnerCombatHelmetReconMK2 && DT_GunnerCombatHelmetThermal && DT_GunnerCombatHelmetThermalBalaclava && DT_GunnerCombatHelmetThermalBalaclavaUp && DT_GunnerCombatHelmetThermalUp && DT_GunnerCombatHelmetVisor && DT_GunnerCombatMask && DT_GunnerCombatMaskSkull && DT_GunnerCombatMaskSkullTransparent && DT_GunnerCombatMaskTransparent && DT_GunnerConscriptHelmet && DT_GunnerEnforcerHelmet && DT_GunnerEnforcerHelmetGasmask && DT_GunnerEnforcerHelmetGasmaskLowered && DT_GunnerEnforcerHelmetLowered && DT_GunnerFaceMask && DT_GunnerFaceMaskFatigues && DT_GunnerFaceMaskLowered && DT_GunnerFaceMaskLoweredFatigues && DT_GunnerGasMask && DT_GunnerGoggles && DT_GunnerGogglesTransparent && DT_GunnerHazmatSuit && DT_GunnerHazmatSuitSkull && DT_GunnerHeadset && DT_GunnerHeadsetV2 && DT_GunnerHeavyHelmet && DT_GunnerHeavyHelmetV2 && DT_GunnerHeavyHelmetVisor && DT_GunnerHelmet && DT_GunnerHelmetGoggles && DT_GunnerHelmetGogglesUp && DT_GunnerHelmetMask && DT_GunnerHelmetMaskNoGoggles && DT_GunnerHelmetMaskNoGogglesSkull && DT_GunnerHelmetMaskV1Skull && DT_GunnerLightHelmet && DT_GunnerLightHelmetGoggles && DT_GunnerLightHelmetGogglesUp && DT_GunnerLightHelmetMask && DT_GunnerMedicHelmet && DT_GunnerMedicHelmetVisor && DT_GunnerOperatorOutfitBaseballCap && DT_GunnerOperatorOutfitHoodDown && DT_GunnerOperatorOutfitHoodUpBeanie && DT_GunnerOperatorOutfitMask && DT_GunnerPilotHelmet && DT_GunnerSpecOpsBeret && DT_GunnerSpecOpsBeretMask && DT_GunnerSpecOpsCombatHelmetCommander && DT_GunnerSpecOpsCombatHelmetGasMask && DT_GunnerSpecOpsCombatHelmetGasMaskV2 && DT_GunnerSpecOpsCombatHelmetGoggles && DT_GunnerSpecOpsCombatHelmetGogglesUp && DT_GunnerSpecOpsGasMask && DT_GunnerSpecOpsHeavyHelmet && DT_GunnerSpecOpsMask && DT_GunnerSupervisorCap && DT_GunnerSurvivalistsHeadbandage
EndFunction