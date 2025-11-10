Scriptname Assimilation:ASS_HelpRivalRaiderReturn extends Quest
	{Return what is left of a rival Raider gang member}

Group ModScripts
	Assimilation:ASS_API Property ASS_API Auto Const Mandatory
		{API script}
EndGroup

Group ModAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{the partner}
	ReferenceAlias Property Alias_RaiderBoss Auto Const Mandatory
		{the Raider boss}
	MiscObject Property AssimilationRaiderSkull Auto Const Mandatory
		{the MacGuffin}
EndGroup

Bool bShutdown = false

; ======================================== UTILITY

Function EvaluatePartnerPackage()
	Actor a = Alias_Partner.GetActorRef()
	If a
		a.EvaluatePackage(true)
	EndIf
EndFunction

Function FinishHelpQuest()
	If !bShutdown
		bShutdown = true
		RemoveSkulls()
		ASS_API.FinishHelpQuest(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function Success()
	If !bShutdown
		bShutdown = true
		RemoveSkulls()
		ASS_API.FinishHelpQuestSuccess(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function Failure()
	If !bShutdown
		bShutdown = true
		RemoveSkulls()
		ASS_API.FinishHelpQuestFailure(Self, Alias_Partner.GetActorRef())
	EndIf
EndFunction

Function RemoveSkulls()
	Actor kActor
	Int iCount = PlayerRef.GetItemCount(AssimilationRaiderSkull)
	If iCount > 0
		PlayerRef.RemoveItem(AssimilationRaiderSkull, iCount, true)
	EndIf
	If Alias_Partner != None && Alias_Partner.GetActorRef() != None
		kActor = Alias_Partner.GetActorRef()
		iCount = kActor.GetItemCount(AssimilationRaiderSkull)
		If iCount > 0
			kActor.RemoveItem(AssimilationRaiderSkull, iCount, true)
		EndIf
	EndIf
	If Alias_RaiderBoss != None && Alias_RaiderBoss.GetActorRef() != None
		kActor = Alias_RaiderBoss.GetActorRef()
		iCount = kActor.GetItemCount(AssimilationRaiderSkull)
		If iCount > 0
			kActor.RemoveItem(AssimilationRaiderSkull, iCount, true)
		EndIf
	EndIf
EndFunction

Function GiveSkullToPlayer()
	If Alias_Partner != None && Alias_Partner.GetActorRef() != None
		Alias_Partner.GetActorRef().RemoveItem(AssimilationRaiderSkull, 1, false, PlayerRef)
	EndIf
EndFunction

Function GiveSkullToRaiderBoss()
	If Alias_RaiderBoss != None && Alias_RaiderBoss.GetActorRef() != None
		PlayerRef.RemoveItem(AssimilationRaiderSkull, 1, false, Alias_RaiderBoss.GetActorRef())
	EndIf
EndFunction