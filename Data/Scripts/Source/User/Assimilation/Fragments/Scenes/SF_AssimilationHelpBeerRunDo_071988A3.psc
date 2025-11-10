;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Scenes:SF_AssimilationHelpBeerRunDo_071988A3 Extends Scene Hidden Const

;BEGIN FRAGMENT Fragment_Phase_02_Begin
Function Fragment_Phase_02_Begin()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpBeerRun
Assimilation:ASS_HelpBeerRun kmyQuest = GetOwningQuest() as Assimilation:ASS_HelpBeerRun
;END AUTOCAST
;BEGIN CODE
kmyQuest.UpdateFound()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
