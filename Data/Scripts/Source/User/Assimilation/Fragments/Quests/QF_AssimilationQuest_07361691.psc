;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:Quests:QF_AssimilationQuest_07361691 Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0100_Item_00
Function Fragment_Stage_0100_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Quest __temp = self as Quest
Assimilation:ASS_Assimilation kmyQuest = __temp as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.AssimilationState.SetValue(100.0)
SetObjectiveCompleted(10, false)
SetObjectiveCompleted(20, false)
SetObjectiveCompleted(30, false)
SetObjectiveCompleted(40, false)
SetObjectiveCompleted(50, false)
SetActive()
SetObjectiveDisplayed(10, true, true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0150_Item_00
Function Fragment_Stage_0150_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Quest __temp = self as Quest
Assimilation:ASS_Assimilation kmyQuest = __temp as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.AssimilationState.SetValue(150.0)
kmyQuest.EvaluateActorRef()
SetActive()
SetObjectiveCompleted(10)
kmyQuest.Initial()
SetStage(200)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0200_Item_00
Function Fragment_Stage_0200_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Quest __temp = self as Quest
Assimilation:ASS_Assimilation kmyQuest = __temp as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.AssimilationState.SetValue(200.0)
kmyQuest.EvaluateActorRef()
SetActive()
SetObjectiveCompleted(20, false)
SetObjectiveDisplayed(20, true, true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0300_Item_00
Function Fragment_Stage_0300_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Quest __temp = self as Quest
Assimilation:ASS_Assimilation kmyQuest = __temp as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.AssimilationState.SetValue(300.0)
kmyQuest.EvaluateActorRef()
SetActive()
SetObjectiveCompleted(20)
SetObjectiveCompleted(30, false)
SetObjectiveDisplayed(30, true, true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0325_Item_00
Function Fragment_Stage_0325_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Quest __temp = self as Quest
Assimilation:ASS_Assimilation kmyQuest = __temp as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.AssimilationState.SetValue(325.0)
kmyQuest.EvaluateActorRef()
SetActive()
SetObjectiveCompleted(30)
kmyQuest.RepFinish(false)
kmyQuest.Restart()
SetStage(200)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0350_Item_00
Function Fragment_Stage_0350_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Quest __temp = self as Quest
Assimilation:ASS_Assimilation kmyQuest = __temp as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.AssimilationState.SetValue(350.0)
kmyQuest.EvaluateActorRef()
SetActive()
SetObjectiveCompleted(30)
SetObjectiveCompleted(40, false)
SetObjectiveDisplayed(40, true, true)
kmyQuest.PreFinish()
kmyQuest.PacificationWait()
SetStage(400)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0400_Item_00
Function Fragment_Stage_0400_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Quest __temp = self as Quest
Assimilation:ASS_Assimilation kmyQuest = __temp as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.AssimilationState.SetValue(400.0)
kmyQuest.EvaluateActorRef()
SetActive()
SetObjectiveCompleted(40)
SetObjectiveCompleted(50, false)
SetObjectiveDisplayed(50, true, true)
SetActive(false)
CompleteAllObjectives()
kmyQuest.RepFinish(false)
kmyQuest.Finish(false)
Stop()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_Stage_0500_Item_00
Function Fragment_Stage_0500_Item_00()
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Quest __temp = self as Quest
Assimilation:ASS_Assimilation kmyQuest = __temp as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.AssimilationState.SetValue(500.0)
kmyQuest.EvaluateActorRef()
SetActive()
SetObjectiveCompleted(50, false)
SetObjectiveDisplayed(50, true, true)
SetActive(false)
FailAllObjectives()
kmyQuest.RepFinish(true)
kmyQuest.Finish(true)
Stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
