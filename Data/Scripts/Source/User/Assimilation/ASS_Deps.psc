Scriptname Assimilation:ASS_Deps extends Quest
	{Mod dependencies}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
	Assimilation:ASS_Deps_Agony Property ASS_Deps_Agony Auto Const Mandatory
	Assimilation:ASS_Deps_AN76 Property ASS_Deps_AN76 Auto Const Mandatory
	Assimilation:ASS_Deps_GasMasksOfTheWasteland Property ASS_Deps_GasMasksOfTheWasteland Auto Const Mandatory
	Assimilation:ASS_Deps_GlassesGalore Property ASS_Deps_GlassesGalore Auto Const Mandatory
	Assimilation:ASS_Deps_MilitarizedMinutemen Property ASS_Deps_MilitarizedMinutemen Auto Const Mandatory
	Assimilation:ASS_Deps_TrueStorms Property ASS_Deps_TrueStorms Auto Const Mandatory
	Assimilation:ASS_Deps_CWSS Property ASS_Deps_CWSS Auto Const Mandatory
	Assimilation:ASS_Deps_POTC Property ASS_Deps_POTC Auto Const Mandatory
	Assimilation:ASS_Deps_RealHandcuffs Property ASS_Deps_RealHandcuffs Auto Const Mandatory
	Assimilation:ASS_Deps_DeviousDevices Property ASS_Deps_DeviousDevices Auto Const Mandatory
	Assimilation:ASS_Deps_GunnerOutfitPack Property ASS_Deps_GunnerOutfitPack Auto Const Mandatory
EndGroup

Group GameAssets
	MiscObject Property Soap Auto Const Mandatory
		{Soap}
EndGroup

Group ModAssets
	FormList Property Assimilation_GasMaskList Auto Mandatory
		{Gas Masks}
	FormList Property Assimilation_TheftSkipList Auto Mandatory
		{items skipped during theft}
	FormList Property Assimilation_GlassesList Auto Mandatory
		{Glasses}
	FormList Property Assimilation_SmokingList Auto Mandatory
		{Smoking}
EndGroup

Group PluginNames
	String Property OverlayFramework = "INVB_OverlayFramework.esp" AutoReadOnly
		{Random Overlay Framework by Invictusblade}
	String Property DeviousDevices = "Devious Devices.esm" AutoReadOnly
		{Devious Devices by Kmy}
	String Property AdvancedAnimationFramework = "AAF.esm" AutoReadOnly
		{Advanced Animation Framework by Dagobaking}
	String Property GlassesGalore = "Glasses Galore.esp" AutoReadOnly
		{Glasses Galore by Jyasu}
	String Property MilitarizedMinutemen = "MilitarizedMinutemen.esp" AutoReadOnly
		{Militarized Minutemen by Corvalho1}
	String Property AAFViolate = "AAF_Violate.esp" AutoReadOnly
		{AAF Violate by EgoBallistic}
	String Property GetDirty = "GetDirty.esp" AutoReadOnly
		{Get Dirty by 7StarC}
	String Property GasMasksOfTheWasteland = "Gas Masks of the Wasteland.esp" AutoReadOnly
		{Fallout 2287 - Gas Masks of the Wasteland by D1v1ne122}
	String Property RealHandcuffs = "RealHandcuffs.esp" AutoReadOnly
		{Real Handcuffs by Kharos}
	String Property HarnessWardrobe = "Harness-calyps.esp" AutoReadOnly
		{Harness Wardrobe by Calyps}
	String Property Agony = "MK_Agony.esp" AutoReadOnly
		{Agony by MK}
	String Property HumanSuperMutantArmor = "HumanSuperMutantArmor.esp" AutoReadOnly
		{Wearable Super Mutant Armor by borjoyzee}
	String Property AdvancedNeeds2Gasmasks = "AdvancedNeeds2_Expansion_05_Gasmasks.esp" AutoReadOnly
		{Advanced Needs 2 Gasmasks Expansion by Flashy}
	String Property AdvancedNeeds76 = "Flashy_PersonalEssentials.esp" AutoReadOnly
		{Advanced Needs 76 by Flashy}
	String Property TrueStorms = "TrueStormsFO4.esm" AutoReadOnly
		{True Storms by fadingsignal}
	String Property TrueStormsFH = "TrueStormsFO4-FarHarbor.esp" AutoReadOnly
		{True Storms Far Harbor by fadingsignal}
	String Property TrueStormsNW = "TrueStormsFO4-NukaWorld.esp" AutoReadOnly
		{True Storms Nuka World by fadingsignal}
	String Property TrueStormsNWFH = "TrueStormsFO4-NukaWorld-FH-Compat.esp" AutoReadOnly
		{True Storms Far Harbor & Nuka World by fadingsignal}
	String Property CombatStrip = "CombatStripLite.esp" AutoReadOnly
		{Combat Strip by twistedtrebla}
	String Property TatsAfterRape = "TatsAfterRape.esp" AutoReadOnly
		{Tats After Rape by twistedtrebla}
	String Property CombatStalkers = "SKKCombatStalkers.esp" AutoReadOnly
		{Combat Stalkers by SKK}
	String Property CBBE = "CBBE.esp" AutoReadOnly
		{Caliente's Beautiful Bodies Enhancer by Caliente}
	String Property FusionGirl = "FusionGirl.esp" AutoReadOnly
		{FusionGirl by ZaZ and TheBottomhoodOfSteel}
	String Property LooksMenu = "LooksMenu.esp" AutoReadOnly
		{LooksMenu by expired6978}
	String Property BoundInPublic = "BoundInPublic.esp" AutoReadOnly
		{Bound In Public by TwistedTrebla}
	String Property CWSS = "CWSS Redux.esp" AutoReadOnly
		{CWSS by Steve40}
	String Property POTC = "dcc-bp-lol.esp" AutoReadOnly
		{Plugs of the Commonwealth by darkconsole}
	String Property SexAttributes = "FPAttributes.esp" AutoReadOnly
		{Sex Attributes by twistedtrebla}
	String Property FamilyPlanning = "FP_FamilyPlanningEnhanced.esp" AutoReadOnly
		{Family Planning by Chosen Clue, Ego Ballistic, Invictusblade}
	String Property ScriptedFaceTints = "SFT.esp" AutoReadOnly
		{Scripted Face Tints by lee3310}
	String Property WolfGlasses = "KaoruWolfGlasses.esp" AutoReadOnly
		{Wolf Glasses by NotSiouxsie}
	String Property GunnerOutfitPack = "DT_GunnerOutfitPack.esp" AutoReadOnly
		{Gunner Outfit Pack by Defalt the Fixer}
	String Property SmokeableCigars = "Smoke-able Cigars.esp" AutoReadOnly
		{Smokeable Cigars by Flip777}

	String[] Property sPluginNames Auto Const Mandatory
		{List of plugin names}
	String[] Property sFO4StringUtilsNames Auto Const Mandatory
		{List of supported FO4StringUtils DLL names}
EndGroup

Group OverlayFramework
	Bool Property bOverlayApplied Auto
		{Whether the Random Overlay Framework has been applied}
	Quest Property OverlayFrameworkQuest Auto
		{Random Overlay Framework that gives a set of Overlays}
	Quest Property OverlayFrameworkKeywordRemoverQuest Auto
		{Random Overlay Framework that clears the keyword that prevents new Overlays}
EndGroup

Group AdvancedAnimationFramework
	Keyword Property AAF_ActorBusy Auto
		{Advanced Animation Framework keyword for whether an actor is busy in an AAF animation}
EndGroup

Group Agony
	Potion Property MK_FirstAidKit Auto
	Potion Property MK_SurgeryKit Auto
EndGroup

Group AAFViolate
	Faction Property SexFaction Auto
		{AAF Violate keyword for whether an actor is busy with AAF Violate}
EndGroup

Group GasMasksOfTheWasteland
	Potion Property GasMask_GearFilter Auto
	FormList Property GasMask_List Auto
	FormList Property GasMask_List_Children Auto
EndGroup

Group AdvancedNeeds76
	Weapon Property Flashy_Weapon_Hatchet Auto
	Weapon Property Flashy_Weapon_Wrench Auto
EndGroup

Group CombatStrip
	GlobalVariable Property VCSL_DamageLevel Auto
	Armor Property CSL_Body Auto
	Armor Property CSL_Chest Auto
	Armor Property CSL_Head Auto
	Armor Property CSL_LArm Auto
	Armor Property CSL_LLeg Auto
	Armor Property CSL_RArm Auto
	Armor Property CSL_RLeg Auto
EndGroup

Group CombatStalkers
	Faction Property SKK_CSHostileFaction Auto
	Faction Property SKK_CSPlayerFaction Auto
	Faction Property SKK_CSVertibirdFaction Auto
EndGroup

Group BoundInPublic
	Quest Property BIP_BoundQuest Auto
EndGroup

Group SexAttributes
	Perk Property SexAttributes_Perk_Slut Auto
	Perk Property SexAttributes_Perk_Desperate Auto
	Quest Property SexAttributes_Quest_Main Auto
	ScriptObject Property SexAttributes_Script_Main Auto
EndGroup

Group FamilyPlanning
	Faction Property PreggoFaction Auto
EndGroup

Group ScriptedFaceTints
	ScriptObject Property SFT_Script Auto
EndGroup

Group WolfGlasses
	Armor Property ClothesInoueWolf01 Auto
EndGroup

Group SmokeableCigars
	Potion Property AA_Cigar Auto
	Potion Property AA_Cigarette Auto
	Potion Property AA_CigarSF Auto
	Potion Property AA_Joint Auto
	Keyword Property AA_ObjectTypeSmoking Auto
EndGroup

; ========================================

Struct Plugin
	String pName
	Bool pInstalled
EndStruct

Plugin[] plugins
String[] foundPlugins
String[] missingPlugins

Form Function F(Int i, String s)
	Return Game.GetFormFromFile(i, s) 
EndFunction

Plugin Function NewPlugin(String asName, Bool abInstalled)
	Plugin p = new Plugin
	p.pName = asName
	p.pInstalled = abInstalled
	LogInstalled(asName, abInstalled)
	Return p
EndFunction

Bool Function LogInstalled(String asName, Bool abInstalled)
	If abInstalled
		foundPlugins.Add(asName)
	Else
		missingPlugins.Add(asName)
	EndIf
	Return abInstalled
EndFunction

Bool Function IsInstalled(String asName)
	Int i = 0
	While i < plugins.Length
		If plugins[i].pName == asName
			Return plugins[i].pInstalled
		EndIf
		i += 1
	EndWhile
	Return false
EndFunction

Bool Function UpdatePlugin(String asName, Bool abInstalled)
	Int i = 0
	While i < plugins.Length
		If plugins[i].pName == asName
			plugins[i].pInstalled = abInstalled
			Return LogInstalled(asName, abInstalled)
		EndIf
		i += 1
	EndWhile
	Return LogInstalled(asName, abInstalled)
EndFunction

Form Function I(FormList akList, Form akForm)
	Return Inject(akList, akForm)
EndFunction

Form Function Inject(FormList akList, Form akForm)
	If akForm != None && akList != None && !akList.HasForm(akForm)
		akList.AddForm(akForm)
	EndIf
	Return akForm
EndFunction

FormList Function InjectList(FormList akDestList, FormList akSourceList)
	If akDestList == None || akSourceList == None
		Return None
	EndIf
	Int n = akSourceList.GetSize()
	Int i = 0
	While i < n
		If Inject(akDestList, akSourceList.GetAt(i)) == None
			Return None
		EndIf
		i += 1
	EndWhile
	Return akSourceList
EndFunction

Function RefreshOnInit()
	Refresh()
EndFunction

Function RefreshOnLoad()
	Refresh()
EndFunction

Function Update()
	; nothing to do
EndFunction

Function Refresh()
	ASS_Util.Debug("Refreshing plug-in dependencies")

	foundPlugins = new String[0]
	missingPlugins = new String[0]

	plugins = new Plugin[0]
	Int i = 0
	While i < sPluginNames.Length
		plugins.Add(NewPlugin(sPluginNames[i], Game.IsPluginInstalled(sPluginNames[i])))
		i += 1
	EndWhile

	UpdatePlugin(OverlayFramework, GetOverlayFrameworkForms())
	UpdatePlugin(DeviousDevices, GetDeviousDevicesForms())
	UpdatePlugin(AdvancedAnimationFramework, GetAdvancedAnimationFrameworkForms())
	UpdatePlugin(AAFViolate, GetAAFViolateForms())
	UpdatePlugin(RealHandcuffs, GetRealHandcuffsForms())
	UpdatePlugin(GlassesGalore, GetGlassesGaloreForms())
	UpdatePlugin(WolfGlasses, GetWolfGlassesForms())
	UpdatePlugin(SmokeableCigars, GetSmokeableCigarsForms())

	UpdatePlugin(GasMasksOfTheWasteland, GetGasMasksOfTheWastelandForms())   ; must update before MilitarizedMinutemen
	UpdatePlugin(MilitarizedMinutemen, GetMilitarizedMinutemenForms())
	UpdatePlugin(GunnerOutfitPack, GetGunnerOutfitPackForms())

	UpdatePlugin(GetDirty, GetGetDirtyForms())
	UpdatePlugin(Agony, GetAgonyForms())
	UpdatePlugin(AdvancedNeeds76, GetAdvancedNeeds76Forms())
	UpdatePlugin(TrueStorms, GetTrueStormsForms())
	UpdatePlugin(CombatStrip, GetCombatStripForms())
	UpdatePlugin(CombatStalkers, GetCombatStalkersForms())
	UpdatePlugin(BoundInPublic, GetBoundInPublicForms())
	UpdatePlugin(CWSS, GetCWSSForms())
	UpdatePlugin(POTC, GetPOTCForms())
	UpdatePlugin(SexAttributes, GetSexAttributesForms())
	UpdatePlugin(FamilyPlanning, GetFamilyPlanningForms())
	UpdatePlugin(ScriptedFaceTints, GetSFTForms())

	ASS_Util.Debug("Found " + foundPlugins.Length + " plug-ins: " + foundPlugins)
	ASS_Util.Debug("Missing " + missingPlugins.Length + " plug-ins: " + missingPlugins)
	ASS_Util.Debug("Refreshed plug-in dependencies")
EndFunction

; ========================================

String[] Function GetF4SEPluginsLoaded(String[] p)
	String s
	String[] x = new String[0]
	Int i = 0
	While i < p.Length
		s = " F4SE PLUG-IN: " + p[i]
		If F4SE.GetPluginVersion(p[i]) != -1
			x.Add(p[i])
			s = "FOUND" + s
		Else
			S = "MISSING" + s
		EndIf
		ASS_Util.Debug(s)
		i += 1
	EndWhile
	Return x
EndFunction

String[] Function GetFO4StringUtilsPluginsLoaded()
	Return GetF4SEPluginsLoaded(sFO4StringUtilsNames)
EndFunction

Bool Function IsFO4StringUtilsInstalled()
	Return GetFO4StringUtilsPluginsLoaded().Length > 0
EndFunction

; ========================================

Bool Function IsSFTAvailable()
	Return IsInstalled(ScriptedFaceTints)
EndFunction

Bool Function GetSFTForms()
	SFT_Script = Game.GetFormFromFile(0x8A, ScriptedFaceTints).CastAs("SFT:SFT_API")
	Return SFT_Script != None
EndFunction

Bool Function HasTint(String asTint, Actor akActor = None)
	If !IsSFTAvailable()
		Return false
	EndIf
	Var[] Params = new Var[2]
	Params[0] = asTint
	Params[1] = akActor
	Return SFT_Script.CallFunction("HasHeadPart", Params)
EndFunction

Bool Function ApplyTintIfNeeded(String asCategory, String asTint, Actor akActor = None)
	If !IsSFTAvailable()
		Return false
	EndIf
	Var[] Params = new Var[3]
	Params[0] = asCategory
	Params[1] = asTint
	Params[2] = akActor
	Return SFT_Script.CallFunction("ApplyHeadPartIfNone", Params)
EndFunction

Bool Function RemoveTint(String asTint, Actor akActor = None)
	If !IsSFTAvailable()
		Return false
	EndIf
	Var[] Params = new Var[2]
	Params[0] = asTint
	Params[1] = akActor
	Return SFT_Script.CallFunction("RemoveHeadPart", Params)
EndFunction

; ========================================

Bool Function IsFamilyPlanningAvailable()
	Return IsInstalled(FamilyPlanning)
EndFunction

Bool Function GetFamilyPlanningForms()
	PreggoFaction = Game.GetFormFromFile(0x1000FA8, FamilyPlanning) as Faction 
	Return PreggoFaction != None
EndFunction

Bool Function IsPregnant(Actor a)
	Return IsFamilyPlanningAvailable() && a.IsInFaction(PreggoFaction)
EndFunction

; ========================================

Bool Function IsCBBEAvailable()
	Return IsInstalled(CBBE)
EndFunction

Bool Function IsFusionGirlAvailable()
	Return IsInstalled(FusionGirl)
EndFunction

Bool Function IsLooksMenuAvailable()
	Return IsInstalled(LooksMenu)
EndFunction

; ========================================

Bool Function IsOverlayFrameworkAvailable()
	Return IsInstalled(OverlayFramework)
EndFunction

Bool Function GetOverlayFrameworkForms()
	OverlayFrameworkQuest = F(0x07000DE8, OverlayFramework) as Quest
	OverlayFrameworkKeywordRemoverQuest = F(0x07000DEB, OverlayFramework) as Quest
	Return OverlayFrameworkQuest && OverlayFrameworkKeywordRemoverQuest
EndFunction

Function RemovePlayerKeyword()
	If IsOverlayFrameworkAvailable()
		If OverlayFrameworkKeywordRemoverQuest != None
			ASS_Util.DetailedDebug("Call OverlayFrameworkKeywordRemoverQuest.GiveMyselfStuff")
			Var[] kArgs = new Var[0]
			OverlayFrameworkKeywordRemoverQuest.CallFunction("GiveMyselfStuff", kArgs)
		EndIf
	EndIf
EndFunction

Bool Function GivePlayerRandomOverlays()
	If IsOverlayFrameworkAvailable() && !bOverlayApplied
		If OverlayFrameworkQuest != None
			ASS_Util.DetailedDebug("Call OverlayFrameworkQuest.GiveMyselfStuff")
			Var[] kArgs = new Var[0]
			OverlayFrameworkQuest.CallFunction("GiveMyselfStuff", kArgs)
			bOverlayApplied = true
		EndIf
		Return true
	EndIf
	Return false
EndFunction

; ========================================

Bool Function IsDeviousDevicesAvailable()
	Return IsInstalled(DeviousDevices)
EndFunction

Bool Function GetDeviousDevicesForms()
	Return ASS_Deps_DeviousDevices.GetForms()
EndFunction

Bool Function IsWearingCollar(Actor a)
	Return IsDeviousDevicesAvailable() && ASS_Deps_DeviousDevices.IsWearingCollar(a)
EndFunction

Bool Function IsWearingGag(Actor a)
	Return IsDeviousDevicesAvailable() && ASS_Deps_DeviousDevices.IsWearingGag(a)
EndFunction

Bool Function IsWearingBlindfold(Actor a)
	Return IsDeviousDevicesAvailable() && ASS_Deps_DeviousDevices.IsWearingBlindfold(a)
EndFunction

Bool Function IsWearingChastity(Actor a)
	Return IsDeviousDevicesAvailable() && ASS_Deps_DeviousDevices.IsWearingChastity(a)
EndFunction

Bool Function IsWearingWristCuffs(Actor a)
	Return IsDeviousDevicesAvailable() && ASS_Deps_DeviousDevices.IsWearingWristCuffs(a)
EndFunction

Bool Function IsWearingLegCuffs(Actor a)
	Return IsDeviousDevicesAvailable() && ASS_Deps_DeviousDevices.IsWearingLegCuffs(a)
EndFunction

Bool Function IsWearingCuffs(Actor a)
	Return IsWearingWristCuffs(a) || IsWearingLegCuffs(a)
EndFunction

Bool Function IsWearingDeviousDevicesOnBody(Actor a)
	Return IsDeviousDevicesAvailable() && ASS_Deps_DeviousDevices.IsWearingDeviousDevicesOnBody(a)
EndFunction

Bool Function IsWearingDeviousDevicesOnHead(Actor a)
	Return IsDeviousDevicesAvailable() && (IsWearingGag(a) || IsWearingBlindfold(a))
EndFunction

Bool Function IsWearingDeviousDevices(Actor a)
	Return IsWearingDeviousDevicesOnHead(a) || IsWearingDeviousDevicesOnBody(a)
EndFunction

Bool Function IsDeviousDevice(Armor a)
	Return ASS_Deps_DeviousDevices.IsDeviousDevice(a)
EndFunction

; ========================================

Bool Function IsRealHandcuffsAvailable()
	Return IsInstalled(RealHandcuffs)
EndFunction

Bool Function GetRealHandcuffsForms()
	Return ASS_Deps_RealHandcuffs.GetForms()
EndFunction

Bool Function IsRealHandcuffsItem(Armor a)
	Return IsRealHandcuffsAvailable() && ASS_Deps_RealHandcuffs.IsItemRH(a)
EndFunction

Bool Function IsWearingRealHandcuffs(Actor akActor)
	Return IsRealHandcuffsAvailable() && ASS_Deps_RealHandcuffs.IsWearingHandcuffs(akActor)
EndFunction

Bool Function IsWearingRealHandcuffsShockCollar(Actor akActor)
	Return IsRealHandcuffsAvailable() && ASS_Deps_RealHandcuffs.IsWearingShockCollar(akActor)
EndFunction

ObjectReference Function GetWornRealHandcuffsShockCollar(Actor akActor)
	Return ASS_Deps_RealHandcuffs.GetWornShockCollar(akActor)
EndFunction

ObjectReference Function EquipRealHandcuffs(Actor akActor, Actor akPartner)
	If IsRealHandcuffsAvailable() && !IsWearingRealHandcuffs(akActor) && !IsWearingWristCuffs(akActor)
		Return ASS_Deps_RealHandcuffs.EquipHandcuffs(akActor, akPartner)
	EndIf
	Return None
EndFunction

ObjectReference Function EquipShockCollar(Actor akActor, ObjectReference akContainerNote)
	If IsRealHandcuffsAvailable() && !IsWearingRealHandcuffsShockCollar(akActor) && !IsWearingCollar(akActor)
		Return ASS_Deps_RealHandcuffs.EquipShockCollar(akActor, akContainerNote)
	EndIf
	Return None
EndFunction

ObjectReference Function GiveShockCollarRemote(Actor akActor)
	If IsRealHandcuffsAvailable()
		Return ASS_Deps_RealHandcuffs.GiveRHShockCollarRemote(akActor)
	EndIf
	Return None
EndFunction

Bool Function TriggerShockCollar(Actor akActor, Actor akTarget, Int aiCount = 1)
	If IsWearingRealHandcuffsShockCollar(akTarget)
		Return ASS_Deps_RealHandcuffs.TriggerShockCollar(akActor, akTarget, aiCount)
	EndIf
	Return false
EndFunction

; ========================================

Bool Function IsAdvancedAnimationFrameworkAvailable()
	Return IsInstalled(AdvancedAnimationFramework)
EndFunction

Bool Function GetAdvancedAnimationFrameworkForms()
	AAF_ActorBusy = F(0x0700915A, AdvancedAnimationFramework) as Keyword
	Return AAF_ActorBusy
EndFunction

; ========================================

Bool Function IsAAFViolateAvailable()
	Return IsInstalled(AAFViolate)
EndFunction

Bool Function GetAAFViolateForms()
	SexFaction = F(0x08002E14, AAFViolate) as Faction
	Return SexFaction
EndFunction

Bool Function IsAnyActorBusy(Actor[] akActors)
	Int i = 0
	While i < akActors.Length
		If akActors[i] != None && IsActorBusy(akActors[i])
			Return true
		EndIf
		i += 1
	EndWhile
	Return false
EndFunction

Bool Function IsActorBusy(Actor akActor)
	If !IsAdvancedAnimationFrameworkAvailable()
		Return false
	EndIf
	If akActor.HasKeyword(AAF_ActorBusy)
		Return true
	EndIf
	If !IsAAFViolateAvailable()
		Return false
	EndIf
	If akActor.IsInFaction(SexFaction)
		Return true
	EndIf
	Return false
EndFunction

Bool Function IsPlayerBusy()
	Return IsActorBusy(Game.GetPlayer())
EndFunction

; ========================================

Bool Function IsGlassesGaloreAvailable()
	Return IsInstalled(GlassesGalore)
EndFunction

Bool Function GetGlassesGaloreForms()
	Return ASS_Deps_GlassesGalore.GetForms()
EndFunction

Bool Function IsWolfGlassesAvailable()
	Return IsInstalled(WolfGlasses)
EndFunction

Bool Function GetWolfGlassesForms()
	ClothesInoueWolf01 = Inject(Assimilation_TheftSkipList, Inject(Assimilation_GlassesList, F(0x01000F99, WolfGlasses))) as Armor
	Return ClothesInoueWolf01
EndFunction

Bool Function IsSmokeableCigarsAvailable()
	Return IsInstalled(SmokeableCigars)
EndFunction

Bool Function GetSmokeableCigarsForms()
	AA_Cigar = Inject(Assimilation_SmokingList, F(0x01000F9D, SmokeableCigars)) as Potion
	AA_Cigarette = Inject(Assimilation_SmokingList, F(0x01001EDE, SmokeableCigars)) as Potion
	AA_CigarSF = Inject(Assimilation_SmokingList, F(0x0100E4CA, SmokeableCigars)) as Potion
	AA_Joint = Inject(Assimilation_SmokingList, F(0x01002E3B, SmokeableCigars)) as Potion
	AA_ObjectTypeSmoking = F(0x0100C658, SmokeableCigars) as Keyword
	Return AA_Cigar && AA_Cigarette && AA_CigarSF && AA_Joint && AA_ObjectTypeSmoking
EndFunction

Bool Function IsSmokingForm(Form akForm)
	Return IsSmokeableCigarsAvailable() && akForm != None && (akForm.HasKeyword(AA_ObjectTypeSmoking) || Assimilation_SmokingList.HasForm(akForm))
EndFunction

; ========================================

Bool Function IsSexAttributesAvailable()
	Return IsInstalled(SexAttributes)
EndFunction

Bool Function GetSexAttributesForms()
	SexAttributes_Perk_Slut = F(0x1019452, SexAttributes) as Perk
	SexAttributes_Perk_Desperate = F(0x101A38C, SexAttributes) as Perk
	SexAttributes_Quest_Main = F(0x00000F99, SexAttributes) as Quest
	If SexAttributes_Quest_Main == None
		SexAttributes_Script_Main = None
		Return False
	EndIf
	SexAttributes_Script_Main = SexAttributes_Quest_Main.CastAs("FPA:FPA_Main")
	Return SexAttributes_Perk_Slut && SexAttributes_Perk_Desperate && SexAttributes_Quest_Main && SexAttributes_Script_Main
EndFunction

Bool Function IsSlut(Actor a)
	Return IsSexAttributesAvailable() && a != None && a.HasPerk(SexAttributes_Perk_Slut)
EndFunction

Bool Function IsDesperate(Actor a)
	Return IsSexAttributesAvailable() && a != None && a.HasPerk(SexAttributes_Perk_Desperate)
EndFunction

; for player, range 0-100, positive=increase, negative=decrease
Function ModifySelfEsteem(Int i)
	ModifySexAttribute("ModifySelfEsteem", i)
EndFunction

; for player, range 0-100, positive=increase, negative=decrease
Function ModifyWillpower(Int i)
	ModifySexAttribute("ModifyWillpower", i)
EndFunction

Function ModifySexAttribute(String s, Int i)
	If IsSexAttributesAvailable()
		var[] v = new var[1]
		v[0] = i
		SexAttributes_Script_Main.CallFunction(s, v)
	EndIf
EndFunction

; ========================================

Bool Function IsGasMasksOfTheWastelandAvailable()
	Return IsInstalled(GasMasksOfTheWasteland)
EndFunction

Bool Function GetGasMasksOfTheWastelandForms()
	GasMask_GearFilter = F(0x07002E2E, GasMasksOfTheWasteland) as Potion
	GasMask_List = F(0x0700F4D9, GasMasksOfTheWasteland) as FormList
	GasMask_List_Children = F(0x0700A883, GasMasksOfTheWasteland) as FormList

	Return ASS_Deps_GasMasksOfTheWasteland.GetForms()
EndFunction

; ========================================

Bool Function IsMilitarizedMinutemenAvailable()
	Return IsInstalled(MilitarizedMinutemen)
EndFunction

Bool Function GetMilitarizedMinutemenForms()
	Return ASS_Deps_MilitarizedMinutemen.GetForms(GasMask_List)
EndFunction

Bool Function IsGunnerOutfitPackAvailable()
	Return IsInstalled(GunnerOutfitPack)
EndFunction

Bool Function GetGunnerOutfitPackForms()
	Return ASS_Deps_GunnerOutfitPack.GetForms(GasMask_List)
EndFunction

; ========================================

Bool Function GetGetDirtyForms()
	If IsInstalled(GetDirty)
		Inject(Assimilation_TheftSkipList, Soap)
		Return true
	EndIf
	Return false
EndFunction

Bool Function IsGetDirtyAvailable()
	Return IsInstalled(GetDirty)
EndFunction

; ========================================

Bool Function IsAgonyAvailable()
	Return IsInstalled(Agony)
EndFunction

Bool Function GetAgonyForms()
	MK_FirstAidKit = F(0x0700A05C, Agony) as Potion
	MK_SurgeryKit = F(0x07007275, Agony) as Potion

	Return ASS_Deps_Agony.GetForms()
EndFunction

; ========================================

Bool Function IsAdvancedNeeds2GasmasksAvailable()
	Return IsInstalled(AdvancedNeeds2Gasmasks)
EndFunction

Bool Function IsAdvancedNeeds76Available()
	Return IsInstalled(AdvancedNeeds76)
EndFunction

Bool Function GetAdvancedNeeds76Forms()
	Flashy_Weapon_Hatchet = F(0x0700e77c, AdvancedNeeds76) as Weapon
	Flashy_Weapon_Wrench = F(0x07021eb4, AdvancedNeeds76) as Weapon

	Return ASS_Deps_AN76.GetForms()
EndFunction

Bool Function IsBusyPlayerAN76()
	Return IsAdvancedNeeds76Available() && ASS_Deps_AN76.IsBusyPlayer()
EndFunction

; ========================================

Bool Function IsBoundInPublicAvailable()
	Return IsInstalled(BoundInPublic)
EndFunction

Bool Function GetBoundInPublicForms()
	BIP_BoundQuest = F(0x07001ecc, BoundInPublic) as Quest
	Return BIP_BoundQuest != None
EndFunction

Bool Function IsBoundInPublic()
	Return IsBoundInPublicAvailable() && BIP_BoundQuest != None && BIP_BoundQuest.IsRunning()
EndFunction

Bool Function StartBoundInPublic()
	If IsBoundInPublicAvailable()
		BIP_BoundQuest.Start()
	EndIf
EndFunction

; ========================================

Bool Function IsPOTCAvailable()
	Return IsInstalled(POTC)
EndFunction

Bool Function GetPOTCForms()
	Return ASS_Deps_POTC.GetForms()
EndFunction

Bool Function IsEquippedPOTC(Actor akActor)
	Return IsPOTCAvailable() && ASS_Deps_POTC.IsAnyEquipped(akActor)
EndFunction

Bool Function EquipPOTC(Actor akActor)
	If IsPOTCAvailable()
		ASS_Deps_POTC.EquipItem(akActor)
	EndIf
EndFunction

; ========================================

Bool Function IsTrueStormsAvailable()
	Return IsInstalled(TrueStorms)
EndFunction

Bool Function GetTrueStormsForms()
	Return ASS_Deps_TrueStorms.GetForms()
EndFunction

; ========================================

Bool Function IsCombatStripAvailable()
	Return IsInstalled(CombatStrip)
EndFunction

Bool Function GetCombatStripForms()
	VCSL_DamageLevel = F(0x07002E14, CombatStrip) as GlobalVariable
	CSL_Body = Inject(Assimilation_TheftSkipList, F(0x07000FAB, CombatStrip)) as Armor
	CSL_Chest = Inject(Assimilation_TheftSkipList, F(0x07000FA9, CombatStrip)) as Armor
	CSL_Head = Inject(Assimilation_TheftSkipList, F(0x07000FAA, CombatStrip)) as Armor
	CSL_LArm = Inject(Assimilation_TheftSkipList, F(0x07000FA5, CombatStrip)) as Armor
	CSL_LLeg = Inject(Assimilation_TheftSkipList, F(0x07000FA6, CombatStrip)) as Armor
	CSL_RArm = Inject(Assimilation_TheftSkipList, F(0x07000FA7, CombatStrip)) as Armor
	CSL_RLeg = Inject(Assimilation_TheftSkipList, F(0x07000FA8, CombatStrip)) as Armor
	Return VCSL_DamageLevel && CSL_Body && CSL_Chest && CSL_Head && CSL_LArm && CSL_LLeg && CSL_RArm && CSL_RLeg
EndFunction

Bool Function IsCombatStripArmor(Armor akArmor)
	Return akArmor != None && (akArmor == CSL_Body || akArmor == CSL_Chest || akArmor == CSL_Head || akArmor ==  CSL_LArm || akArmor == CSL_LLeg || akArmor == CSL_RArm || akArmor == CSL_RLeg)
EndFunction

Bool Function IsCombatStripped()
	Return IsCombatStripAvailable() && VCSL_DamageLevel.GetValue() != 0
EndFunction

; ========================================

Bool Function IsTatsAfterRapeAvailable()
	Return IsInstalled(TatsAfterRape)
EndFunction

Bool Function ApplyTattoo()
	If IsTatsAfterRapeAvailable()
		Quest TatsAfterRape_Main = F(0x01000801, TatsAfterRape) as Quest
		ScriptObject TatsAfterRape_Script = TatsAfterRape_Main.CastAs("TatsAfterRape:TatsAfterRape_Main")
		If TatsAfterRape_Script != None
			Var[] sVar = new var[1]
			sVar[0] = 0
			TatsAfterRape_Script.CallFunction("AddTattooFromSet", sVar)
		EndIf
		Return true
	EndIf
	Return false
EndFunction

; ========================================

Bool Function IsCombatStalkersAvailable()
	Return IsInstalled(CombatStalkers)
EndFunction

Bool Function GetCombatStalkersForms()
	SKK_CSHostileFaction = F(0x070081C5, CombatStalkers) as Faction
	SKK_CSPlayerFaction = F(0x07020F79, CombatStalkers) as Faction
	SKK_CSVertibirdFaction = F(0x07023D1D, CombatStalkers) as Faction
	Return SKK_CSHostileFaction && SKK_CSPlayerFaction && SKK_CSVertibirdFaction
EndFunction

Bool Function IsInCombatStalkersFaction(Actor a)
	Return IsCombatStalkersAvailable() && (a.IsInFaction(SKK_CSHostileFaction) || a.IsInFaction(SKK_CSPlayerFaction))
EndFunction

; ========================================

Bool Function IsCWSSAvailable()
	Return IsInstalled(CWSS)
EndFunction

Bool Function GetCWSSForms()
	Return ASS_Deps_CWSS.GetForms()
EndFunction
