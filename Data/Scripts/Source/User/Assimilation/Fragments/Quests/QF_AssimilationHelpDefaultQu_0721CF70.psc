;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationHelpDefaultQu_0721CF70 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0000_Item_00
Function Fragment_Stage_0000_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpDefault
Quest __temp = self as Quest
Assimilation:ASS_HelpDefault kmyQuest = __temp as Assimilation:ASS_HelpDefault
;END AUTOCAST
;BEGIN CODE
kmyQuest.EvaluatePartnerPackage()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0100_Item_00
Function Fragment_Stage_0100_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpDefault
Quest __temp = self as Quest
Assimilation:ASS_HelpDefault kmyQuest = __temp as Assimilation:ASS_HelpDefault
;END AUTOCAST
;BEGIN CODE
kmyQuest.FinishHelpQuest()
SetActive(false)
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
