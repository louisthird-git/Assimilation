Scriptname Assimilation:ASS_API extends Quest
	{Assimilation API}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
	Assimilation:ASS_Talk Property ASS_Talk Auto Const Mandatory
		{Talk script}
EndGroup

; ======================================== API CUSTOM EVENTS FOR CONSUMERS

; USAGE: https://www.creationkit.com/fallout4/index.php?title=Custom_Papyrus_Events

; USAGE:
;              Assimilation:ASS_API ASS_API = Game.GetFormFromFile(0x07000F99, "Assimilation.esp") as Assimilation:ASS_API
;              RegisterForCustomEvent(ASS_API, "OnHairChanged")
;              ...
;              Event Assimilation:ASS_API.OnHairChanged(Assimilation:ASS_API akSender, Var[] akArgs)
;                  If akArgs.Length == 3
;                      Int iFaction = akArgs[0] as Int
;                      Actor kActor = akArgs[1] as Actor
;                      HeadPart kHeadPart = akArgs[2] as HeadPart  ; For objects, doing "as" and checking for None is faster then "Is" followed by "as"
;                      If kHeadPart != None
;                          Debug.Notification("Hair changed for Faction:" + iFaction + " by Actor:" + kActor + " HeadPart:" + kHeadPart)
;                      EndIf
;                  EndIf
;              EndEvent
;	
;              ASS_API.FinishHelpQuestSuccess(Self, Alias_Actor.GetActorRef())

; Assimilation
CustomEvent OnInitialAssimilationBegin
CustomEvent OnInitialAssimilationEnd
CustomEvent OnRepeatAssimilationBegin
CustomEvent OnRepeatAssimilationEnd
CustomEvent OnFinishAssimilationBegin
CustomEvent OnFinishAssimilationEnd

; Theft
CustomEvent OnInitialTheftBegin
CustomEvent OnInitialTheftEnd
CustomEvent OnRepeatTheftBegin
CustomEvent OnRepeatTheftEnd
CustomEvent OnFinishTheftBegin
CustomEvent OnFinishTheftEnd
CustomEvent OnTheftCaps

; Gift
CustomEvent OnGiftBegin
CustomEvent OnGiftEnd

; Relocated
CustomEvent OnLocationChanged

; Payback
CustomEvent OnPaybackChanged

; Reputation
CustomEvent OnReputationChanged

; Companions
CustomEvent OnCompanionAdded
CustomEvent OnCompanionRemoved

; Doctors
CustomEvent OnDoctorAdded
CustomEvent OnDoctorRemoved

; Helping
CustomEvent OnHelpBegin
CustomEvent OnHelpEnd
CustomEvent OnHelpEndSuccess
CustomEvent OnHelpEndFailure

; Body
CustomEvent OnAffectBegin
CustomEvent OnAffectEnd
CustomEvent OnApparelChanged
CustomEvent OnApparelLocked
CustomEvent OnApparelUnlocked
CustomEvent OnHairChanged
CustomEvent OnFacialHairChanged
CustomEvent OnPubicHairChanged
CustomEvent OnHairLockedRadiation
CustomEvent OnHairUnlockedRadiation
CustomEvent OnBodyChanged
CustomEvent OnSkinChanged
CustomEvent OnFaceChanged
CustomEvent OnFEVChanged

; Romance
CustomEvent OnRomanceBegin
CustomEvent OnRomanceEnd

; Endings
CustomEvent OnEndingBegin
CustomEvent OnEndingEnd

; Overseer
CustomEvent OnOverseerBegin
CustomEvent OnOverseerUpdate
CustomEvent OnOverseerEnd

; Retribution
CustomEvent OnRetributionIncrease
CustomEvent OnForgivenessIncrease
CustomEvent OnHitSquadBegin
CustomEvent OnHitSquadEnd

; ======================================== PUBLIC API FUNCTIONS FOR CONSUMERS

; USAGE: Assimilation:ASS_API ASS_API = Game.GetFormFromFile(0x07000F99, "Assimilation.esp") as Assimilation:ASS_API
;              String[] sNames = ASS_API.GetFactionNames()

; Information

Assimilation:ASS_API Function GetAPI()
	Return Game.GetFormFromFile(0x07000F99, "Assimilation.esp") as Assimilation:ASS_API
EndFunction

String[] Function GetFactionNames()
	Return ASS_Enum.GetFactionNames()
EndFunction

; Logging

Function Note(String s)
	ASS_Util.Note(s)
EndFunction

Function Debug(String s)
	ASS_Util.Debug(s)
EndFunction

Function DetailedDebug(String s)
	ASS_Util.DetailedDebug(s)
EndFunction

; Assimilation

Bool Function Assimilated()
	Return ASS_Faction.Assimilated()
EndFunction

Int Function GetAssimilatedFactionEnum()
	Return ASS_Faction.GetAssimilatedFactionEnum()
EndFunction

Int Function GetActorFactionEnum(Actor akActor)
	Return ASS_Faction.GetActorFactionEnum(akActor)
EndFunction

Bool Function SameAssimilatedFaction(Actor akActor)
	Return ASS_Faction.SameAssimilatedFaction(akActor)
EndFunction

; Payback

Int Function GetPaybackCount()
	Return ASS_Assimilation.GetPaybackCount()
EndFunction

Int Function GetPaybackNeeded()
	Return ASS_Assimilation.GetPaybackNeeded()
EndFunction

Int Function GetPaybackDiff()
	Return ASS_Assimilation.GetPaybackDiff()
EndFunction

; Reputation

Float Function GetAssimilatedRep()
	Return ASS_Faction.GetAssimilatedRep()
EndFunction

Function IncAssimilatedRep(Float afValue)
	ASS_Faction.IncAssimilatedRep(afValue)
EndFunction

Function DecAssimilatedRep(Float afValue)
	ASS_Faction.DecAssimilatedRep(afValue)
EndFunction

Function ResetAssimilatedRep()
	ASS_Faction.ResetAssimilatedRep()
EndFunction

Float Function GetMaxAssimilatedRep()
	Return ASS_Faction.GetMaxAssimilatedRep()
EndFunction

Function SetMaxAssimilatedRep()
	ASS_Faction.SetMaxAssimilatedRep()
EndFunction

; Help Quests

Function FinishHelpQuest(Quest akQuest, Actor akActor)
	ASS_Talk.FinishHelpQuest(akQuest, akActor)
EndFunction

Function FinishHelpQuestSuccess(Quest akQuest, Actor akActor)
	ASS_Talk.FinishHelpQuestSuccess(akQuest, akActor)
EndFunction

Function FinishHelpQuestFailure(Quest akQuest, Actor akActor)
	ASS_Talk.FinishHelpQuestFailure(akQuest, akActor)
EndFunction

; ======================================== SEND EVENT FUNCTIONS -- ONLY FOR ASSIMILATION MOD

; Assimilation

Function SIAB(Int aiFaction, Actor akActor, Int aiDifficulty)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnInitialAssimilationBegin")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = aiDifficulty
	SendCustomEvent("OnInitialAssimilationBegin", kargs)
EndFunction

Function SIAE(Int aiFaction, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnInitialAssimilationEnd")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = akActor
	SendCustomEvent("OnInitialAssimilationEnd", kargs)
EndFunction

Function SRAB(Int aiFaction, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnRepeatAssimilationBegin")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = akActor
	SendCustomEvent("OnRepeatAssimilationBegin", kargs)
EndFunction

Function SRAE(Int aiFaction, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnRepeatAssimilationEnd")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = akActor
	SendCustomEvent("OnRepeatAssimilationEnd", kargs)
EndFunction

Function SFAB(Int aiFaction, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnFinishAssimilationBegin")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = akActor
	SendCustomEvent("OnFinishAssimilationBegin", kargs)
EndFunction

Function SFAE(Int aiFaction, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnFinishAssimilationEnd")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = akActor
	SendCustomEvent("OnFinishAssimilationEnd", kargs)
EndFunction

; Theft

Function SITB(Int aiFaction, ObjectReference akContainer, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnInitialTheftBegin")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akContainer
	kargs[2] = akActor
	SendCustomEvent("OnInitialTheftBegin", kargs)
EndFunction

Function SITE(Int aiFaction, ObjectReference akContainer, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnInitialTheftEnd")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akContainer
	kargs[2] = akActor
	SendCustomEvent("OnInitialTheftEnd", kargs)
EndFunction

Function SRTB(Int aiFaction, ObjectReference akContainer, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnRepeatTheftBegin")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akContainer
	kargs[2] = akActor
	SendCustomEvent("OnRepeatTheftBegin", kargs)
EndFunction

Function SRTE(Int aiFaction, ObjectReference akContainer, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnRepeatTheftEnd")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akContainer
	kargs[2] = akActor
	SendCustomEvent("OnRepeatTheftEnd", kargs)
EndFunction

Function SFTB(Int aiFaction, ObjectReference akContainer, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnFinishTheftBegin")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akContainer
	kargs[2] = akActor
	SendCustomEvent("OnFinishTheftBegin", kargs)
EndFunction

Function SFTE(Int aiFaction, ObjectReference akContainer, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnFinishTheftEnd")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akContainer
	kargs[2] = akActor
	SendCustomEvent("OnFinishTheftEnd", kargs)
EndFunction

Function STC(Int aiCaps, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnTheftCaps")
	Var[] kargs = new Var[2]
	kargs[0] = aiCaps
	kargs[1] = akActor
	SendCustomEvent("OnTheftCaps", kargs)
EndFunction

; Gift

Function SGB(Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnGiftBegin")
	Var[] kargs = new Var[1]
	kargs[0] = akActor
	SendCustomEvent("OnGiftBegin", kargs)
EndFunction

Function SGE(Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnGiftEnd")
	Var[] kargs = new Var[1]
	kargs[0] = akActor
	SendCustomEvent("OnGiftEnd", kargs)
EndFunction

; Relocated

Function SLC(Int aiFaction, ObjectReference akReference, Location akFrom, Location akTo)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnLocationChanged")
	Var[] kargs = new Var[4]
	kargs[0] = aiFaction
	kargs[1] = akReference
	kargs[2] = akFrom
	kargs[3] = akTo
	SendCustomEvent("OnLocationChanged", kargs)
EndFunction

; Payback

Function SPC(Int aiFrom, Int aiTo)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnPaybackChanged")
	Var[] kargs = new Var[2]
	kargs[0] = aiFrom
	kargs[1] = aiTo
	SendCustomEvent("OnPaybackChanged", kargs)
EndFunction

; Reputation

Function SRC(Float afFrom, Float afTo)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnReputationChanged")
	Var[] kargs = new Var[2]
	kargs[0] = afFrom
	kargs[1] = afTo
	SendCustomEvent("OnReputationChanged", kargs)
EndFunction

; Companions

Function SCA(Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnCompanionAdded")
	Var[] kargs = new Var[1]
	kargs[0] = akActor
	SendCustomEvent("OnCompanionAdded", kargs)
EndFunction

Function SCR(Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnCompanionRemoved")
	Var[] kargs = new Var[1]
	kargs[0] = akActor
	SendCustomEvent("OnCompanionRemoved", kargs)
EndFunction

; Doctors

Function SDA(Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnDoctorAdded")
	Var[] kargs = new Var[1]
	kargs[0] = akActor
	SendCustomEvent("OnDoctorAdded", kargs)
EndFunction

Function SDR(Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnDoctorRemoved")
	Var[] kargs = new Var[1]
	kargs[0] = akActor
	SendCustomEvent("OnDoctorRemoved", kargs)
EndFunction

; Helping

Function SHB(Quest akQuest)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnHelpBegin")
	Var[] kargs = new Var[1]
	kargs[0] = akQuest
	SendCustomEvent("OnHelpBegin", kargs)
EndFunction

Function SHE(Quest akQuest)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnHelpEnd")
	Var[] kargs = new Var[1]
	kargs[0] = akQuest
	SendCustomEvent("OnHelpEnd", kargs)
EndFunction

Function SHES(Quest akQuest)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnHelpEndSuccess")
	Var[] kargs = new Var[1]
	kargs[0] = akQuest
	SendCustomEvent("OnHelpEndSuccess", kargs)
EndFunction

Function SHEF(Quest akQuest)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnHelpEndFailure")
	Var[] kargs = new Var[1]
	kargs[0] = akQuest
	SendCustomEvent("OnHelpEndFailure", kargs)
EndFunction

; Body

Function SAB(Int aiFaction, Actor akActor, Bool abCombat, Bool abHelp, Bool abSex, Bool abRape, Bool abHug, Bool abKiss, Bool abPose, Bool abMasturbation, Bool abPlease, Bool abProstitution)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnAffectBegin")
	Var[] kargs = new Var[12]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = abCombat
	kargs[3] = abHelp
	kargs[4] = abSex
	kargs[5] = abRape
	kargs[6] = abHug
	kargs[7] = abKiss
	kargs[8] = abPose
	kargs[9] = abMasturbation
	kargs[10] = abPlease
	kargs[11] = abProstitution
	SendCustomEvent("OnAffectBegin", kargs)
EndFunction

Function SAE(Int aiFaction, Actor akActor, Bool abCombat, Bool abHelp, Bool abSex, Bool abRape, Bool abHug, Bool abKiss, Bool abPose, Bool abMasturbation, Bool abPlease, Bool abProstitution)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnAffectEnd")
	Var[] kargs = new Var[12]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = abCombat
	kargs[3] = abHelp
	kargs[4] = abSex
	kargs[5] = abRape
	kargs[6] = abHug
	kargs[7] = abKiss
	kargs[8] = abPose
	kargs[9] = abMasturbation
	kargs[10] = abPlease
	kargs[11] = abProstitution
	SendCustomEvent("OnAffectEnd", kargs)
EndFunction

Function SHLR()
	ASS_Util.DetailedDebug("API: SendCustomEvent OnHairLockedRadiation")
	Var[] kargs = new Var[0]
	SendCustomEvent("OnHairLockedRadiation", kargs)
EndFunction

Function SHUR()
	ASS_Util.DetailedDebug("API: SendCustomEvent OnHairUnlockedRadiation")
	Var[] kargs = new Var[0]
	SendCustomEvent("OnHairUnlockedRadiation", kargs)
EndFunction

Function SHC(Int aiFaction, Actor akActor, HeadPart akHeadPart)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnHairChanged")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = akHeadPart
	SendCustomEvent("OnHairChanged", kargs)
EndFunction

Function SFHC(Int aiFaction, Actor akActor, HeadPart akHeadPart)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnFacialHairChanged")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = akHeadPart
	SendCustomEvent("OnFacialHairChanged", kargs)
EndFunction

Function SPHC(Int aiFaction, Actor akActor, String akTemplate)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnPubicHairChanged")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = akTemplate
	SendCustomEvent("OnPubicHairChanged", kargs)
EndFunction

Function SAC(Int aiFaction, Actor akActor, Armor akArmor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnApparelChanged")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = akArmor
	SendCustomEvent("OnApparelChanged", kargs)
EndFunction

Function SAL(Int aiFaction, Actor akActor, Armor akArmor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnApparelLocked")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = akArmor
	SendCustomEvent("OnApparelLocked", kargs)
EndFunction

Function SAU()
	ASS_Util.DetailedDebug("API: SendCustomEvent OnApparelUnlocked")
	Var[] kargs = new Var[0]
	SendCustomEvent("OnApparelUnlocked", kargs)
EndFunction

Function SBC(Int aiFaction, Actor akActor, String[] akSliders)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnBodyChanged")
	Int n = akSliders.Length
	Var[] kargs = new Var[3+n]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = n
	Int i = 0
	While i < n
		kargs[3+i] = akSliders[i]
		i += 1
	EndWhile
	SendCustomEvent("OnBodyChanged", kargs)
EndFunction

Function SSC(Int aiFaction, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnSkinChanged")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = akActor
	SendCustomEvent("OnSkinChanged", kargs)
EndFunction

Function SFC(Int aiFaction, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnFaceChanged")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = akActor
	SendCustomEvent("OnFaceChanged", kargs)
EndFunction

Function SFEVC(Int aiFaction, Actor akActor)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnFEVChanged")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = akActor
	SendCustomEvent("OnFEVChanged", kargs)
EndFunction

; Romance

Function SRB(Int aiFaction, Actor akActor, Bool abSex, Bool abRape, Bool abHug, Bool abKiss, Bool abPose, Bool abMasturbation, Bool abPlease, Bool abProstitution)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnRomanceBegin")
	Var[] kargs = new Var[10]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = abSex
	kargs[3] = abRape
	kargs[4] = abHug
	kargs[5] = abKiss
	kargs[6] = abPose
	kargs[7] = abMasturbation
	kargs[8] = abPlease
	kargs[9] = abProstitution
	SendCustomEvent("OnRomanceBegin", kargs)
EndFunction

Function SRE(Int aiFaction, Actor akActor, Bool abSex, Bool abRape, Bool abHug, Bool abKiss, Bool abPose, Bool abMasturbation, Bool abPlease, Bool abProstitution)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnRomanceEnd")
	Var[] kargs = new Var[10]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = abSex
	kargs[3] = abRape
	kargs[4] = abHug
	kargs[5] = abKiss
	kargs[6] = abPose
	kargs[7] = abMasturbation
	kargs[8] = abPlease
	kargs[9] = abProstitution
	SendCustomEvent("OnRomanceEnd", kargs)
EndFunction

; Ending

Function SEB(Int aiFaction, Actor akActor, Int aiType)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnEndingBegin")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = aiType
	SendCustomEvent("OnEndingBegin", kargs)
EndFunction

Function SEE(Int aiFaction, Actor akActor, Int aiType)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnEndingEnd")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = aiType
	SendCustomEvent("OnEndingEnd", kargs)
EndFunction

; Overseer

Function SOB(Int aiFaction, Actor akOverseer, Int aiVisitDays)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnOverseerBegin")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = akOverseer
	kargs[2] = aiVisitDays
	SendCustomEvent("OnOverseerBegin", kargs)
EndFunction

Function SOU(Int aiFaction, Actor akOverseer, Int aiVisitDays, Int aiLateDays)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnOverseerUpdate")
	Var[] kargs = new Var[4]
	kargs[0] = aiFaction
	kargs[1] = akOverseer
	kargs[2] = aiVisitDays
	kargs[3] = aiLateDays
	SendCustomEvent("OnOverseerUpdate", kargs)
EndFunction

Function SOE(Int aiFaction, Actor akOverseer, Int aiVisitDays, Int aiLateDays)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnOverseerEnd")
	Var[] kargs = new Var[4]
	kargs[0] = aiFaction
	kargs[1] = akOverseer
	kargs[2] = aiVisitDays
	kargs[3] = aiLateDays
	SendCustomEvent("OnOverseerEnd", kargs)
EndFunction

; Retribution

Function SRI(Int aiFaction, Actor akActor, Float afAmount, Float afTotal)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnRetributionIncrease")
	Var[] kargs = new Var[4]
	kargs[0] = aiFaction
	kargs[1] = akActor
	kargs[2] = afAmount
	kargs[3] = afTotal
	SendCustomEvent("OnRetributionIncrease", kargs)
EndFunction

Function SFI(Int aiFaction, Float afAmount, Float afTotal)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnForgivenessIncrease")
	Var[] kargs = new Var[3]
	kargs[0] = aiFaction
	kargs[1] = afAmount
	kargs[2] = afTotal
	SendCustomEvent("OnForgivenessIncrease", kargs)
EndFunction

Function SHSB(Int aiFaction, Int aiSize)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnHitSquadBegin")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = aiSize
	SendCustomEvent("OnHitSquadBegin", kargs)
EndFunction

Function SHSE(Int aiFaction, Int aiSize)
	ASS_Util.DetailedDebug("API: SendCustomEvent OnHitSquadEnd")
	Var[] kargs = new Var[2]
	kargs[0] = aiFaction
	kargs[1] = aiSize
	SendCustomEvent("OnHitSquadEnd", kargs)
EndFunction