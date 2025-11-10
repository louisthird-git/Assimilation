;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationHelpMailQuest_072BB69A Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0000_Item_00
Function Fragment_Stage_0000_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Quest __temp = self as Quest
Assimilation:ASS_HelpMail kmyQuest = __temp as Assimilation:ASS_HelpMail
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
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Quest __temp = self as Quest
Assimilation:ASS_HelpMail kmyQuest = __temp as Assimilation:ASS_HelpMail
;END AUTOCAST
;BEGIN CODE
SetObjectiveCompleted(10)
If kmyQuest.ParcelSource == 1
    SetStage(200)
ElseIf kmyQuest.ParcelSource == 2
    SetObjectiveDisplayed(20)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0200_Item_00
Function Fragment_Stage_0200_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Quest __temp = self as Quest
Assimilation:ASS_HelpMail kmyQuest = __temp as Assimilation:ASS_HelpMail
;END AUTOCAST
;BEGIN CODE
SetObjectiveCompleted(20)
If kmyQuest.ParcelDestination == 1
    SetObjectiveDisplayed(30)
ElseIf kmyQuest.ParcelDestination == 2
    SetObjectiveDisplayed(40)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0300_Item_00
Function Fragment_Stage_0300_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Quest __temp = self as Quest
Assimilation:ASS_HelpMail kmyQuest = __temp as Assimilation:ASS_HelpMail
;END AUTOCAST
;BEGIN CODE
If kmyQuest.ParcelDestination == 1
    SetObjectiveCompleted(30)
ElseIf kmyQuest.ParcelDestination == 2
    SetObjectiveCompleted(40)
EndIf
SetObjectiveDisplayed(50)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0400_Item_00
Function Fragment_Stage_0400_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Quest __temp = self as Quest
Assimilation:ASS_HelpMail kmyQuest = __temp as Assimilation:ASS_HelpMail
;END AUTOCAST
;BEGIN CODE
kmyQuest.Success()
CompleteAllObjectives()
SetActive(false)
Stop()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0500_Item_00
Function Fragment_Stage_0500_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Quest __temp = self as Quest
Assimilation:ASS_HelpMail kmyQuest = __temp as Assimilation:ASS_HelpMail
;END AUTOCAST
;BEGIN CODE
kmyQuest.Failure()
FailAllObjectives()
SetActive(false)
Stop()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0600_Item_00
Function Fragment_Stage_0600_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Quest __temp = self as Quest
Assimilation:ASS_HelpMail kmyQuest = __temp as Assimilation:ASS_HelpMail
;END AUTOCAST
;BEGIN CODE
kmyQuest.FinishHelpQuest()
SetActive(false)
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
