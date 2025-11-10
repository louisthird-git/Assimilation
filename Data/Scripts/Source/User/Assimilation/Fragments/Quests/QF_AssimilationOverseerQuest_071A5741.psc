;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationOverseerQuest_071A5741 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0000_Item_00
Function Fragment_Stage_0000_Item_00()
;BEGIN CODE
SetActive(true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0100_Item_00
Function Fragment_Stage_0100_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Overseer
Quest __temp = self as Quest
Assimilation:ASS_Overseer kmyQuest = __temp as Assimilation:ASS_Overseer
;END AUTOCAST
;BEGIN CODE
kmyQuest.RestartOverseer(200)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0200_Item_00
Function Fragment_Stage_0200_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Overseer
Quest __temp = self as Quest
Assimilation:ASS_Overseer kmyQuest = __temp as Assimilation:ASS_Overseer
;END AUTOCAST
;BEGIN CODE
CompleteAllObjectives()
SetStage(400)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0300_Item_00
Function Fragment_Stage_0300_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Overseer
Quest __temp = self as Quest
Assimilation:ASS_Overseer kmyQuest = __temp as Assimilation:ASS_Overseer
;END AUTOCAST
;BEGIN CODE
kmyQuest.UpdateRepAssimilationRewind()
FailAllObjectives()
SetStage(400)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0400_Item_00
Function Fragment_Stage_0400_Item_00()
;BEGIN CODE
SetActive(false)
CompleteQuest()
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
