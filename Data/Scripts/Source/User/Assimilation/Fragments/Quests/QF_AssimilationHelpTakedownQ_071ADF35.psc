;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationHelpTakedownQ_071ADF35 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0000_Item_00
Function Fragment_Stage_0000_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpTakedown
Quest __temp = self as Quest
Assimilation:ASS_HelpTakedown kmyQuest = __temp as Assimilation:ASS_HelpTakedown
;END AUTOCAST
;BEGIN CODE
SetActive()
SetObjectiveDisplayed(10)
kmyQuest.EvaluatePartnerPackage()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0100_Item_00
Function Fragment_Stage_0100_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpTakedown
Quest __temp = self as Quest
Assimilation:ASS_HelpTakedown kmyQuest = __temp as Assimilation:ASS_HelpTakedown
;END AUTOCAST
;BEGIN CODE
SetObjectiveCompleted(10)
kmyQuest.DisplayInitialObjective()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0200_Item_00
Function Fragment_Stage_0200_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpTakedown
Quest __temp = self as Quest
Assimilation:ASS_HelpTakedown kmyQuest = __temp as Assimilation:ASS_HelpTakedown
;END AUTOCAST
;BEGIN CODE
kmyQuest.Success()
CompleteAllObjectives()
SetActive(false)
Stop()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0300_Item_00
Function Fragment_Stage_0300_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpTakedown
Quest __temp = self as Quest
Assimilation:ASS_HelpTakedown kmyQuest = __temp as Assimilation:ASS_HelpTakedown
;END AUTOCAST
;BEGIN CODE
kmyQuest.Failure()
FailAllObjectives()
SetActive(false)
Stop()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0400_Item_00
Function Fragment_Stage_0400_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpTakedown
Quest __temp = self as Quest
Assimilation:ASS_HelpTakedown kmyQuest = __temp as Assimilation:ASS_HelpTakedown
;END AUTOCAST
;BEGIN CODE
kmyQuest.FinishHelpQuest()
SetActive(false)
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
