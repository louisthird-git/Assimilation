;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationEndingQuest_0727B3A8 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0000_Item_00
Function Fragment_Stage_0000_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Ending
Quest __temp = self as Quest
Assimilation:ASS_Ending kmyQuest = __temp as Assimilation:ASS_Ending
;END AUTOCAST
;BEGIN CODE
kmyQuest.EvaluatePartnerPackage()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0200_Item_00
Function Fragment_Stage_0200_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Ending
Quest __temp = self as Quest
Assimilation:ASS_Ending kmyQuest = __temp as Assimilation:ASS_Ending
;END AUTOCAST
;BEGIN CODE
kmyQuest.StartGoodEnding()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0250_Item_00
Function Fragment_Stage_0250_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Ending
Quest __temp = self as Quest
Assimilation:ASS_Ending kmyQuest = __temp as Assimilation:ASS_Ending
;END AUTOCAST
;BEGIN CODE
kmyQuest.StartRapeEnding()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0300_Item_00
Function Fragment_Stage_0300_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Ending
Quest __temp = self as Quest
Assimilation:ASS_Ending kmyQuest = __temp as Assimilation:ASS_Ending
;END AUTOCAST
;BEGIN CODE
kmyQuest.PickBadEnding()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0400_Item_00
Function Fragment_Stage_0400_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Ending
Quest __temp = self as Quest
Assimilation:ASS_Ending kmyQuest = __temp as Assimilation:ASS_Ending
;END AUTOCAST
;BEGIN CODE
kmyQuest.PickBadEnding(true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0450_Item_00
Function Fragment_Stage_0450_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Ending
Quest __temp = self as Quest
Assimilation:ASS_Ending kmyQuest = __temp as Assimilation:ASS_Ending
;END AUTOCAST
;BEGIN CODE
kmyQuest.StartBadEnding()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0500_Item_00
Function Fragment_Stage_0500_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Ending
Quest __temp = self as Quest
Assimilation:ASS_Ending kmyQuest = __temp as Assimilation:ASS_Ending
;END AUTOCAST
;BEGIN CODE
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
