Scriptname Assimilation:ASS_CombatantsBehavior extends RefCollectionAlias
	{RefCollectionAlias Behavior script for actors in combat}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script used for logging}
	Assimilation:ASS_Faction Property ASS_Faction Auto Const Mandatory
		{Faction script}	
	Assimilation:ASS_Behavior Property ASS_Behavior Auto Const Mandatory
		{Behavior script used to add combatants}
	Assimilation:ASS_Retribution Property ASS_Retribution Auto Const Mandatory
		{Retribution script}
EndGroup

Group ModAssets
	Actor Property PlayerRef Auto Const Mandatory
		{the player}
	String Property AliasName Auto Const Mandatory
		{the name of the alias that appears in log messages}
	Keyword Property AssimilationReserved Auto Const Mandatory
		{Reference has already been reserved}
EndGroup

Bool bAssimilationFriendsRetribution
Bool bAssimilationEnemiesRetribution

; ======================================== EVENTS

Event OnAliasInit()
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")
	bAssimilationEnemiesRetribution = ASS_Util.BoolSetting("bAssimilationEnemies:Retribution")

	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasInit: " + AliasName + " Count:" + GetCount())
	RegisterEvents()
EndEvent

Event OnAliasReset()
	bAssimilationFriendsRetribution = ASS_Util.BoolSetting("bAssimilationFriends:Retribution")
	bAssimilationEnemiesRetribution = ASS_Util.BoolSetting("bAssimilationEnemies:Retribution")

	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasReset: " + AliasName + " Count:" + GetCount())
	RegisterEvents()
EndEvent

Event OnAliasShutdown()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": AliasShutdown: " + AliasName + " Count:" + GetCount())
	; Aliases and quests will automatically unregister for their events when the quest stops.
	RegisterEvents(false)
EndEvent

Event OnDeath(ObjectReference akTarget, Actor akKiller)
	If akTarget != None
		Actor kActor = akTarget as Actor
		RemoveRef(akTarget)
		If akKiller == PlayerRef
			ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnDeath " + AliasName + " - Stop Quest. Player killed Actor:" + kActor + " DisplayName:" + akTarget.GetDisplayName())
			; player killed the combatant and assimilation has not started (otherwise it tracks the combatant death)
			Bool bAssimilationRetributionDisabled = !ASS_Faction.Assimilated() || (!bAssimilationFriendsRetribution && !bAssimilationEnemiesRetribution)
			If bAssimilationRetributionDisabled
				ASS_Retribution.StartRetribution(kActor)
			EndIf
			GetOwningQuest().Stop()   ; revert behaviors on death
			Return
		EndIf
	EndIf
EndEvent

Event OnCombatStateChanged(ObjectReference akSource, Actor akTarget, int aeCombatState)
	If akTarget != None && akTarget != PlayerRef
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnCombatStateChanged: " + AliasName + " - Add Combatant. Actor:" + akTarget + " DisplayName:" + akTarget.GetDisplayName())
		AddCombatant(akTarget)
	EndIf
EndEvent

Event OnHit(ObjectReference akTarget, ObjectReference akAggressor, Form akSource, Projectile akProjectile, bool abPowerAttack, bool abSneakAttack, bool abBashAttack, bool abHitBlocked, string apMaterial)
	If akTarget != None && Find(akTarget) >= 0
		Actor kAttacker = akAggressor as Actor
		If kAttacker == PlayerRef
			ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": OnHit " + AliasName + " - Stop Quest. Actor:" + akTarget + " DisplayName:" + akTarget.GetDisplayName())
			GetOwningQuest().Stop()   ; revert behaviors on hit
			Return
		EndIf
		RegisterForHitEvent(akTarget)
	EndIf
EndEvent

; ======================================== UTILITY

Function AddCombatant(Actor akActor)
	If akActor != None && Find(akActor) < 0 && !akActor.HasKeyword(AssimilationReserved)
		AddRef(akActor)
		RegisterForHitEvent(akActor)
		ASS_Util.StopCombat(akActor, false)
	EndIf
EndFunction

Function RegisterEvents(Bool abRegister = true)
	Int i = 0
	While i < GetCount()
		Actor kActor = GetAt(i) as Actor
		If kActor != None
			If abRegister
				ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Registering for " + AliasName + " Hit Actor:" + kActor + " DisplayName:" + kActor.GetDisplayName())
				RegisterForHitEvent(kActor)
				ASS_Util.StopCombat(kActor, false)
			Else
				ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Unregistering for " + AliasName + " Hit Actor:" + kActor + " DisplayName:" + kActor.GetDisplayName())
				UnregisterForHitEvent(kActor)
			EndIf
		EndIf
		i += 1
	EndWhile
EndFunction

