Scriptname Assimilation:ASS_PartnerBehavior extends ReferenceAlias
	{Partner Behavior before assimilation}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}
	Assimilation:ASS_Behavior Property ASS_Behavior Auto Const Mandatory
		{Behavior script}
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
		{Retribution script}
EndGroup

Group GameAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
EndGroup

Group ModAssets
	String Property AliasName Auto Const Mandatory
		{the alias name}
	Keyword Property AssimilationCombat Auto Const Mandatory
		{from combat}
	FormList Property Assimilation_ForceSceneKeywordList Auto Const Mandatory
		{actor keywords where affect is forced}
	FormList Property Assimilation_ForceSceneFactionList Auto Const Mandatory
		{actor factions where affect is forced}
	FormList Property Assimilation_ForceSceneRaceList Auto Const Mandatory
		{actor races where affect is forced}
	Int Property RefStartDistance Auto Const Mandatory
		{the reference starting distance to player}
EndGroup

Bool bAssimilationFriendsRetribution
Bool bAssimilationEnemiesRetribution

; ========================================

Actor Function GetPartner()
	Actor kActor = GetActorRef()
	If kActor == None
		kActor = ASS_Behavior.GetSavedPartner()
	EndIf
	Return kActor
EndFunction

; ======================================== EVENTS

Event OnAliasInit()
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")
	bAssimilationEnemiesRetribution = ASS_Util.BoolSetting("bAssimilationEnemies:Retribution")

	Actor kActor = GetPartner()
	If kActor != None
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasInit: " + AliasName + ":" + kActor + " DisplayName:" + kActor.GetDisplayName())
		ASS_Util.StopCombat(kActor, false)
		If kActor != None && kActor.GetCrimeFaction() != None && kActor.HasKeyword(AssimilationCombat) && ASS_Util.IsFriendly(ASS_Util.DetermineFaction(kActor))
			kActor.GetCrimeFaction().SetPlayerEnemy(false)
		EndIf
		RegisterForHitEvent(kActor)
		ASS_Behavior.SetSavedPartner(kActor)
		Bool bKeywordMatch = HasKeywordList(Assimilation_ForceSceneKeywordList, kActor)
		Bool bFactionMatch = IsInFactionList(Assimilation_ForceSceneFactionList, kActor)
		Bool bRaceMatch = Assimilation_ForceSceneRaceList.Find(kActor.GetRace()) >= 0
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Match Keyword:" + bKeywordMatch + " Faction:" + bFactionMatch + " Race:" + bRaceMatch)
		If bKeywordMatch || bFactionMatch || bRaceMatch
			ASS_Behavior.ForceAffect()
		ElseIf RefStartDistance > 0
			ASS_Util.MoveActorToActor(kActor, PlayerRef, RefStartDistance)
		EndIf
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasInit: " + AliasName + ":" + kActor)
	EndIf
EndEvent

Event OnAliasReset()
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")
	bAssimilationEnemiesRetribution = ASS_Util.BoolSetting("bAssimilationEnemies:Retribution")

	Actor kActor = GetPartner()
	If kActor != None
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasReset: " + AliasName + ":" + kActor + " DisplayName:" + kActor.GetDisplayName())
		RegisterForHitEvent(kActor)
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasReset: " + AliasName + ":" + kActor)
	EndIf
EndEvent

Event OnAliasShutdown()
	Actor kActor = GetPartner()
	If kActor != None
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasShutdown: " + AliasName + ":" + kActor + " DisplayName:" + kActor.GetDisplayName())
		UnregisterForHitEvent(kActor)
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasShutdown: " + AliasName + ":" + kActor)
	EndIf
	ASS_Behavior.SetSavedPartner(None)
EndEvent

Event OnDeath(Actor akKiller)
	Actor kActor = GetPartner()
	If kActor != None
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": " + AliasName + " Actor:" + kActor + " was killed by Actor:" + akKiller)
		UnregisterForHitEvent(kActor)

		; player killed the partner but assimilation has not started (otherwise it tracks the partner death)
		Bool bAssimilationRetributionDisabled = !ASS_Faction.Assimilated() || (!bAssimilationFriendsRetribution && !bAssimilationEnemiesRetribution)
		If akKiller == PlayerRef && bAssimilationRetributionDisabled
			ASS_Retribution.StartRetribution(kActor)
		EndIf
	Else
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": " + AliasName + " was killed by Actor:" + akKiller)
	EndIf
	GetOwningQuest().Stop()
EndEvent

Event OnCombatStateChanged(Actor akTarget, int aeCombatState)
	If akTarget != None && akTarget != PlayerRef
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnCombatStateChanged: " + AliasName + " - Add Combatant. Actor:" + akTarget + " DisplayName:" + akTarget.GetDisplayName())
		ASS_Behavior.AddCombatant(akTarget)
	EndIf
EndEvent

Event OnHit(ObjectReference akTarget, ObjectReference akAggressor, Form akSource, Projectile akProjectile, bool abPowerAttack, bool abSneakAttack, bool abBashAttack, bool abHitBlocked, string apMaterial)
	Actor kActor = GetPartner()
	Actor kAttacker = akAggressor as Actor
	If akTarget != None && kActor != None && akTarget == kActor
		Actor p = PlayerRef
		If kAttacker == p
			ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnHit: " + AliasName + " - Start Combat & Stop Quest. Actor:" + kActor + " DisplayName:" + kActor.GetDisplayName())
			If !p.IsDead() && !kActor.IsDead()
				kActor.StartCombat(kAttacker)
			EndIf
			GetOwningQuest().Stop()
			Return
		EndIf
		RegisterForHitEvent(kActor)
	EndIf
EndEvent

; ======================================== UTILITY

Bool Function IsInFactionList(FormList akList, Actor a)
	Int n = akList.GetSize()
	Int i = 0
	While i < n
		Faction f = akList.GetAt(i) as Faction
		If a.IsInFaction(f)
			Return true
		EndIf
		i += 1
	EndWhile
	Return false
EndFunction

Bool Function HasKeywordList(FormList akList, Actor a)
	Int n = akList.GetSize()
	Int i = 0
	While i < n
		Keyword k = akList.GetAt(i) as Keyword
		If a.HasKeyword(k)
			Return true
		EndIf
		i += 1
	EndWhile
	Return false
EndFunction