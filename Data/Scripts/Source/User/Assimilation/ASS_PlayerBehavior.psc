Scriptname Assimilation:ASS_PlayerBehavior extends ReferenceAlias
	{The player behavior when starting assimilation}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
EndGroup

Group GameAssets
	Keyword Property AnimFlavorHandsUp Auto Const
		{Hands up animation flavor}
	ActorValue Property Health Auto Const
		{Actor health}
	ActorValue Property PerceptionCondition Auto Mandatory
		{Head}
	ActorValue Property LeftAttackCondition Auto Mandatory
		{Left Arm}
	ActorValue Property RightAttackCondition Auto Mandatory
		{Right Arm}
	ActorValue Property EnduranceCondition Auto Mandatory
		{Chest}
	ActorValue Property RightMobilityCondition Auto Mandatory
		{Right Leg}
	ActorValue Property LeftMobilityCondition Auto Mandatory
		{Left Leg}
EndGroup

Group ModAssets
	Keyword Property AssimilationCombat Auto Const Mandatory
		{from combat}
	ReferenceAlias Property Alias_Partner Auto Const Mandatory
		{Partner}
	RefCollectionAlias Property Alias_Combatants Auto Const Mandatory
		{Combatants}
	Int Property StartingStage Auto Const Mandatory
		{starting stage}
EndGroup

InputEnableLayer myLayer
Int iWeaponTimer = 1
Bool bActorLocked = false
Bool bInPowerArmor = false
Bool bPacificationIdle = false

; ========================================

Bool Function IsActorLocked()
	Return bActorLocked
EndFunction

Function SetActorLocked(Bool abActorLocked)
	bActorLocked = abActorLocked
EndFunction

Bool Function IsInPowerArmor()
	Return bInPowerArmor
EndFunction

Function SetInPowerArmor(Bool abInPowerArmor)
	bInPowerArmor = abInPowerArmor
EndFunction

Bool Function PacificationIdle()
	Return bPacificationIdle
EndFunction

Function SetPacificationIdle(Bool abPacificationIdle)
	bPacificationIdle = abPacificationIdle
EndFunction

Bool Function IsActorLockedAtStart(Actor akActor)
	Return GetOwningQuest().IsRunning() && GetOwningQuest().GetStage() == StartingStage && akActor != None && IsActorLocked()
EndFunction

; ======================================== EVENTS

Event OnAliasInit()
	LockActorRef()
EndEvent

Event OnAliasShutdown()
	UnlockActorRef()
EndEvent

Event OnDeath(Actor akKiller)
	GetOwningQuest().Stop()
EndEvent

Event OnGetUp(ObjectReference akFurniture)
	If PacificationIdle()
		Actor kActor = GetActorRef()
		If IsActorLockedAtStart(kActor)
			PutHandsUp(kActor)
		EndIf
	EndIf
EndEvent

Event OnTimer(Int aiTimerID)
	If aiTimerID == iWeaponTimer
		Actor kActor = GetActorRef()
		If IsActorLockedAtStart(kActor)
			ASS_Util.SheathWeapon(kActor)
		EndIf
	EndIf
EndEvent

Event OnCombatStateChanged(Actor akTarget, int aeCombatState)
	Actor kActor = GetActorRef()
	String s = GetOwningQuest().GetName() + ": Player:" + kActor + " Target:" + akTarget
	If akTarget != None
		s += " DisplayName:" + akTarget.GetDisplayName()
	EndIf
	If aeCombatState == 0
		ASS_Util.DetailedDebug(s + "Leaving Combat")
	Else
		ASS_Util.DetailedDebug(s + "Entering Combat")
		AddActorToCollection(akTarget)
		AddCombatTargetsToCollection(kActor)
	EndIf
EndEvent

; ======================================== UTILITY

Function AddCombatTargetsToCollection(Actor akActor)
	If akActor != None
		Actor[] targets = akActor.GetAllCombatTargets()
		Int i = 0
		While i < targets.Length
			AddActorToCollection(targets[i])
			i += 1
		EndWhile
	EndIf
EndFunction

Function AddActorToCollection(Actor akActor)
	If akActor != None && Alias_Combatants.Find(akActor) < 0
		ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Adding Combatant Actor:" + akActor)
		Alias_Combatants.AddRef(akActor)
		ASS_Util.StopCombat(akActor, false)
	EndIf
EndFunction

Function LockActorRef()
	LockActor(Game.GetPlayer())
EndFunction

Function UnlockActorRef()
	UnlockActor(Game.GetPlayer())
EndFunction

Function LockActor(Actor akActor, Bool abForce = false)
	If akActor == None || (!abForce && (IsActorLocked() || akActor.IsDead()))
		Return
	EndIf

	SetActorLocked(true)

	;DisableControls()

	akActor.SetGhost(true)

	ASS_Util.StopCombat()

	If Alias_Partner.GetActorRef() != None && Alias_Partner.GetActorRef().HasKeyword(AssimilationCombat)
		RestoreActorLimbs(akActor, ASS_Util.IntSetting("iLimbRestore:General"))
		RestoreHealth(akActor, ASS_Util.IntSetting("iHealthRestore:General"))
	EndIf

	ClosePipboy(akActor)

	; Stop Sneaking
	If akActor.IsSneaking()
		akActor.StartSneaking()   ; StartSneaking() is a toggle
	EndIf

	ASS_Util.SheathWeapon(akActor)
	StartTimer(2, iWeaponTimer)

	; consider changing face PlayerRef.ChangeAnimFaceArchetype(actor_archtype_keyword)
	Force3rdPerson(akActor)

	; surrender idle looks goofy in power armor and letting AAF manage it can cause issues.
	; SwitchToPowerArmor(none) seems to cause the ChangeAnimFlavor not to work. So we catch
	; the OnGetUp Event and set the animflavor there
	SetInPowerArmor(akActor.IsInPowerArmor())
	If IsInPowerArmor()
		akActor.SwitchToPowerArmor(None)
	EndIf

	If PacificationIdle()
		PutHandsUp(akActor)
	EndIf
EndFunction

Function UnlockActor(Actor akActor, Bool abForce = false)
	If akActor == None || (!abForce && (!IsActorLocked() || akActor.IsDead()))
		Return
	EndIf

	If PacificationIdle()
		PutHandsDown(akActor)
	EndIf

	If IsInPowerArmor()
		ASS_Util.ReturnToPowerArmor(akActor)
	EndIf

	akActor.SetGhost(false)

	;EnableControls()

	SetActorLocked(false)
EndFunction

Function PutHandsUp(Actor akActor)
	akActor.ChangeAnimFlavor(AnimFlavorHandsUp)
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Hands up!")
EndFunction

Function PutHandsDown(Actor akActor)
	akActor.ChangeAnimFlavor()
	ASS_Util.DetailedDebug(GetOwningQuest().GetName() + ": Hands down!")
EndFunction

Function RestoreActorLimbs(Actor akActor, Int aiPercent)
	If aiPercent < 0
		aiPercent = 0
	EndIf
	Float afPercent = aiPercent as Float
	If afPercent > 0.0
		akActor.RestoreValue(PerceptionCondition, afPercent)  ; HEAD
		akActor.RestoreValue(LeftAttackCondition, afPercent)  ; LEFT ARM
		akActor.RestoreValue(RightAttackCondition, afPercent)  ; RIGHT ARM
		akActor.RestoreValue(EnduranceCondition, afPercent)  ; TORSO
		akActor.RestoreValue(LeftMobilityCondition, afPercent)  ; LEFT LEG
		akActor.RestoreValue(RightMobilityCondition, afPercent)  ; RIGHT LEG
	EndIf
EndFunction

Function RestoreHealth(Actor akActor, Int aiPercent)
	If aiPercent < 0
		aiPercent = 0
	EndIf
	Float afPercent = (aiPercent / 100) as Float
	Float fHealthPercent = akActor.GetValuePercentage(Health)
	If afPercent > 0.0 && fHealthPercent < afPercent
		akActor.RestoreValue(Health, (afPercent - fHealthPercent) * akActor.GetBaseValue(Health))
	EndIf
EndFunction

Function Force3rdPerson(Actor akActor)
	If akActor == Game.GetPlayer() && Game.GetCameraState() == 0
		Game.ForceThirdPerson()
		Utility.Wait(0.1)
	EndIf
EndFunction

Function ClosePipboy(Actor akActor)
	If akActor == Game.GetPlayer() && UI.IsMenuOpen("PipboyMenu")
		UI.CloseMenu("PipboyMenu")
		Utility.Wait(0.1)
	EndIf
EndFunction

Function DisableControls()
	myLayer = InputEnableLayer.Create()
	myLayer.DisablePlayerControls(true, true, false, false, true, true, true, true, true, true, true)
EndFunction

Function EnableControls()
	myLayer.EnablePlayerControls()
	myLayer.Delete()
EndFunction