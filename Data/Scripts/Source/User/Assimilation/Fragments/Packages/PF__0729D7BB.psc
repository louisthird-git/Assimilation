;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Packages:PF__0729D7BB Extends Package Hidden Const

;BEGIN FRAGMENT Fragment_Begin
Function Fragment_Begin(Actor akActor)
;BEGIN CODE
If !Game.GetPlayer().HasKeyword(AssimilationPunish) && !akActor.IsInCombat() && akActor.IsInInterior() == Game.GetPlayer().IsInInterior()
    Game.GetPlayer().AddKeyword(AssimilationPunish)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Keyword Property AssimilationPunish Auto Const
