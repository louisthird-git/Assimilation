;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Scenes:SF_AssimilationOverseerLateP_0724C551 Extends Scene Hidden Const

;BEGIN FRAGMENT Fragment_Phase_01_End
Function Fragment_Phase_01_End()
;BEGIN AUTOCAST TYPE Assimilation:ASS_LateOverseer
Assimilation:ASS_LateOverseer kmyQuest = GetOwningQuest() as Assimilation:ASS_LateOverseer
;END AUTOCAST
;BEGIN CODE
kmyQuest.PunishPlayer()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
