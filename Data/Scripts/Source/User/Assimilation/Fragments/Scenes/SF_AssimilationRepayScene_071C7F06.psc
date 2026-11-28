;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Scenes:SF_AssimilationRepayScene_071C7F06 Extends Scene Hidden Const

;BEGIN FRAGMENT Fragment_Phase_01_Begin
Function Fragment_Phase_01_Begin()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Assimilation:ASS_Talk kmyQuest = GetOwningQuest() as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.IncreaseLockedGameDays()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Phase_02_Begin
Function Fragment_Phase_02_Begin()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Assimilation:ASS_Talk kmyQuest = GetOwningQuest() as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.IncreaseLockedGameDays()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Phase_03_Begin
Function Fragment_Phase_03_Begin()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Assimilation:ASS_Talk kmyQuest = GetOwningQuest() as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.IncreaseLockedGameDays()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
