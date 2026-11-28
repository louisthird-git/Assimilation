Scriptname Assimilation:ASS_PickOverseer extends Quest
	{this script picks a random actor from a random location for the player assimilated faction}

Group ModScripts
	Assimilation:ASS_Enum Property ASS_Enum Auto Const Mandatory
		{Enum script}
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Assimilation Property ASS_Assimilation Auto Const Mandatory
		{Assimilation script}
EndGroup

Group ModAssets
	FormList Property Assimilation_OverseerActorSkipList Auto Const Mandatory
		{actors that cannot be an overseer}
	FormList Property Assimilation_OverseerFactionSkipList Auto Const Mandatory
		{factions that cannot be an overseer}
	FormList Property Assimilation_OverseerRaceSkipList Auto Const Mandatory
		{races that cannot be an overseer}
EndGroup

Group Locations
	LocationAlias[] Property Locations Auto Const Mandatory
		{Different faction locations}
EndGroup

Location SavedLocation
Actor SavedOverseer
Bool bStartPicking
Bool bFinishPicking

; ========================================

Location Function GetLocation()
	Return SavedLocation
EndFunction

Actor Function GetOverseer()
	Return SavedOverseer
EndFunction

Bool Function GetStartPicking()
	Return bStartPicking
EndFunction

Bool Function GetFinishPicking()
	Return bFinishPicking
EndFunction

; ======================================== EVENTS

Event OnQuestInit()
	PickOverseer()
EndEvent

; ======================================== PICK OVERSEER

Bool Function PickOverseer()
	bStartPicking = true
	String sName = GetName()

	If ASS_Assimilation.GetAssimilationInfo() == None
		ASS_Util.Debug(GetName() + ": No AssimilationInfo")
		Return false
	EndIf

	Int iAssimilatedFaction = ASS_Assimilation.GetAssimilationInfo().pFaction

	If iAssimilatedFaction < 0 || iAssimilatedFaction >= Locations.Length
		ASS_Util.Debug(GetName() + ": Invalid faction index " + iAssimilatedFaction)
		Return false
	EndIf

	String sAssimilatedFactionName = ASS_Enum.GetFactionName(iAssimilatedFaction)
	ASS_Util.Debug(sName + ": Picking Overseer Faction:" + sAssimilatedFactionName + "(" + iAssimilatedFaction + ")")
	LocationAlias loc_alias = Locations[iAssimilatedFaction]
	If loc_alias != None
		ASS_Util.DetailedDebug(sName + ": LocationAlias:" + loc_alias)
		Location loc = loc_alias.GetLocation()
		If loc != None
			ASS_Util.DetailedDebug(sName + ": Location:" + loc + "(" + loc.GetName() + ")")
			EncounterZone zone = loc.GetEncounterZone()
			If zone != None
				Actor[] kActors = zone.GetActors()
				ASS_Util.DetailedDebug(sName + ": EncounterZone:" + zone + " Actors:" + kActors.Length)
				Actor[] overseers = new Actor[kActors.Length]
				Int i = 0
				Int n = 0
				While i < kActors.Length
					Actor kActor = kActors[i]
					Int iFaction = ASS_Util.DetermineFaction(kActor)
					Bool bInFactionSkipList = IsInFactionFormList(Assimilation_OverseerFactionSkipList, kActor)
					Bool bInRaceSkipList = IsInRaceFormList(Assimilation_OverseerRaceSkipList, kActor)
					Bool bInActorSkipList = Assimilation_OverseerActorSkipList.Find(kActor) >= 0
					Bool bDead = kActor.IsDead()
					Bool bUnconscious = kActor.IsUnconscious()
					Bool bArrested = kActor.IsArrested()
					Bool bTeammate = kActor.IsPlayerTeammate()
					Bool bChild = kActor.IsChild()
					String sMessage = " Overseer:" + kActor + " DisplayName:" + kActor.GetDisplayName() + " Faction:" + ASS_Enum.GetFactionName(iFaction) + "(" + iFaction + ") Race:" + kActor.GetRace() + " Dead:" + bDead + " Unconscious:" + bUnconscious + " Arrested:" + bArrested + " Teammate:" + bTeammate + " Child:" + bChild + " InSkipActor:" + bInActorSkipList + " InSkipFaction:" + bInFactionSkipList + " InSkipRace:" + bInRaceSkipList
					If !bDead && !bUnconscious && !bArrested && !bTeammate && !bChild && iFaction == iAssimilatedFaction && !bInActorSkipList && !bInFactionSkipList && !bInRaceSkipList
						overseers[n] = kActor
						n += 1
						ASS_Util.DetailedDebug(sName + ": Added #" + i + " Valid" + sMessage)
					Else
						ASS_Util.DetailedDebug(sName + ": Skipped #" + i + " Invalid" + sMessage)
					EndIf
					i += 1
				EndWhile
				If n > 0
					Actor overseer = overseers[Utility.RandomInt(0, n-1)]
					ASS_Util.Debug(sName + ": ValidCount:" + n + " Overseer:" + overseer + " DisplayName:" + overseer.GetDisplayName())
					SavedLocation = loc
					SavedOverseer = overseer
					bFinishPicking = true
					Return true
				Else
					ASS_Util.Debug(sName + ": No Overseer Actors found for EncounterZone:" + zone)
				EndIf
			Else
				ASS_Util.Debug(sName + ": No EncounterZone for Location:" + loc + " Name:" + loc.GetName())
			EndIf
		Else
			ASS_Util.Debug(sName + ": No Location for LocationAlias:" + loc_alias)
		EndIf
	Else
		ASS_Util.Debug(sName + ": No LocationAlias for Faction:" + sAssimilatedFactionName + "(" + iAssimilatedFaction + ")")
	EndIf
	bFinishPicking = true
	Return false
EndFunction

Bool Function IsInFactionFormList(FormList akFormList, Actor akActor)
	Int i = 0
	Int n = akFormList.GetSize()
	While i < n
		Faction f = akFormList.GetAt(i) as Faction
		If akActor.IsInFaction(f)
			Return true
		EndIf
		i += 1
	EndWhile
	Return false
EndFunction

Bool Function IsInRaceFormList(FormList akFormList, Actor akActor)
	Int i = 0
	Int n = akFormList.GetSize()
	While i < n
		Race f = akFormList.GetAt(i) as Race
		If akActor.GetRace() == f
			Return true
		EndIf
		i += 1
	EndWhile
	Return false
EndFunction
