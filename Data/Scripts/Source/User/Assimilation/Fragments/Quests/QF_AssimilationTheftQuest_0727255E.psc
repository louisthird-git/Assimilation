;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationTheftQuest_0727255E Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0000_Item_00
Function Fragment_Stage_0000_Item_00()
;BEGIN CODE
SetActive()
SetObjectiveCompleted(0, false)
SetObjectiveDisplayed(0, true, true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0010_Item_00
Function Fragment_Stage_0010_Item_00()
;BEGIN CODE
SetObjectiveCompleted(0, true)
SetObjectiveCompleted(10, false)
SetObjectiveDisplayed(10, true, true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0020_Item_00
Function Fragment_Stage_0020_Item_00()
;BEGIN CODE
SetObjectiveCompleted(10, true)
SetObjectiveCompleted(20, false)
SetObjectiveDisplayed(20, true, true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0030_Item_00
Function Fragment_Stage_0030_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Theft
Quest __temp = self as Quest
Assimilation:ASS_Theft kmyQuest = __temp as Assimilation:ASS_Theft
;END AUTOCAST
;BEGIN CODE
kmyQuest.MovePlayerGearFromContainer()
SetActive(false)
CompleteAllObjectives()
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
