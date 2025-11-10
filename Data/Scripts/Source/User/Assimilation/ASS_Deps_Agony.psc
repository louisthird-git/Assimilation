Scriptname Assimilation:ASS_Deps_Agony extends Quest

Group ModScripts
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
EndGroup

Group ModAssets
	FormList Property Assimilation_AidGiftList Auto Const Mandatory
		{Medical Aid}
EndGroup

Group PluginNames
	String Property Agony = "MK_Agony.esp" AutoReadOnly
		{Agony by MK}
EndGroup

Group Agony
	Potion Property MK_BandageClean Auto
	Potion Property MK_BandageDirty Auto
	Potion Property MK_FirstAidKit Auto
	Potion Property MK_PainKiller Auto
	Potion Property MK_SleepAid Auto
	Potion Property MK_SurgeryKit Auto
	Potion Property MK_Antibiotics Auto
	Potion Property MK_Herbal_Anodyne Auto
	Potion Property MK_Herbal_Antimicrobial Auto
	Potion Property MK_Herbal_EnergyPill Auto
	Potion Property MK_Herbal_Stimulant Auto
EndGroup

Bool Function GetForms()
	MK_BandageClean = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x0700727D, Agony)) as Potion
	MK_BandageDirty = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x0700727F, Agony)) as Potion
	MK_FirstAidKit = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x0700A05C, Agony)) as Potion
	MK_SurgeryKit = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07007275, Agony)) as Potion
	MK_PainKiller = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07007273, Agony)) as Potion
	MK_SleepAid = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x07000F99, Agony)) as Potion
	MK_Antibiotics = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x000008AB, Agony)) as Potion
	MK_Herbal_Anodyne = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x00249F8E, Agony)) as Potion
	MK_Herbal_Antimicrobial = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x00249F8F, Agony)) as Potion
	MK_Herbal_EnergyPill = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x070098D3, Agony)) as Potion
	MK_Herbal_Stimulant = ASS_Deps.Inject(Assimilation_AidGiftList, Game.GetFormFromFile(0x00249F8D, Agony)) as Potion
	Return MK_BandageClean && MK_BandageDirty && MK_FirstAidKit && MK_PainKiller && MK_SleepAid && MK_SurgeryKit && MK_Antibiotics && MK_Herbal_Anodyne && MK_Herbal_Antimicrobial && MK_Herbal_EnergyPill && MK_Herbal_Stimulant
EndFunction
