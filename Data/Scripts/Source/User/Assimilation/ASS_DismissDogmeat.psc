Scriptname Assimilation:ASS_DismissDogmeat extends Quest
	{This quest will dismiss Dogmeat}

Group ModScripts
	Assimilation:ASS_Util Property ASS_Util Auto Const Mandatory
		{Utilities script}
	Assimilation:ASS_Message Property ASS_Message Auto Const Mandatory
		{Message script}
EndGroup

Group GameAssets
	Faction Property CurrentCompanionFaction Auto Const Mandatory
		{The faction for current companions}
	Faction Property HasBeenCompanionFaction Auto Const Mandatory
		{The faction of followers that have been companions}
	ObjectReference Property RedRocketMapMarkerHeadingRef Auto Const Mandatory
		{Red Rocket Location}
	Idle Property IdleStop Auto Const Mandatory
		{Stop idles idle}
EndGroup

Group ModAssets
	ReferenceAlias Property Dogmeat Auto Const Mandatory
		{Dogmeat reference alias}
EndGroup

; ======================================== EVENTS

Event OnQuestInit()
	If PlayerWantsToDismissDogmeat()
		DismissDogmeat()
	Else
		ASS_Util.Debug(GetName() + ": Player elected not to dismiss Dogmeat")
	EndIf
EndEvent

; ======================================== DISMISS

Function DismissDogmeat()
	ASS_Util.DetailedDebug(GetName() + ": Dismissing Dogmeat")

	Actor a = Dogmeat.GetActorRef()

	If a == None
		ASS_Util.Debug(GetName() + ": Dogmeat is not a companion")
		Return
	EndIf

	ASS_Util.StopCombat(a, false)
	FollowersScript kFollowers = FollowersScript.GetScript()
	kFollowers.DismissDogmeatCompanion(false, true)
	kFollowers.ClearDogmeatCompanion()
	RelocateToRedRocket(a)

	Utility.Wait(0.1)
	a.EvaluatePackage()
	Utility.Wait(0.1)
	a.Disable()
	Utility.Wait(0.1)
	a.EvaluatePackage()
	Utility.Wait(0.1)
	a.Enable()
	Utility.Wait(0.1)
	a.EvaluatePackage()
	Utility.Wait(0.1)

	a.SetPlayerTeammate(false)
	a.SetCompanion(false)
	a.ModFactionRank(CurrentCompanionFaction, -2)
	a.RemoveFromFaction(CurrentCompanionFaction)
	a.AddToFaction(HasBeenCompanionFaction)

	ASS_Util.Debug(GetName() + ": Dismissed Dogmeat")
EndFunction

; ======================================== UTILITY

Bool Function PlayerWantsToDismissDogmeat()
	Return ASS_Util.BoolSetting("bDismissDogmeat:Assimilation")
EndFunction

Function RelocateToRedRocket(Actor a)
	ASS_Util.DetailedDebug(GetName() + ": Relocating " + a + " to Red Rocket")
	RelocateTo(a, RedRocketMapMarkerHeadingRef)
EndFunction

Function RelocateTo(Actor a, ObjectReference r)
	If a == None || a.IsDead()
		ASS_Util.DetailedDebug(GetName() + ": Skipping Dogmeat Companion Relocation of Actor:" + a)
		Return
	EndIf
	a.MoveTo(r)
	Utility.Wait(1.0)
	a.PlayIdle(IdleStop)
	Utility.Wait(1.0)
EndFunction
