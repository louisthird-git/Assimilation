;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Assimilation:Fragments:TopicInfos:TIF_AssimilationHelpRivalRai_071A120B Extends TopicInfo Hidden Const

;BEGIN FRAGMENT Fragment_End
Function Fragment_End(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN AUTOCAST TYPE Assimilation:ASS_HelpRivalRaiderReturn
Assimilation:ASS_HelpRivalRaiderReturn kmyQuest = GetOwningQuest() as Assimilation:ASS_HelpRivalRaiderReturn
;END AUTOCAST
;BEGIN CODE
kmyQuest.GiveSkullToPlayer()
kmyQuest.SetStage(100)
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
