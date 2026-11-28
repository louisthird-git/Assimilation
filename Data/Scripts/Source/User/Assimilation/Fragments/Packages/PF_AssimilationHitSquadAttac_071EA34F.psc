;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Packages:PF_AssimilationHitSquadAttac_071EA34F Extends Package Hidden Const

;BEGIN FRAGMENT Fragment_Begin
Function Fragment_Begin(Actor akActor)
;BEGIN CODE
If akActor && !akActor.IsInCombat()
    akActor.StartCombat(Game.GetPlayer())
EndIf
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
