Scriptname Assimilation:ASS_HelpMail extends Quest Conditional
	{Deliver parcel}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utility script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
	Assimilation:ASS_HelpMail_SourceMailbox Property ASS_HelpMail_SourceMailbox Auto Const Mandatory
		{Source mailbox script}
	Assimilation:ASS_HelpMail_DestinationMailbox Property ASS_HelpMail_DestinationMailbox Auto Const Mandatory
		{Destination mailbox script}
EndGroup

Group GameAssets
	GlobalVariable Property GameDaysPassed Auto Const Mandatory
		{the game days passed}
EndGroup

Group ModAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{the partner}
	ReferenceAlias Property Alias_SourceMailbox Auto Const Mandatory
		{the source mailbox}
	ReferenceAlias Property Alias_DestinationMailbox Auto Const Mandatory
		{the destination mailbox}
	ReferenceAlias Property Alias_DestinationActor Auto Const Mandatory
		{the destination actor}
	ReferenceAlias Property Alias_Parcel Auto Const Mandatory
		{the MacGuffin}
	FormList Property Assimilation_HelpMail_ContainerList Auto Const Mandatory
		{the list of mailbox containers}
	FormList Property Assimilation_HelpMail_LetterList Auto Const Mandatory
		{the list of all letters}
	FormList Property Assimilation_HelpMail_UsedLetterList Auto Const Mandatory
		{the list of used letters}
	Book Property Assimilation_HelpMail_LetterWrapper Auto Const Mandatory
		{the letter wrapper}
	Book Property Assimilation_HelpMail_PackageWrapper Auto Const Mandatory
		{the package wrapper}
	FormList Property Assimilation_HelpMail_HatList Auto Const Mandatory
		{the list of postman hats}
	FormList Property Assimilation_HelpMail_ClothesList Auto Const Mandatory
		{the list of postman clothes}
	Int Property BaseBonusAmount Auto Const Mandatory
		{the base bonus amount with less for longer deliveries}
	Float Property DeliveryDays Auto Const Mandatory
		{the number of delivery days allowed}
EndGroup

Group FactionAssets
	ReferenceAlias Property Alias_DiscipleActor Auto Const Mandatory
		{The Disciples}
	ReferenceAlias Property Alias_OperatorActor Auto Const Mandatory
		{The Operators}
	ReferenceAlias Property Alias_PackActor Auto Const Mandatory
		{The Pack}
	ReferenceAlias Property Alias_RustDevilActor Auto Const Mandatory
		{The Rust Devils}
	ReferenceAlias Property Alias_ForgedActor Auto Const Mandatory
		{The Forged}
	ReferenceAlias Property Alias_TrapperActor Auto Const Mandatory
		{The Trappers}
	ReferenceAlias Property Alias_TriggermanActor Auto Const Mandatory
		{The Triggermen}
	ReferenceAlias Property Alias_RaiderActor Auto Const Mandatory
		{Raiders}
	ReferenceAlias Property Alias_GunnerActor Auto Const Mandatory
		{Gunners}
	ReferenceAlias Property Alias_ChildOfAtomActor Auto Const Mandatory
		{Children of Atom}
	ReferenceAlias Property Alias_SuperMutantActor Auto Const Mandatory
		{Super Mutants}
	ReferenceAlias Property Alias_RailroadActor Auto Const Mandatory
		{The Railroad}
	ReferenceAlias Property Alias_BrotherhoodOfSteelActor Auto Const Mandatory
		{The Brotherhood of Steel}
	ReferenceAlias Property Alias_InstituteActor Auto Const Mandatory
		{The Institute}
	ReferenceAlias Property Alias_MinutemanActor Auto Const Mandatory
		{The Minutemen}
	ReferenceAlias Property Alias_HubologistActor Auto Const Mandatory
		{Hubologists}
	ReferenceAlias Property Alias_AtomCatActor Auto Const Mandatory
		{The Atom Cats}
	ReferenceAlias Property Alias_OtherActor Auto Const Mandatory
		{Other factions}
EndGroup

Group ConditionalAssets
	Int Property ParcelType Auto Conditional
		{0=unset, 1=parcel is letter, 2=parcel is package}
	Int Property ParcelSource Auto Conditional
		{0=unset, 1=source is partner, 2=source is mailbox}
	Int Property ParcelDestination Auto Conditional
		{0=unset, 1=destination is actor, 2=destination is mailbox}
	Int Property QuestType Auto Conditional
		{0=unset, 1=letter partner to actor, 2=letter partner to mailbox, 3=package partner to actor, 4=package partner to mailbox, 5=letter mailbox to actor, 6=letter mailbox to mailbox, 7=package mailbox to actor, 8=package mailbox to mailbox}
	Int Property OfferAmount Auto Conditional
		{the offer amount in caps}
	Int Property RewardAmount Auto Conditional
		{the reward amount in caps}
	Int Property RewardUpfront Auto Conditional
		{the reward upfront divisor amount in caps for example 2=half pay}
	Int Property ExtortAmount Auto Conditional
		{the extorted amount on delivery}
	Int Property BonusAmount Auto Conditional
		{the amount of bonus}
	Bool Property ParcelGiven Auto Conditional
		{if the parcel was given}
	Bool Property ParcelOpened Auto Conditional
		{if the parcel was opened}
	Float Property DeliveryStartTime Auto Conditional
		{the time when delivery started}
	Float Property DeliveryFinishTime Auto Conditional
		{the time when delivery finished}
	Float Property DeliveryDuration Auto Conditional
		{the delivery duration}
	Float Property BonusScale Auto Conditional
		{the bonus scale from 0.0 - 1.0 for how fast it was, 0.0=instant, 1.0=took the whole time}
	Bool Property LettersAvailable Auto Conditional
		{there are letters that have not been used, total letters list does not equal used letters list} 
EndGroup

Bool bShutdown = false

; ======================================== EVENTS

Event OnQuestInit()
	LettersAvailable = Assimilation_HelpMail_UsedLetterList.GetSize() < Assimilation_HelpMail_LetterList.GetSize()
	SetupDestinationActor()
	ASS_Util.DetailedDebug(GetName() + ": Init LettersAvailable:" + LettersAvailable)
EndEvent

Event OnQuestShutdown()
	ASS_Util.DetailedDebug(GetName() + ": Shutdown")
EndEvent

Event OnReset()
	ASS_Util.DetailedDebug(GetName() + ": Reset")
EndEvent

Event OnStageSet(int auiStageID, int auiItemID)
	ASS_Util.DetailedDebug(GetName() + ": Stage Set " + auiStageID)
EndEvent

; ======================================== UTILITY

Function SetupDestinationActor()
	Int f = ASS_Faction.GetAssimilatedFactionEnum()
	ObjectReference r
	If f == ASS_Enum.EFactionRaider
		r = Alias_RaiderActor.GetRef()
	ElseIf f == ASS_Enum.EFactionGunner
		r = Alias_GunnerActor.GetRef()
	ElseIf f == ASS_Enum.EFactionChildrenOfAtom
		r = Alias_ChildOfAtomActor.GetRef()
	ElseIf f == ASS_Enum.EFactionTriggermen
		r =Alias_TriggermanActor.GetRef()
	ElseIf f == ASS_Enum.EFactionForged
		r = Alias_ForgedActor.GetRef()
	ElseIf f == ASS_Enum.EFactionRailroad
		r = Alias_RailroadActor.GetRef()
	ElseIf f == ASS_Enum.EFactionBrotherhoodOfSteel
		r = Alias_BrotherhoodOfSteelActor.GetRef()
	ElseIf f == ASS_Enum.EFactionInstitute
		r = Alias_InstituteActor.GetRef()
	ElseIf f == ASS_Enum.EFactionMinutemen
		r = Alias_MinutemanActor.GetRef()
	ElseIf f == ASS_Enum.EFactionMutant
		r = Alias_SuperMutantActor.GetRef()
	ElseIf f == ASS_Enum.EFactionRustDevil
		r = Alias_RustDevilActor.GetRef()
	ElseIf f == ASS_Enum.EFactionTrapper
		r = Alias_TrapperActor.GetRef()
	ElseIf f == ASS_Enum.EFactionOperator
		r = Alias_OperatorActor.GetRef()
	ElseIf f == ASS_Enum.EFactionPack
		r = Alias_PackActor.GetRef()
	ElseIf f == ASS_Enum.EFactionDisciple
		r = Alias_DiscipleActor.GetRef()
	ElseIf f == ASS_Enum.EFactionHubologist
		r = Alias_HubologistActor.GetRef()
	ElseIf f == ASS_Enum.EFactionAtomCat
		r = Alias_AtomCatActor.GetRef()
	Else
		r = Alias_OtherActor.GetRef()
	EndIf
	Alias_DestinationActor.ForceRefTo(r)
	If Alias_DestinationActor != None && Alias_DestinationActor.GetActorRef() != None
		Alias_DestinationActor.GetActorRef().EvaluatePackage(true)
	EndIf
	ASS_Util.Debug(GetName() + ": SetupDestinationActor  Faction:" + ASS_Enum.FN(f) + "(" + f + ") Actor:" + r)
EndFunction

Bool Function GetParcelGiven()
	Return ParcelGiven
EndFunction

Function SetParcelGiven(Bool abParcelGiven)
	If IsRunning()
		ParcelGiven = abParcelGiven
	EndIf
EndFunction

Bool Function GetParcelOpened()
	Return ParcelOpened
EndFunction

Function SetParcelOpened(Bool abParcelOpened)
	If IsRunning()
		ParcelOpened = abParcelOpened
	EndIf
EndFunction

Function Initialize(Int aiQuestType)
	QuestType = aiQuestType
	OfferAmount = 100
	RewardAmount = 400
	RewardUpfront = 2
	ParcelOpened = false
	BonusAmount = 0
	BonusScale = 0.0

	Bool fromMailbox = (aiQuestType == 5 || aiQuestType == 6 || aiQuestType == 7 || aiQuestType == 8)
	Bool toMailbox   = (aiQuestType == 2 || aiQuestType == 4 || aiQuestType == 6 || aiQuestType == 8)
	Bool isPackage   = (aiQuestType == 3 || aiQuestType == 4 || aiQuestType == 7 || aiQuestType == 8)

	If !toMailbox && Alias_DestinationActor == None || Alias_DestinationActor.GetRef() == None
		Stop()
	EndIf

	If isPackage
		ParcelType = 2
	Else
		ParcelType = 1
	EndIf

	If toMailbox
		ParcelDestination = 2
		ExtortAmount = 0
	Else
		ParcelDestination = 1
		ExtortAmount = 200
	EndIf

	If fromMailbox
		ParcelSource = 2
		AddParcelToSourceMailbox()
	Else
		ParcelSource = 1
		AddParcelToPartner()
	EndIf
EndFunction

Function StartDelivery()
	DeliveryStartTime = GameDaysPassed.GetValue()

	Bool giveToPlayer = (QuestType == 1 || QuestType == 2 || QuestType == 3 || QuestType == 4)
	Bool hasSourceMailbox = (QuestType == 5 || QuestType == 6 || QuestType == 7 || QuestType == 8)
	Bool hasDestinationMailbox = (QuestType == 2 || QuestType == 4 || QuestType == 6 || QuestType == 8)

	If giveToPlayer
		GiveParcelToPlayer()
	EndIf

	If hasSourceMailbox
		ASS_HelpMail_SourceMailbox.AddParcelFilter()
	EndIf

	If hasDestinationMailbox
		ASS_HelpMail_DestinationMailbox.AddParcelFilter()
	EndIf

	SetStage(100)
EndFunction

Function FinishDelivery()
	DeliveryFinishTime = GameDaysPassed.GetValue()
	DeliveryDuration = DeliveryFinishTime - DeliveryStartTime
	If DeliveryDuration < DeliveryDays  ; award if less than DeliveryDays
		BonusScale = (DeliveryDays - DeliveryDuration) / DeliveryDays
		BonusAmount = (BonusScale * BaseBonusAmount) as Int
	EndIf

	If QuestType == 1 || QuestType == 3 || QuestType == 5 || QuestType == 7
		GiveParcelToDestinationActor()
	EndIf

	SetStage(300)
EndFunction

Function GiveBonus()
	If BonusAmount > 0
		Game.GivePlayerCaps(BonusAmount)
	EndIf
EndFunction

Function EvaluatePartnerPackage()
	ASS_Util.EvaluateActorPackage(Alias_Partner.GetActorRef())
EndFunction

Function FinishHelpQuest()
	If !bShutdown
		bShutdown = true
		RemoveParcel()
		ASS_API.FinishHelpQuest(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function SucceedQuest()
	SetStage(400)
EndFunction

Function Success()
	If !bShutdown
		bShutdown = true
		RemoveParcel()
		ASS_API.FinishHelpQuestSuccess(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function FailQuest()
	SetStage(500)
EndFunction

Function Failure()
	If !bShutdown
		bShutdown = true
		RemoveParcel()
		ASS_API.FinishHelpQuestFailure(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Form Function PickParcel()
	If ParcelType == 1 && Assimilation_HelpMail_LetterWrapper != None && PlayerRef.GetItemCount(Assimilation_HelpMail_LetterWrapper) == 0
		Return Assimilation_HelpMail_LetterWrapper
	EndIf

	If ParcelType == 2 && Assimilation_HelpMail_PackageWrapper != None && PlayerRef.GetItemCount(Assimilation_HelpMail_PackageWrapper) == 0
		Return Assimilation_HelpMail_PackageWrapper
	EndIf

	ASS_Util.Debug("No valid parcel wrapper available or player already has one")
	Return None
EndFunction

Function AddParcelToPartner()
	Form f = PickParcel()
	If f != None && Alias_Partner != None && Alias_Partner.GetActorRef() != None
		ObjectReference o = Alias_Partner.GetActorRef().PlaceAtMe(f)
		If o != None
			Alias_Parcel.ForceRefTo(o)
			Alias_Partner.GetActorRef().AddItem(o)
		Else
			Stop()
		EndIf
	Else
		Stop()
	EndIf
EndFunction

Function AddParcelToSourceMailbox()
	Form f = PickParcel()
	If f != None && Alias_SourceMailbox != None && Alias_SourceMailbox.GetRef() != None
		ObjectReference o = Alias_SourceMailbox.GetRef().PlaceAtMe(f)
		If o != None
			Alias_Parcel.ForceRefTo(o)
			Alias_SourceMailbox.GetRef().AddItem(o)
		Else
			Stop()
		EndIf
	Else
		Stop()
	EndIf
EndFunction

Function RemoveParcel()
	If Alias_Parcel != None && Alias_Parcel.GetRef() != None
		ObjectReference ref = Alias_Parcel.GetRef()
		RemoveFromContainer(ref.GetContainer(), ref)
		RemoveFromActor(PlayerRef, ref)
		If Alias_Partner != None
			RemoveFromActor(Alias_Partner.GetActorRef(), ref)
		EndIf
		If Alias_DestinationActor != None
			RemoveFromActor(Alias_DestinationActor.GetActorRef(), ref)
		EndIf
	EndIf
EndFunction

Function RemoveFromContainer(ObjectReference akContainer, ObjectReference akReference)
	If akContainer != None && akReference != None
		Int iCount = akContainer.GetItemCount(akReference)
		If iCount > 0
			akContainer.RemoveItem(akReference, iCount, true)
		EndIf
	EndIf
EndFunction

Function RemoveFromActor(Actor akActor, ObjectReference akReference)
	If akActor != None && akReference != None
		Int iCount = akActor.GetItemCount(akReference)
		If iCount > 0
			akActor.RemoveItem(akReference, iCount, true)
		EndIf
	EndIf
EndFunction

Function GiveUniformToPlayer()
	ObjectReference o

	Form h = Assimilation_HelpMail_HatList.GetAt(Utility.RandomInt(0, Assimilation_HelpMail_HatList.GetSize() - 1))
	o = PlayerRef.PlaceAtMe(h)
	If o != None
		PlayerRef.AddItem(o)
	EndIf

	Form c = Assimilation_HelpMail_ClothesList.GetAt(Utility.RandomInt(0, Assimilation_HelpMail_ClothesList.GetSize() - 1))
	o = PlayerRef.PlaceAtMe(c)
	If o != None
		PlayerRef.AddItem(o)
	EndIf
EndFunction

Function GiveParcelToPlayer()
	If Alias_Partner != None && Alias_Partner.GetActorRef() != None && Alias_Parcel != None && Alias_Parcel.GetRef() != None && Alias_Partner.GetActorRef().GetItemCount(Alias_Parcel.GetRef()) > 0
		Alias_Partner.GetActorRef().RemoveItem(Alias_Parcel.GetRef(), 1, false, PlayerRef)
	EndIf
EndFunction

Function GiveParcelToPartner()
	If Alias_Partner != None && Alias_Partner.GetActorRef() != None && Alias_Parcel != None && Alias_Parcel.GetRef() != None && PlayerRef.GetItemCount(Alias_Parcel.GetRef()) > 0
		PlayerRef.RemoveItem(Alias_Parcel.GetRef(), 1, false, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function GiveParcelToDestinationActor()
	If Alias_DestinationActor != None && Alias_DestinationActor.GetActorRef() != None && Alias_Parcel != None && Alias_Parcel.GetRef() != None && PlayerRef.GetItemCount(Alias_Parcel.GetRef()) > 0
		PlayerRef.RemoveItem(Alias_Parcel.GetRef(), 1, false, Alias_DestinationActor.GetActorRef())
	EndIf
EndFunction

Function RepGain()
	ASS_Faction.UpdateRepSupport(true)
EndFunction

Function RepLoss()
	ASS_Faction.UpdateRepSupport(false)
EndFunction

Function RepBigLoss()
	ASS_Faction.UpdateRepHelp(false)
EndFunction
