;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Packages:PF_AssimilationOverseerLateL_0723F858 Extends Package Hidden Const

;BEGIN FRAGMENT Fragment_Begin
Function Fragment_Begin(Actor akActor)
;BEGIN CODE
If !Game.GetPlayer().HasKeyword(AssimilationPunishHard) && !akActor.IsInCombat() && akActor.IsInInterior() == Game.GetPlayer().IsInInterior()
    Game.GetPlayer().AddKeyword(AssimilationPunishHard)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Keyword Property AssimilationPunishHard Auto Const
