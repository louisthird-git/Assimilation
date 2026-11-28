;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationTalkQuest_071D89A6 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0100_Item_00
Function Fragment_Stage_0100_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Quest __temp = self as Quest
Assimilation:ASS_Talk kmyQuest = __temp as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.EvaluatePartnerPackage()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0150_Item_00
Function Fragment_Stage_0150_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Quest __temp = self as Quest
Assimilation:ASS_Talk kmyQuest = __temp as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.EvaluatePartnerPackage()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0200_Item_00
Function Fragment_Stage_0200_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Quest __temp = self as Quest
Assimilation:ASS_Talk kmyQuest = __temp as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.EvaluatePartnerPackage()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0300_Item_00
Function Fragment_Stage_0300_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Quest __temp = self as Quest
Assimilation:ASS_Talk kmyQuest = __temp as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.StartRomanceScene()
SetStage(400)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0400_Item_00
Function Fragment_Stage_0400_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Quest __temp = self as Quest
Assimilation:ASS_Talk kmyQuest = __temp as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
SetStage(500)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0500_Item_00
Function Fragment_Stage_0500_Item_00()
;BEGIN CODE
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
