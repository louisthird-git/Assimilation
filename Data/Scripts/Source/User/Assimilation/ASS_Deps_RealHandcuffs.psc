Scriptname Assimilation:ASS_Deps_RealHandcuffs extends Quest

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
EndGroup

Group ModAssets
	GlobalVariable Property AssimilationShockCollarCode Auto Const Mandatory
		{shock collar code}
	Book Property AssimilationShockCollarNote Auto Const Mandatory
		{shock collar note}
EndGroup

Group PluginNames
	String Property RealHandcuffs = "RealHandcuffs.esp" AutoReadOnly
		{Real Handcuffs by Kharos}
EndGroup

Group RealHandcuffs
	Keyword Property RH_RestraintTypeHandcuffs Auto
	Keyword Property RH_RestraintTypeCollar Auto
	Quest Property RHQuest Auto
	ScriptObject Property RHScript Auto
EndGroup

Bool Function GetForms()
	RH_RestraintTypeHandcuffs = Game.GetFormFromFile(0x07000965, RealHandcuffs) as Keyword
	RH_RestraintTypeCollar = Game.GetFormFromFile(0x07000963, RealHandcuffs) as Keyword

	RHQuest = Game.GetFormFromFile(0x00000F99, RealHandcuffs) as Quest
	If RHQuest == None
		RHScript = None
		Return False
	EndIf
	RHScript = RHQuest.CastAs("RealHandcuffs:ThirdPartyApi")

	;RH_NoPackage = Game.GetFormFromFile(0x000860, RealHandcuffs) as Keyword
	;Int RHVersion = RHScript.CallFunction("ApiVersion", new Var[0]) as Int

	Return RH_RestraintTypeHandcuffs && RH_RestraintTypeCollar && RHQuest && RHScript
EndFunction

; ======================================== Wrapper Functions for Users

Bool Function IsHandcuffsRH(Armor akArmor)
	Return akArmor && akArmor.HasKeyword(RH_RestraintTypeHandcuffs)
EndFunction

Bool Function IsCollarRH(Armor akArmor)
	Return akArmor && akArmor.HasKeyword(RH_RestraintTypeCollar)
EndFunction

Bool Function IsItemRH(Armor akArmor)
	Return IsHandcuffsRH(akArmor) || IsCollarRH(akArmor)
EndFunction

Bool Function IsWearingHandcuffs(Actor akActor)
	Return akActor && akActor.WornHasKeyword(RH_RestraintTypeHandcuffs)
EndFunction

Bool Function IsWearingCollar(Actor akActor)
	Return IsWearingShockCollar(akActor)
EndFunction

Bool Function IsWearingShockCollar(Actor akActor)
	Return akActor && akActor.WornHasKeyword(RH_RestraintTypeCollar)
EndFunction

ObjectReference Function EquipHandcuffs(Actor akActor, Actor akPartner)
	If akActor == None
		Return None
	EndIf
	ObjectReference kRestraint = RandomRH(akActor)
	If kRestraint != None
		If akPartner != None
			GiveRHKeys(kRestraint, akPartner)
		EndIf
		RemoveRHKeys(kRestraint, akActor, akPartner)
	EndIf
	Return kRestraint
EndFunction

ObjectReference Function GetWornShockCollar(Actor akActor)
	Return GetWornRHShockCollar(akActor)
EndFunction

ObjectReference Function EquipShockCollar(Actor akActor, ObjectReference akContainerNote)
	ObjectReference kRestraint = RandomRHShockCollar(akActor)
	If kRestraint != None
		ObjectReference kNote = GiveRHShockCollarNote(akContainerNote, kRestraint)
		akActor.RemoveItem(AssimilationShockCollarNote, -1, true, None)
	EndIf
	Return kRestraint
EndFunction

ObjectReference Function GiveShockCollarRemote(Actor akActor)
	Return GiveRHShockCollarRemote(akActor)
EndFunction

Bool Function TriggerShockCollar(Actor akActor, Actor akTarget, Int aiCount = 1)
	Return RHTriggerShockCollar(akActor, akTarget, aiCount)
EndFunction

; ======================================== Real Handcuffs Functional Adapters

ObjectReference Function GetWornRHShockCollar(Actor akActor)
	ASS_Util.DetailedDebug("RealHandcuffs: Get Collar Actor:" + akActor)
	If akActor == None
		Return None
	EndIf
	var[] rhArgs = new var[2] 
	rhArgs[0] = akActor
	rhArgs[1] = RHScript.GetPropertyValue("RemoteTriggerEffect")
	Var restraintsAsVar = RHScript.CallFunction("GetEquippedRestraintsWithEffect", rhArgs)

	ObjectReference[] restraints = Utility.VarToVarArray(restraintsAsVar) as ObjectReference[]
	Return restraints[0]
EndFunction

ObjectReference Function RandomRH(Actor akActor)
	ASS_Util.DetailedDebug("RealHandcuffs: Equip handcuffs Actor:" + akActor)
	If akActor == None
		Return None
	EndIf
	Int iHingedHandcuffs = ASS_Util.IntSetting("iHingedHandcuffs:Endings")
	var[] rhArgs = new var[4]
	rhArgs[0] = akActor
	rhArgs[1] = iHingedHandcuffs ; chance of hinged handcuffs
	rhArgs[2] = 0
	rhArgs[3] = RHScript.GetPropertyValue("FlagAddRemoveObjectsSilently")
	return RHScript.CallFunction("CreateRandomHandcuffsEquipOnActor", rhArgs) as ObjectReference
EndFunction

Function RemoveRHKeys(ObjectReference akRestraint, Actor akSource, Actor akDest = None)
	ASS_Util.DetailedDebug("RealHandcuffs: Remove handcuff keys Restraint:" + akRestraint + " Source:" + akSource + " Dest:" + akDest)
	If akRestraint == None || akSource == None || akDest == None
		Return
	EndIf
	var[] rhArgs = new var[4]
	rhArgs[0] = akRestraint
	rhArgs[1] = akSource as ObjectReference
	rhArgs[2] = akDest as ObjectReference
	rhArgs[3] = RHScript.GetPropertyValue("FlagAddRemoveObjectsSilently")
	RHScript.CallFunction("RemoveKeysFromContainer", rhArgs)
EndFunction

Function GiveRHKeys(ObjectReference akRestraint, Actor akActor)
	ASS_Util.DetailedDebug("RealHandcuffs: Giving handcuff keys Restraint:" + akRestraint + " Actor:" + akActor)
	If akRestraint == None || akActor == None
		Return
	EndIf
	var[] rhArgs = new var[4]
	rhArgs[0] = akRestraint
	rhArgs[1] = akActor as ObjectReference
	rhArgs[2] = 1 ; quantity
	rhArgs[3] = RHScript.GetPropertyValue("FlagAddRemoveObjectsSilently")
	RHScript.CallFunction("CreateKeysInContainer", rhArgs)
EndFunction

Bool Function RHTriggerShockCollar(Actor akActor, Actor akTarget, Int aiCount = 1)
	ASS_Util.DetailedDebug("RealHandcuffs: Triggering Shock Collar Actor:" + akActor + " Target:" + akTarget + " Count:" + aiCount)
	If akActor == None || akTarget == None
		Return false
	EndIf
	ObjectReference kCollar = GetWornRHShockCollar(akTarget)
	If kCollar != None
		Var[] rhArgs = new var[2]
		rhArgs[0] = kCollar
		rhArgs[1] = true
		RHScript.CallFunction("TriggerRestraint", rhArgs)
		Return true
	Else
		Return false
	EndIf
	;var[] rhArgs = new var[3]
	;rhArgs[0] = akActor
	;rhArgs[1] = akTarget
	;rhArgs[2] = aiCount
	;Bool bSuccess = RHScript.CallFunction("NpcAimAndFireRemoteTrigger", rhArgs) as Bool
	;Return bSuccess
EndFunction

ObjectReference Function RandomRHShockCollar(Actor akActor)
	ASS_Util.DetailedDebug("RealHandcuffs: Adding Shock Collar to Actor:" + akActor)
	If akActor == None
		Return None
	EndIf
	Int iRealHandcuffsMarkIIIChance = ASS_Util.IntSetting("iRealHandcuffsMarkIIIChance:Overseer")
	var[] rhArgs = new var[4]
	rhArgs[0] = akActor
	rhArgs[1] = 0  ; zero percent chance of throbbing collar
	rhArgs[2] = iRealHandcuffsMarkIIIChance ; percent chance of MarkIII collar (more-difficult)
	rhArgs[3] = RHScript.GetPropertyValue("FlagAddRemoveObjectsSilently")
	ObjectReference rhCollar = RHScript.CallFunction("CreateRandomShockCollarEquipOnActor", rhArgs) as ObjectReference

	If rhCollar != None
		rhArgs = new var[1]
		rhArgs[0] = rhCollar
		Float Digits = RHScript.CallFunction("GetAccessCodeNumberOfDigits", rhArgs) as Float
		
		; to avoid leading-zero issues, 3-digit range is 100 - 999, 4-digit is 1000 - 9999)
		Int iMin = Math.pow(10.0, Digits - 1.0) as Int
		Int iMax = (Math.pow(10.0, Digits) - 1.0) as Int
		Int AccessCode = Utility.RandomInt(iMin, iMax)
		AssimilationShockCollarCode.SetValueInt(AccessCode)

		rhArgs = new var[2]
		rhArgs[0] = rhCollar
		rhArgs[1] = AccessCode
		RHScript.CallFunction("SetAccessCode", rhArgs)
		
		rhArgs[1] = 2
		RHScript.CallFunction("SetUnauthorizedAccessAction", rhArgs)
		
		ASS_Util.DetailedDebug("RealHandcuffs: Shock Collar Digits:" + (Digits as Int) + " Min:" + iMin + " Max:" + iMax + " AccessCode:" + AccessCode)
	EndIf

	Return rhCollar
EndFunction

ObjectReference Function GiveRHShockCollarNote(ObjectReference akContainer, ObjectReference myCollar)
	ASS_Util.DetailedDebug("RealHandcuffs: Adding Shock Collar note to Container:" + akContainer)
	If akContainer == None || myCollar == None
		Return None
	EndIf

	Var[] RHArgs = new Var[1]
	RHArgs[0] = myCollar
	Int AccessCode = rhScript.CallFunction("GetAccessCode", rhArgs) as Int
	AssimilationShockCollarCode.SetValueInt(AccessCode)
	
	ObjectReference myNote = akContainer.PlaceAtMe(AssimilationShockCollarNote, abForcePersist = false, abInitiallyDisabled = true, abDeleteWhenAble = false)
	myNote.AddTextReplacementData("CollarCode", AssimilationShockCollarCode)
	myNote.AddTextReplacementData("CollarObject", myCollar.GetBaseObject())
	akContainer.AddItem(myNote)

	ASS_Util.DetailedDebug("RealHandcuffs: Note added. Access Code:" + AccessCode)
	Return myNote
EndFunction

ObjectReference Function GiveRHShockCollarRemote(Actor akActor)
	If akActor == None
		Return None
	EndIf
	ASS_Util.DetailedDebug("RealHandcuffs: Giving Shock Collar remote to Actor:" + akActor)

	var[] rhArgs = new var[3]
	rhArgs[0] = akActor as ObjectReference
	rhArgs[1] = RHScript.GetPropertyValue("FlagInitiallyDisabled")
	rhArgs[2] = 1 ; mod = powerful transmitter 
	ObjectReference myRemote = RHScript.CallFunction("CreateRemoteTriggerWithModsCloseTo", rhArgs) as ObjectReference
	
	If myRemote != None
		akActor.AddItem(myRemote, 1, true)
		akActor.EquipItem(myRemote.GetBaseObject(), false, true)
		ASS_Util.DetailedDebug("RealHandcuffs: Remote added.")
	Else
		ASS_Util.DetailedDebug("RealHandcuffs: Remote not created.")
	EndIf

	Return myRemote
EndFunction