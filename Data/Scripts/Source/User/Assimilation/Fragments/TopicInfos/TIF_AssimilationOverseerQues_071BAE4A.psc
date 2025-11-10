;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:TopicInfos:TIF_AssimilationOverseerQues_071BAE4A Extends TopicInfo Hidden Const

;BEGIN FRAGMENT Fragment_End
Function Fragment_End(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_Overseer
Assimilation:ASS_Overseer kmyQuest = GetOwningQuest() as Assimilation:ASS_Overseer
;END AUTOCAST
;BEGIN CODE
kmyQuest.DecNonFactionKilledPlayerCount()
kmyQuest.DecHelpSuccessCount()
kmyQuest.Punish()
If kmyQuest.TheftAllowed()
    kmyQuest.StealMostExpensiveInventoryItem()
    kmyQuest.WaitTillStealStart()
    kmyQuest.WaitTillStealFinish()
EndIf
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
