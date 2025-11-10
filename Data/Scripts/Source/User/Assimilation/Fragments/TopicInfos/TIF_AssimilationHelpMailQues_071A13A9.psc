;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:TopicInfos:TIF_AssimilationHelpMailQues_071A13A9 Extends TopicInfo Hidden Const

;BEGIN FRAGMENT Fragment_End
Function Fragment_End(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpMail
Assimilation:ASS_HelpMail kmyQuest = GetOwningQuest() as Assimilation:ASS_HelpMail
;END AUTOCAST
;BEGIN CODE
kmyQuest.RewardUpfront = 2
Game.GivePlayerCaps(kmyQuest.RewardAmount / kmyQuest.RewardUpfront)
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
