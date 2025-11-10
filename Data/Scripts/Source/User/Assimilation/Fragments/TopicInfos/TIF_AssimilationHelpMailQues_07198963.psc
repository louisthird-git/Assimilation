;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:TopicInfos:TIF_AssimilationHelpMailQues_07198963 Extends TopicInfo Hidden Const

;BEGIN FRAGMENT Fragment_End
Function Fragment_End(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Assimilation:ASS_HelpMail kmyQuest = GetOwningQuest() as Assimilation:ASS_HelpMail
;END AUTOCAST
;BEGIN CODE
Game.GivePlayerCaps(kmyQuest.RewardAmount / kmyQuest.RewardUpfront)
kmyQuest.RepLoss()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
