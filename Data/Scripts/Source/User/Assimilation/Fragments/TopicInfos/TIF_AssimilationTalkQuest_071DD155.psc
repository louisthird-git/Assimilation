;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:TopicInfos:TIF_AssimilationTalkQuest_071DD155 Extends TopicInfo Hidden Const

;BEGIN FRAGMENT Fragment_Begin
Function Fragment_Begin(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Assimilation:ASS_Talk kmyQuest = GetOwningQuest() as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.Nevermind = true
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_End
Function Fragment_End(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Assimilation:ASS_Talk kmyQuest = GetOwningQuest() as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.NevermindPenalty()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
