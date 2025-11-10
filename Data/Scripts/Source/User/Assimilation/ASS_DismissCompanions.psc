Scriptname Assimilation:ASS_DismissCompanions extends Quest
	{This quest will dismiss the current player followers}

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
	ObjectReference Property DiamondCityWorldLocationMarkerREF Auto Const Mandatory
		{Diamond City Location}
	Idle Property IdleStop Auto Const Mandatory
		{Stop idles idle}
EndGroup

Group ModAssets
	RefCollectionAlias Property Companions Auto Const Mandatory
EndGroup

; ======================================== EVENTS

Event OnQuestInit()
	If PlayerWantsToDismissCompanions()
		DismissCompanions()
	Else
		ASS_Util.Debug(GetName() + ": Player elected not to dismiss companions")
	EndIf
EndEvent

; ======================================== DISMISS

Function DismissCompanions()
	Actor[] kFollowers = Game.GetPlayerFollowers()
	Int f = kFollowers.Length
	Int n = Companions.GetCount()

	If f == n
		ASS_Util.DetailedDebug(GetName() + ": It is unreliable but Followers:" + f + " matches Companions:" + n)
	Else
		ASS_Util.DetailedDebug(GetName() + ": It is unreliable and Followers:" + f + " does not match Companions:" + n)
	EndIf

	If n > 0
		ASS_Util.DetailedDebug(GetName() + ": Dismissing " + n + " Companions")
		Int i = 0
		While i < n
			Actor a = Companions.GetAt(i) as Actor
			DismissCompanion(a)
			i += 1
		EndWhile
		ASS_Util.Debug(GetName() + ": Dismissed " + n + " Companions")
		ASS_Message.Show(0)
	Else
		ASS_Util.Debug(GetName() + ": No companions to dismiss")
	EndIf
EndFunction

Function DismissCompanion(Actor a)
	ASS_Util.DetailedDebug(GetName() + ": Dismissing " + a)

	ASS_Util.StopCombat(a, false)
	FollowersScript.GetScript().DismissCompanion(a, false, true)
	FollowersScript.GetScript().ClearCompanion()
	RelocateToDiamondCity(a)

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
	a.AddtoFaction(HasBeenCompanionFaction)

	ASS_Util.DetailedDebug(GetName() + ": Dismissed " + a)
EndFunction

; ======================================== UTILITY

Bool Function PlayerWantsToDismissCompanions()
	Return ASS_Util.BoolSetting("bDismissCompanions:Assimilation")
EndFunction

Function RelocateToDiamondCity(Actor a)
	ASS_Util.DetailedDebug(GetName() + ": Relocating " + a + " to Diamond City")
	RelocateTo(a, DiamondCityWorldLocationMarkerREF)
EndFunction

Function RelocateTo(Actor a, ObjectReference r)
	a.MoveTo(r)
	Utility.Wait(1.0)
	a.PlayIdle(IdleStop)
	Utility.Wait(1.0)
EndFunction
