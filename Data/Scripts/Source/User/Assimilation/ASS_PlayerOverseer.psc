Scriptname Assimilation:ASS_PlayerOverseer extends ReferenceAlias
	{player actions in quest}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Deps Property ASS_Deps Auto Const Mandatory
		{Deps script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
	Assimilation:ASS_Theft Property ASS_Theft Auto Const Mandatory
		{Theft script}
	Assimilation:ASS_Overseer Property ASS_Overseer Auto Const Mandatory
		{Overseer script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
	Assimilation:ASS_PickOverseer Property ASS_PickOverseer Auto Const Mandatory
		{Pick Overseer script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Group ModAssets
	Quest Property AssimilationPickOverseerQuest Auto Const Mandatory
		{Overseer Picking Quest}
	Quest Property AssimilationTheftQuest Auto Const Mandatory
		{Theft Quest}
	Quest Property AssimilationQuest Auto Const Mandatory
		{Assimilation Quest}
	FormList Property Assimilation_SpawnMarkerList Auto Const Mandatory
		{The markers allowed for spawn points}

	Int Property PickOverseerCount Auto Const Mandatory
		{The number of times to try picking an overseer}
	Int Property WaitCount Auto Const Mandatory
		{The number of times to wait for quest to start/stop}
	Float Property WaitAmount Auto Const Mandatory
		{The time to wait for quest to start/stop}
EndGroup

ObjectReference kShockCollar = None
ObjectReference kSpawnMarker = None

; ======================================== REFERENCES

ObjectReference Function GetShockCollar()
	Return kShockCollar
EndFunction

Function SetShockCollar(ObjectReference akShockCollar)
	kShockCollar = akShockCollar
EndFunction

; ======================================== EVENTS

Event OnAliasInit()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnAliasInit Actor:" + GetActorRef())

	If !AssimilationQuest.IsRunning()
		ASS_Util.Log(GetOwningQuest().GetName() + ": ERROR: Overseer not allowed when not assimilated")
		GetOwningQuest().SetStage(400)
		Return
	EndIf

	Bool bSuccess = PickOverseer()
	If !bSuccess
		ASS_Util.Debug(GetOwningQuest().GetName() + ": WARNING: An Overseer could not be found")
		GetOwningQuest().SetStage(400)
		Return
	EndIf

	ASS_Overseer.StartOverseer()

	ASS_Overseer.SetCollarFlags(GetActorRef())

	SetShockCollar(LockActorRef(ASS_Overseer.GetSavedOverseer()))
EndEvent

Event OnAliasShutdown()
	UnlockActorRef(GetShockCollar())
	ASS_Overseer.StopOverseer()
	StopPickQuest()
EndEvent

Event OnLocationChange(Location akOldLoc, Location akNewLoc)
	If kSpawnMarker != None
		Float fCurrentDistance = kSpawnMarker.GetDistance(PlayerRef)
		Float fSpawnDistance = ASS_Util.BoundedIntSetting("iReminderGroupDistance:Overseer", 1000, 10000) as Float

		If fCurrentDistance < fSpawnDistance
			ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Spawn Marker not greater than " + fSpawnDistance + " at Distance:" + fCurrentDistance)
			Return
		EndIf

		If PlayerRef.HasDetectionLOS(kSpawnMarker)
			ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Spawn Marker still visible to player.")
			Return
		EndIf

		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Spawning Reminder Group at marker:" + kSpawnMarker)
		ASS_Overseer.SendReminderGroup(kSpawnMarker)
		kSpawnMarker = None
		Return
	EndIf

	If ASS_Overseer.GetSaveMarker()
		Float fSpawnRadius = ASS_Util.BoundedIntSetting("iReminderGroupRadius:Overseer", 1000, 10000) as Float
		kSpawnMarker = Game.FindClosestReferenceOfAnyTypeInListFromRef(Assimilation_SpawnMarkerList, GetRef(), fSpawnRadius)
		If kSpawnMarker != None
			ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Found Spawn Marker " + kSpawnMarker + " in Radius:" + fSpawnRadius)
			ASS_Overseer.SetSaveMarker(false)
		Else
			ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Spawn Marker Not Found in Radius:" + fSpawnRadius)
		EndIf
	EndIf
EndEvent

; ======================================== OVERSEER

Bool Function PickOverseer()
	StopPickQuest()
	Bool b = new Bool[0]
	Int i = 0
	While i < PickOverseerCount
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": PickOverseer #" + i + " Start")
		StartPickQuest()
		Location loc = ASS_PickOverseer.GetLocation()
		Actor overseer = ASS_PickOverseer.GetOverseer()
		If loc != None && overseer != None
			ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": PickOverseer #" + i + " MATCH Location:" + loc + " Overseer:" + overseer)
			ASS_Overseer.SetSavedLocation(loc)
			ASS_Overseer.SetSavedOverseer(overseer)
			Return true
		Else
			ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": PickOverseer #" + i + " No Match. Location:" + loc + " Overseer:" + overseer)
			StopPickQuest()
		EndIf
		i += 1
	EndWhile
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": PickOverseer matched no Overseer for " + PickOverseerCount + " attempted locations")
	Return false
EndFunction

Function StartPickQuest()
	If !AssimilationPickOverseerQuest.IsRunning()
		AssimilationPickOverseerQuest.Start()
		Int i = 0
		While i < WaitCount && (!AssimilationPickOverseerQuest.IsRunning() || !ASS_PickOverseer.GetStartPicking() || !ASS_PickOverseer.GetFinishPicking())
			Utility.Wait(WaitAmount)
			i += 1
		EndWhile
	EndIf
EndFunction

Function StopPickQuest()
	If AssimilationPickOverseerQuest.IsRunning()
		AssimilationPickOverseerQuest.Stop()
		Int i = 0
		While i < WaitCount && AssimilationPickOverseerQuest.IsRunning()
			Utility.Wait(WaitAmount)
			i += 1
		EndWhile
	EndIf
EndFunction

; ======================================== COLLAR

ObjectReference Function LockActorRef(Actor akOverseer)
	Return ASS_Overseer.EquipShockCollar(GetActorRef(), akOverseer, ASS_Overseer.Collar, ASS_Overseer.RealHandcuffsCollar)
EndFunction

Function UnlockActorRef(ObjectReference akCollar)
	ASS_Overseer.UnequipShockCollar(GetActorRef(), akCollar)
EndFunction
