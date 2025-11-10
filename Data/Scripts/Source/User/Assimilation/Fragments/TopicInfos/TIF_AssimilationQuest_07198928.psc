;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:TopicInfos:TIF_AssimilationQuest_07198928 Extends TopicInfo Hidden Const

;BEGIN FRAGMENT Fragment_Begin
Function Fragment_Begin(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Assimilation:ASS_Assimilation kmyQuest = GetOwningQuest() as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.StopCombat()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_End
Function Fragment_End(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_Assimilation
Assimilation:ASS_Assimilation kmyQuest = GetOwningQuest() as Assimilation:ASS_Assimilation
;END AUTOCAST
;BEGIN CODE
kmyQuest.StopCombat()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
