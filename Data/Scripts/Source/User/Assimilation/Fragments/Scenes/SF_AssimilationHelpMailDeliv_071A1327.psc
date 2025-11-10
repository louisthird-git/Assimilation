;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Scenes:SF_AssimilationHelpMailDeliv_071A1327 Extends Scene Hidden Const

;BEGIN FRAGMENT Fragment_Phase_08_End
Function Fragment_Phase_08_End()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Assimilation:ASS_HelpMail kmyQuest = GetOwningQuest() as Assimilation:ASS_HelpMail
;END AUTOCAST
;BEGIN CODE
kmyQuest.RepGain()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
