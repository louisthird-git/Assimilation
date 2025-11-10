;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationCompanions02Q_072E15A1 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0100_Item_00
Function Fragment_Stage_0100_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Companions
Quest __temp = self as Quest
Assimilation:ASS_Companions kmyQuest = __temp as Assimilation:ASS_Companions
;END AUTOCAST
;BEGIN CODE
SetActive()
SetObjectiveCompleted(10, false)
SetObjectiveDisplayed(10, true, true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0200_Item_00
Function Fragment_Stage_0200_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Companions
Quest __temp = self as Quest
Assimilation:ASS_Companions kmyQuest = __temp as Assimilation:ASS_Companions
;END AUTOCAST
;BEGIN CODE
SetObjectiveCompleted(10)
SetObjectiveCompleted(20, false)
SetObjectiveDisplayed(20, true, true)
kmyQuest.SetHired()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0250_Item_00
Function Fragment_Stage_0250_Item_00()
;BEGIN CODE
SetObjectiveCompleted(20, true)
SetObjectiveCompleted(30, false)
SetObjectiveDisplayed(30, true, true)
SetObjectiveCompleted(30, true)
SetStage(300)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0300_Item_00
Function Fragment_Stage_0300_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Companions
Quest __temp = self as Quest
Assimilation:ASS_Companions kmyQuest = __temp as Assimilation:ASS_Companions
;END AUTOCAST
;BEGIN CODE
kmyQuest.SetFired()
SetActive(false)
CompleteAllObjectives()
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
