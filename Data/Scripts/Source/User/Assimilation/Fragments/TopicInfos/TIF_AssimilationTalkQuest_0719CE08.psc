;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:TopicInfos:TIF_AssimilationTalkQuest_0719CE08 Extends TopicInfo Hidden Const

;BEGIN FRAGMENT Fragment_End
Function Fragment_End(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_Talk
Assimilation:ASS_Talk kmyQuest = GetOwningQuest() as Assimilation:ASS_Talk
;END AUTOCAST
;BEGIN CODE
kmyQuest.IncreaseLockedGameDays()
(DoctorGreetScene.GetOwningQuest().GetAlias(0) As ReferenceAlias).ForceRefTo(akSpeaker)
DoctorGreetScene.Start()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

Scene Property DoctorGreetScene Auto Const
