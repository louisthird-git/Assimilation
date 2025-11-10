;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationDoneQuest_07365AE2 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0010_Item_00
Function Fragment_Stage_0010_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_AssimilationDone
Quest __temp = self as Quest
Assimilation:ASS_AssimilationDone kmyQuest = __temp as Assimilation:ASS_AssimilationDone
;END AUTOCAST
;BEGIN CODE
kmyQuest.SetupReminderCount()
SetStage(20)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0020_Item_00
Function Fragment_Stage_0020_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_AssimilationDone
Quest __temp = self as Quest
Assimilation:ASS_AssimilationDone kmyQuest = __temp as Assimilation:ASS_AssimilationDone
;END AUTOCAST
;BEGIN CODE
If kmyQuest.ShowReminderMessage()
    SetStage(30)
Else
    SetStage(40)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0030_Item_00
Function Fragment_Stage_0030_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_AssimilationDone
Quest __temp = self as Quest
Assimilation:ASS_AssimilationDone kmyQuest = __temp as Assimilation:ASS_AssimilationDone
;END AUTOCAST
;BEGIN CODE
kmyQuest.WaitForNextReminder()
SetStage(20)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0040_Item_00
Function Fragment_Stage_0040_Item_00()
;BEGIN CODE
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
