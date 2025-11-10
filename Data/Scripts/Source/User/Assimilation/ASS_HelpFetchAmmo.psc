Scriptname Assimilation:ASS_HelpFetchAmmo extends Quest
	{Find ammo for NPC script}

Group ModScripts
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}

	Ammo Property Ammo10mm Auto Const Mandatory
	Ammo Property Ammo2mmEC Auto Const Mandatory
	Ammo Property Ammo308Caliber Auto Const Mandatory
	Ammo Property Ammo38Caliber Auto Const Mandatory
	Ammo Property Ammo44 Auto Const Mandatory
	Ammo Property Ammo45Caliber Auto Const Mandatory
	Ammo Property Ammo50Caliber Auto Const Mandatory
	Ammo Property Ammo556 Auto Const Mandatory
	Ammo Property Ammo5mm Auto Const Mandatory
	Ammo Property AmmoCryoCell Auto Const Mandatory
	Ammo Property AmmoFlamerFuel Auto Const Mandatory
	Ammo Property AmmoFusionCell Auto Const Mandatory
	Ammo Property AmmoPlasmaCartridge Auto Const Mandatory
	Ammo Property AmmoRRSpike Auto Const Mandatory
	Ammo Property AmmoShotgunShell Auto Const Mandatory
	Ammo Property DLC03_Ammo4570 Auto Const Mandatory
	Ammo Property DLC03_AmmoHarpoon Auto Const Mandatory
EndGroup

Group ModAssets
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{the partner}

	Int Property MinAmmo Auto Const Mandatory
		{the minimum number of ammo to be found}
	Int Property MaxAmmo Auto Const Mandatory
		{the maximum number of ammo to be found}
	Int Property MinAmmoRare Auto Const Mandatory
		{the minimum number of rare ammo to be found}
	Int Property MaxAmmoRare Auto Const Mandatory
		{the maximum number of rare ammo to be found}

	GlobalVariable Property AssimilationHelpFetchAmmoNeeded Auto Const Mandatory
		{the number of ammo that need to be found initialized during Quest Init}
	GlobalVariable Property AssimilationHelpFetchAmmoFound Auto Const Mandatory
		{the number of ammo that have been found}

	FormList Property Assimilation_AmmoList Auto Const Mandatory
		{ammo types}
	FormList Property Assimilation_AmmoRareList Auto Const Mandatory
		{rare ammo types}
	Ammo Property kAmmoType Auto
		{the ammo type to find}
	Int Property iObjectiveNumber Auto
		{the objective number that corresponds to the ammo type}
EndGroup

Bool bShutdown = false

; ======================================== EVENTS

Event OnQuestInit()
	ASS_API.Debug(GetName() + ": Init")

	Int iNeeded
	If Assimilation_AmmoRareList.Find(GetAmmoType()) < 0
		Int iMin = Math.Max(1, MinAmmo as Float) as Int
		iNeeded = Utility.RandomInt(iMin, MaxAmmo)
	Else
		Int iMin = Math.Max(1, MinAmmoRare as Float) as Int
		iNeeded = Utility.RandomInt(iMin, MaxAmmoRare)
	EndIf
	AssimilationHelpFetchAmmoNeeded.SetValueInt(iNeeded)
	UpdateCurrentInstanceGlobal(AssimilationHelpFetchAmmoNeeded)

	CheckCount()
EndEvent

; ======================================== UTILITY

Ammo Function GetAmmoType()
	If kAmmoType == None
		kAmmoType = PickAmmoType()
		iObjectiveNumber = DetermineObjectiveNumber(kAmmoType)
	EndIf
	Return kAmmoType
EndFunction

Int Function DetermineObjectiveNumber(Ammo akAmmoType)
	If akAmmoType == Ammo10mm
		Return 20
	ElseIf akAmmoType == Ammo2mmEC
		Return 21
	ElseIf akAmmoType == Ammo308Caliber
		Return 22
	ElseIf akAmmoType == Ammo38Caliber
		Return 23
	ElseIf akAmmoType == Ammo44
		Return 24
	ElseIf akAmmoType == Ammo45Caliber
		Return 25
	ElseIf akAmmoType == Ammo50Caliber
		Return 26
	ElseIf akAmmoType == Ammo556
		Return 27
	ElseIf akAmmoType == Ammo5mm
		Return 28
	ElseIf akAmmoType == AmmoCryoCell
		Return 29
	ElseIf akAmmoType == AmmoFlamerFuel
		Return 30
	ElseIf akAmmoType == AmmoFusionCell
		Return 31
	ElseIf akAmmoType == AmmoPlasmaCartridge
		Return 32
	ElseIf akAmmoType == AmmoRRSpike
		Return 33
	ElseIf akAmmoType == AmmoShotgunShell
		Return 34
	ElseIf akAmmoType == DLC03_Ammo4570
		Return 35
	ElseIf akAmmoType == DLC03_AmmoHarpoon
		Return 36
	EndIf
EndFunction

Ammo Function PickAmmoType()
	Return Assimilation_AmmoList.GetAt(Utility.RandomInt(0, Assimilation_AmmoList.GetSize() - 1)) as Ammo
EndFunction

Function UpdateFound()
	Int iNeeded = AssimilationHelpFetchAmmoNeeded.GetValueInt()
	Int iFound = PlayerRef.GetItemCount(GetAmmoType())
	If iFound > iNeeded
		iFound = iNeeded
	EndIf
	AssimilationHelpFetchAmmoFound.SetValueInt(iFound)
	UpdateCurrentInstanceGlobal(AssimilationHelpFetchAmmoFound)
EndFunction

Function CheckCount()
	If bShutdown
		Return
	EndIf

	Int iNeeded = AssimilationHelpFetchAmmoNeeded.GetValueInt()
	Int iBeforeCount = AssimilationHelpFetchAmmoFound.GetValueInt()
	If iBeforeCount > iNeeded
		iBeforeCount = iNeeded
	EndIf

	UpdateFound()

	Int iAfterCount = AssimilationHelpFetchAmmoFound.GetValueInt()

	ASS_API.DetailedDebug(GetName() + ": Checking AmmoType:" + kAmmoType + " Count:" + iAfterCount + " Needed:" + iNeeded)

	Bool bPreviousDone = iBeforeCount >= iNeeded
	Bool bCurrentDone = iAfterCount >= iNeeded

	If GetStage() == 100
		If bCurrentDone && !bPreviousDone
			SetObjectiveCompleted(iObjectiveNumber, true)
			SetObjectiveCompleted(50, false)
			SetObjectiveDisplayed(50, true, true)
		ElseIf !bCurrentDone && bPreviousDone
			SetObjectiveCompleted(50, false)
			SetObjectiveCompleted(iObjectiveNumber, false)
			SetObjectiveDisplayed(iObjectiveNumber, true)
		ElseIf iBeforeCount != iAfterCount && iAfterCount < iNeeded
			SetObjectiveDisplayed(iObjectiveNumber, true, true)
		EndIf
	EndIf
EndFunction

Function DisplayInitialFindAmmoObjective()
	SetObjectiveCompleted(iObjectiveNumber, false)
	SetObjectiveDisplayed(iObjectiveNumber, true, true)
EndFunction

Function EvaluatePartnerPackage()
	Actor a = Alias_Partner.GetActorRef()
	If a
		a.EvaluatePackage(true)
	EndIf
EndFunction

Function FinishHelpQuest()
	If !bShutdown
		ASS_API.FinishHelpQuest(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function Success()
	bShutdown = true
	Actor kActor = Alias_Partner.GetActorRef()
	Int iNeeded = AssimilationHelpFetchAmmoNeeded.GetValueInt()
	PlayerRef.RemoveItem(GetAmmoType(), iNeeded, false, kActor)
	ASS_API.FinishHelpQuestSuccess(Self, kActor)
EndFunction

Function Failure()
	bShutdown = true
	ASS_API.FinishHelpQuestFailure(Self, Alias_Partner.GetActorRef())
EndFunction
