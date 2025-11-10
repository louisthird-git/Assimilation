Scriptname Assimilation:ASS_Book_Explosion_Script extends ObjectReference Const
	{this script will trigger an explosion when opened}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{utility script}
	Assimilation:ASS_HelpMail Property ASS_HelpMail Auto Const Mandatory
		{mail quest script}
EndGroup

Group ExplosionSettings
	Actor Property PlayerRef Auto Const Mandatory
		{The player}
	Explosion Property ExplosionToTrigger Auto Const Mandatory
		{The explosion to trigger when opened}
	Float Property OffsetZ = 0.0 Auto Const
		{Z offset for explosion position}
EndGroup

Group OptionalEffects
	Sound Property PreExplosionSound Auto Const
		{Optional: Sound effect before explosion}
	Float Property ExplosionDelay Auto Const
		{Optional: Delay after sound effect}
	EffectShader Property SmokeEffect Auto Const
		{Optional: VFX shader to play on player}
	Bool Property ShouldStagger = False Auto Const
		{Optional: Should the explosion stagger the player}
	Bool Property ShowConfirmMessage Auto Const
		{If true, confirm message is shown before opening; otherwise it is not}
	Message Property Assimilation_HelpMail_PackageConfirm_Message Auto Const Mandatory
		{Confirmation message}
	Message Property Assimilation_HelpMail_PackageFailed_Message Auto Const Mandatory
		{Failed message}
EndGroup

Event OnRead()
	If ShowConfirmMessage
		Int iChoice = Assimilation_HelpMail_PackageConfirm_Message.Show()
		; first button is "Yes"
		If iChoice == 0
			CauseExplosion()
		EndIf
	Else
		CauseExplosion()
	EndIf
EndEvent

Function ShowNothingInsideMessage()
	If Assimilation_HelpMail_PackageFailed_Message != None
		Assimilation_HelpMail_PackageFailed_Message.Show()
	EndIf
EndFunction

Function CauseExplosion()
	If ASS_HelpMail.GetParcelOpened()
		ASS_Util.DetailedDebug("ASS_Book_Explosive_Script: Package already opened")
		ShowNothingInsideMessage()
		Return
	EndIf
	ASS_HelpMail.SetParcelOpened(true)
	ASS_Util.DetailedDebug("ASS_Book_Explosive_Script: Package opened, triggering explosion")

	If PlayerRef == None
		ASS_Util.Debug("ASS_Book_Explosive_Script: ERROR - No player reference found")
		ShowNothingInsideMessage()
		Return
	EndIf

	If ExplosionToTrigger == None
		ASS_Util.Debug("ASS_Book_Explosive_Script: ERROR - No explosion assigned!")
		ShowNothingInsideMessage()
		Return
	EndIf

	; Optional: play warning sound
	If PreExplosionSound != None
		PreExplosionSound.Play(PlayerRef)
		ASS_Util.DetailedDebug("ASS_Book_Explosive_Script: Playing pre-explosion sound")
		If ExplosionDelay > 0.0
			Utility.Wait(ExplosionDelay)
		EndIf
	EndIf

	; Place the explosion slightly adjusted in Z
	Float posX = PlayerRef.GetPositionX()
	Float posY = PlayerRef.GetPositionY()
	Float posZ = PlayerRef.GetPositionZ() + OffsetZ
	ObjectReference explosionRef = PlayerRef.PlaceAtMe(ExplosionToTrigger, 1, true, true)
	If explosionRef == None
		ASS_Util.DetailedDebug("ASS_Book_Explosive_Script: ERROR - Explosion reference is None after PlaceAtMe")
		ShowNothingInsideMessage()
		Return
	EndIf

	If OffsetZ != 0.0
		explosionRef.MoveTo(None, posX, posY, posZ)
	EndIf
	ASS_Util.DetailedDebug("ASS_Book_Explosive_Script: Explosion placed at (" + posX + ", " + posY + ", " + posZ + ")")

	; Optional: apply smoke VFX
	If SmokeEffect != None
		SmokeEffect.Play(PlayerRef, 1.0)
		ASS_Util.DetailedDebug("ASS_Book_Explosive_Script: Playing smoke effect on player")
	EndIf

	; Optional: stagger the player
	If ShouldStagger && PlayerRef.Is3DLoaded()
		PlayerRef.PushActorAway(PlayerRef, 0.0) ; Self-push triggers stagger
		ASS_Util.DetailedDebug("ASS_Book_Explosive_Script: Player staggered")
	EndIf

	; Remove the package after triggering
	PlayerRef.RemoveItem(self, 1, true)

	; Package is gone, nothing to deliver, fail quest
	ASS_HelpMail.FailQuest()
EndFunction
