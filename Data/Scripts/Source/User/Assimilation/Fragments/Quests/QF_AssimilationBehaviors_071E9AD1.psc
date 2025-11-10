;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationBehaviors_071E9AD1 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0000_Item_00
Function Fragment_Stage_0000_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Behavior
Quest __temp = self as Quest
Assimilation:ASS_Behavior kmyQuest = __temp as Assimilation:ASS_Behavior
;END AUTOCAST
;BEGIN CODE
kmyQuest.EvaluatePartnerPackage()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0100_Item_00
Function Fragment_Stage_0100_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Behavior
Quest __temp = self as Quest
Assimilation:ASS_Behavior kmyQuest = __temp as Assimilation:ASS_Behavior
;END AUTOCAST
;BEGIN CODE
If !kmyQuest.Affect()
   SetStage(200)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0200_Item_00
Function Fragment_Stage_0200_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Behavior
Quest __temp = self as Quest
Assimilation:ASS_Behavior kmyQuest = __temp as Assimilation:ASS_Behavior
;END AUTOCAST
;BEGIN CODE
kmyQuest.StartWait()
If !IsStageDone(300)
    SetStage(300)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0300_Item_00
Function Fragment_Stage_0300_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Behavior
Quest __temp = self as Quest
Assimilation:ASS_Behavior kmyQuest = __temp as Assimilation:ASS_Behavior
;END AUTOCAST
;BEGIN CODE
kmyQuest.FinishQuest()
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
