;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Scenes:SF_AssimilationCompanions01F_071C33CC Extends Scene Hidden Const

;BEGIN FRAGMENT Fragment_Phase_01_End
Function Fragment_Phase_01_End()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Companions
Assimilation:ASS_Companions kmyQuest = GetOwningQuest() as Assimilation:ASS_Companions
;END AUTOCAST
;BEGIN CODE
kmyQuest.StartTalk()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
