;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationGiftQuest_07250259 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0100_Item_00
Function Fragment_Stage_0100_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Gift
Quest __temp = self as Quest
Assimilation:ASS_Gift kmyQuest = __temp as Assimilation:ASS_Gift
;END AUTOCAST
;BEGIN CODE
kmyQuest.EvaluateActorRef()
kmyQuest.GiveGift()
SetStage(200)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0200_Item_00
Function Fragment_Stage_0200_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Gift
Quest __temp = self as Quest
Assimilation:ASS_Gift kmyQuest = __temp as Assimilation:ASS_Gift
;END AUTOCAST
;BEGIN CODE
kmyQuest.RemoveKeywords()
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
